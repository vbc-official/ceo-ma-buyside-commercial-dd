<#
.SYNOPSIS
PowerShell runner for standalone skill repository ceo-ma-buyside-commercial-dd.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/ceo-ma-buyside-commercial-dd'
)

$ErrorActionPreference = 'Stop'
$SkillId = '489'
$SkillSlug = 'ceo-ma-buyside-commercial-dd'
$RepoUrl = 'https://github.com/vbc-official/ceo-ma-buyside-commercial-dd.git'

$RequiredInputs = @(
    @{ Field = 'Dữ liệu bán hàng chi tiết (Cohort & SKU)'; Detail = 'Doanh thu theo từng khách hàng, từng sản phẩm/khu vực trong 24-36 tháng gần nhất.' },
    @{ Field = 'Bản kế hoạch kinh doanh của bên bán'; Detail = 'Dự báo tăng trưởng doanh thu, giá bán và giả định thị trường của mục tiêu M&A.' },
    @{ Field = 'Danh sách khách hàng & Đối tác lớn'; Detail = 'Top 10-20 khách hàng chiếm tỷ trọng doanh thu cao nhất (phục vụ phỏng vấn kiểm chứng).' },
    @{ Field = 'Luận điểm cộng hưởng (Synergy Thesis)'; Detail = 'Lý do chiến lược bên mua muốn thâu tóm (bán chéo sản phẩm, gom thị phần, tiết kiệm chi phí).' }
)
$Checklist = @(
    'Báo cáo Thẩm định thương mại (CDD Report) độc lập về thị trường, khách hàng và đối thủ.',
    'Bảng phân tích chất lượng doanh thu (Cohort Retention, Churn, Concentration Risk).',
    'Danh sách Red Flags kèm khuyến nghị điều chỉnh giá mua / cơ cấu Earn-out trong SPA.',
    'Kế hoạch Tích hợp sau sáp nhập 100 ngày đầu (PMI Day-1 to Day-100 Plan).'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Thẩm định thương mại (Commercial Due Diligence) khi mua lại doanh nghiệp'
            Category = 'Chiến lược CEO, Quản trị & Khởi nghiệp'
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
