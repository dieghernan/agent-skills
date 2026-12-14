Set-StrictMode -Version Latest

function Invoke-GhJson {
  param(
    [Parameter(Mandatory = $true)][string]$Path,
    [string]$Method = 'GET'
  )

  $args = @('api')
  if ($Method -ne 'GET') {
    $args += @('-X', $Method)
  }
  $args += $Path
  $json = & gh @args 2>$null
  if ($LASTEXITCODE -ne 0) {
    throw "gh api failed for $Path"
  }
  if ([string]::IsNullOrWhiteSpace($json)) {
    return $null
  }
  $json | ConvertFrom-Json
}

function Test-ObjectProperty {
  param(
    [Parameter(Mandatory = $true)]$InputObject,
    [Parameter(Mandatory = $true)][string]$Name
  )

  $null -ne ($InputObject.PSObject.Properties[$Name])
}

function Get-GhRepoItemsAudit {
  param(
    [Parameter(Mandatory = $true)][string[]]$Repos,
    [ValidateSet('all', 'open', 'closed')][string]$State = 'all'
  )

  $rows = @()
  foreach ($repo in $Repos) {
    $page = 1
    do {
      $items = @(Invoke-GhJson "repos/$repo/issues?state=$State&per_page=100&page=$page")
      foreach ($item in $items) {
        $labels = @($item.labels.name)
        $rows += [pscustomobject]@{
          repo      = $repo
          number    = [int]$item.number
          type      = if (Test-ObjectProperty $item 'pull_request') { 'PR' } else { 'issue' }
          state     = $item.state
          title     = $item.title
          author    = $item.user.login
          labels    = ($labels -join ', ')
          no_labels = ($labels.Count -eq 0)
          created   = $item.created_at
          updated   = $item.updated_at
          url       = $item.html_url
        }
      }
      $page++
    } while ($items.Count -eq 100)
  }
  $rows
}

function Get-GhRepoBranchAudit {
  param(
    [Parameter(Mandatory = $true)][string[]]$Repos
  )

  $rows = @()
  foreach ($repo in $Repos) {
    $repoInfo = Invoke-GhJson "repos/$repo"
    $default = $repoInfo.default_branch
    $branches = @(Invoke-GhJson "repos/$repo/branches?per_page=100")

    foreach ($branch in $branches) {
      $name = $branch.name
      if ($name -eq $default) {
        $rows += [pscustomobject]@{
          repo = $repo; default_branch = $default; branch = $name
          protected = [bool]$branch.protected; is_default = $true
          compare_status = ''; ahead_by = ''; behind_by = ''
          open_prs = ''; merged_into_default = $false; action = 'keep'
          reason = 'default branch'
        }
        continue
      }

      $encoded = [System.Uri]::EscapeDataString($name)
      try {
        $cmp = Invoke-GhJson "repos/$repo/compare/$default...$encoded"
        $openPrs = @(Invoke-GhJson "repos/$repo/pulls?state=open&head=$($repo.Split('/')[0]):$encoded&per_page=10")
        $merged = $cmp.status -in @('behind', 'identical')
        $canDelete = $merged -and $openPrs.Count -eq 0 -and -not [bool]$branch.protected
        $rows += [pscustomobject]@{
          repo = $repo; default_branch = $default; branch = $name
          protected = [bool]$branch.protected; is_default = $false
          compare_status = $cmp.status; ahead_by = $cmp.ahead_by
          behind_by = $cmp.behind_by; open_prs = $openPrs.Count
          merged_into_default = $merged
          action = if ($canDelete) { 'delete' } else { 'keep' }
          reason = if ($canDelete) { 'merged and no open PR' } else { 'not safely deletable' }
        }
      } catch {
        $rows += [pscustomobject]@{
          repo = $repo; default_branch = $default; branch = $name
          protected = [bool]$branch.protected; is_default = $false
          compare_status = 'ERROR'; ahead_by = ''; behind_by = ''
          open_prs = ''; merged_into_default = $false; action = 'keep'
          reason = $_.Exception.Message
        }
      }
    }
  }
  $rows
}

function Remove-GhMergedBranches {
  param(
    [Parameter(Mandatory = $true)]$Audit,
    [switch]$Delete
  )

  $targets = @($Audit | Where-Object { $_.action -eq 'delete' })
  $results = @()
  foreach ($row in $targets) {
    if (-not $Delete) {
      $results += [pscustomobject]@{
        repo = $row.repo; branch = $row.branch; deleted = $false
        reason = 'dry run; pass -Delete to remove'
      }
      continue
    }

    $encoded = (($row.branch -split '/') | ForEach-Object {
      [System.Uri]::EscapeDataString($_)
    }) -join '/'
    try {
      Invoke-GhJson "repos/$($row.repo)/git/refs/heads/$encoded" -Method DELETE | Out-Null
      $results += [pscustomobject]@{
        repo = $row.repo; branch = $row.branch; deleted = $true; reason = ''
      }
    } catch {
      $results += [pscustomobject]@{
        repo = $row.repo; branch = $row.branch; deleted = $false
        reason = $_.Exception.Message
      }
    }
  }
  $results
}

function Get-GhDiscussionAudit {
  param(
    [Parameter(Mandatory = $true)][string]$Owner,
    [Parameter(Mandatory = $true)][string]$Name
  )

  $query = @'
query($owner:String!, $name:String!) {
  repository(owner:$owner, name:$name) {
    discussions(first:100, orderBy:{field:CREATED_AT, direction:ASC}) {
      totalCount
      nodes {
        id
        number
        title
        url
        isAnswered
        answer { url author { login } }
        category { name isAnswerable }
        labels(first:30) { nodes { name } }
        comments(first:50) {
          totalCount
          nodes { id author { login } bodyText url }
        }
      }
    }
  }
}
'@
  $json = gh api graphql -f query="$query" -f owner="$Owner" -f name="$Name"
  if ($LASTEXITCODE -ne 0) {
    throw "gh graphql failed for $Owner/$Name discussions"
  }
  ($json | ConvertFrom-Json).data.repository.discussions.nodes
}
