function Get-KeepAChangelogValidationResult {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory)]
        [AllowEmptyString()]
        [string]$Text
    )

    if ([string]::IsNullOrWhiteSpace($Text)) {
        return Get-KeepAChangelogEmptyValidationResult
    }

    $errorList = [System.Collections.Generic.List[string]]::new()
    $parts = Split-KeepAChangelogText -Text $Text
    $unreleasedSectionError = Get-KeepAChangelogUnreleasedSectionError -Body $parts.Body
    if ($null -ne $unreleasedSectionError) {
        $errorList.Add($unreleasedSectionError)
    }

    $releaseVersionList = Get-KeepAChangelogReleaseVersionList `
        -Body $parts.Body `
        -ErrorList $errorList
    $hasReferenceFooter = -not [string]::IsNullOrWhiteSpace($parts.Footer)

    $referenceLabelCountMap = Get-KeepAChangelogReferenceLabelCountMap -Footer $parts.Footer
    Add-KeepAChangelogDuplicateReferenceLinkError `
        -ReferenceLabelCountMap $referenceLabelCountMap `
        -ErrorList $errorList

    $unreleasedCompareLinkData = Get-KeepAChangelogUnreleasedCompareLinkData `
        -Footer $parts.Footer `
        -HasReferenceFooter:$hasReferenceFooter `
        -ErrorList $errorList

    return [pscustomobject]@{
        IsValid                     = ($errorList.Count -eq 0)
        Errors                      = @($errorList.ToArray())
        UnreleasedCompareLinkPrefix = $unreleasedCompareLinkData.UnreleasedCompareLinkPrefix
        UnreleasedTargetReference   = $unreleasedCompareLinkData.UnreleasedTargetReference
        PreviousReleaseReference    = $unreleasedCompareLinkData.PreviousReleaseReference
        ReleaseVersions             = @($releaseVersionList.ToArray())
    }
}

function Get-KeepAChangelogEmptyValidationResult {
    [CmdletBinding()]
    param()

    return [pscustomobject]@{
        IsValid                     = $false
        Errors                      = @('CHANGELOG.md is empty. Run Initialize-KeepAChangelogFile to create a Keep a Changelog file.')
        UnreleasedCompareLinkPrefix = $null
        UnreleasedTargetReference   = $null
        PreviousReleaseReference    = $null
        ReleaseVersions             = @()
    }
}
