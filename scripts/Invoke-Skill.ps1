<#
.SYNOPSIS
PowerShell runner for standalone skill repository prj-async-remote-team-operating.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal', 'Playbook')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/prj-async-remote-team-operating'
)

$ErrorActionPreference = 'Stop'
$SkillId = '430'
$SkillSlug = 'prj-async-remote-team-operating'
$RepoUrl = 'https://github.com/vbc-official/prj-async-remote-team-operating.git'

$RequiredInputs = @(
    @{ Field = 'Team Timezone Distribution'; Detail = 'Locations and working-hour overlap windows for all team members.' },
    @{ Field = 'Tool Stack'; Detail = 'Chat, docs/wiki, project tracker, and video/async-video tools in use.' },
    @{ Field = 'Current Pain Points'; Detail = 'Meeting overload, missed handoffs, notification burnout, or decision delays.' },
    @{ Field = 'Operational SLA Needs'; Detail = 'Urgency expectations for customer incidents vs. routine collaboration.' }
)
$Checklist = @(
    'Team Working Agreement covering timezone overlap, deep-work hours, and channel SLAs.',
    'Async standup and weekly update templates.',
    'Written RFC / decision-log template with 48-hour feedback protocol.',
    'Monthly meeting-load and async health review checklist.'
)

$WorkflowSteps = @(
    @{ Step = 'Map Timezone Overlap and Deep-Work Windows'; Actions = @('Chart working hours across all team time zones to identify the true golden overlap window (often 1-2 hours).', 'Designate non-overlap hours as protected async deep-work blocks.') },
    @{ Step = 'Define Channel Taxonomy and Response SLAs'; Actions = @('Assign each communication medium a clear purpose (e.g., Docs = decisions/specs, Tracker = task status, Chat = quick coordination, Pager = urgent incidents).', 'Publish explicit response SLAs (e.g., 24h for async docs, 4h for chat, 15m for P1 incident channel).') },
    @{ Step = 'Implement Async Standups and Written Decision Protocols'; Actions = @('Replace daily live status standups with a structured async check-in (Yesterday, Today, Blockers/Help Needed).', 'Adopt a 6-page/1-page RFC template with a 48-hour async comment window before any sync decision call.') },
    @{ Step = 'Design Timezone-Fair Handoffs and Rotating Sync Slots'; Actions = @('Create a standardized end-of-day handoff note for follow-the-sun operations or paired work.', 'If a recurring sync is unavoidable across wide time zones, rotate the meeting time monthly and record every session with AI/written notes.') },
    @{ Step = 'Audit and Tune Monthly'; Actions = @('Measure weekly meeting hours per person and async decision turnaround time.', 'Collect team pulse feedback on focus time and inclusion, adjusting norms quarterly.') }
)
$Rules = @(
    'Sync Justification Rule: if >50% of a meeting is one-way information sharing, convert it to a written doc or 5-minute Loom video.',
    'Async Decision Window: standard RFCs allow 48 business hours for async feedback across time zones before the Decision Owner closes the call.',
    'Handoff Completeness Rule: every shift/timezone handoff must state Current State, Next Action, and Blocker/Escalation Contact.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Designing Async-First Operating Cadences for Distributed Teams'
            Category = 'Operations, Projects & Leadership'
            RequiredInputs = $RequiredInputs.Count
            ChecklistItems = $Checklist.Count
            CloneCommand = "git clone $RepoUrl $TargetDir"
        } | Format-List
    }
    'Checklist' {
        for ($i = 0; $i -lt $Checklist.Count; $i++) {
            Write-Output ("{0}. [ ] {1}" -f ($i + 1), $Checklist[$i])
        }
    }
    'Playbook' {
        Write-Output "Playbook for $SkillSlug ($SkillId)"
        for ($i = 0; $i -lt $WorkflowSteps.Count; $i++) {
            Write-Output ("{0}. {1}" -f ($i + 1), $WorkflowSteps[$i].Step)
            foreach ($act in $WorkflowSteps[$i].Actions) { Write-Output "   - $act" }
        }
        Write-Output "Rules:"
        foreach ($r in $Rules) { Write-Output "  * $r" }
    }
    'Template' {
        $outPath = if ($Path) { $Path } else { "$SkillSlug-input.json" }
        $tpl = [ordered]@{}
        foreach ($item in $RequiredInputs) { $tpl[$item.Field] = '' }
        $tpl | ConvertTo-Json -Depth 4 | Set-Content -Path $outPath -Encoding UTF8
        Write-Output "Created template at $outPath"
    }
    'Validate' {
        if (-not $Path -or -not (Test-Path $Path)) { throw "Provide an existing JSON file via -Path." }
        $payload = Get-Content -Path $Path -Raw -Encoding UTF8 | ConvertFrom-Json
        $missing = @()
        $present = @()
        foreach ($item in $RequiredInputs) {
            $f = $item.Field
            $val = $payload.$f
            if ($null -eq $val -or [string]::IsNullOrWhiteSpace([string]$val)) { $missing += $f } else { $present += $f }
        }
        [PSCustomObject]@{ Skill = $SkillSlug; Ready = ($missing.Count -eq 0); Present = $present; Missing = $missing } | ConvertTo-Json -Depth 4
        if ($missing.Count -gt 0) { exit 2 }
    }
    'InstallLocal' {
        git clone $RepoUrl $TargetDir
    }
}
