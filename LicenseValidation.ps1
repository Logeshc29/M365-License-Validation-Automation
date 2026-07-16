try {

    Connect-MgGraph -Identity

    Write-Output "Connected to Microsoft Graph"

    $Users = Get-MgUser -All

    $Report = @()

    foreach($User in $Users)
    {
        $Licenses = Get-MgUserLicenseDetail `
        -UserId $User.Id

        if($Licenses.Count -eq 0)
        {
            $Report += [PSCustomObject]@{
                UserPrincipalName = $User.UserPrincipalName
                DisplayName       = $User.DisplayName
                Department        = $User.Department
                Status            = "License Missing"
            }
        }
    }

    $Report | Export-Csv `
    "C:\Temp\LicenseReport.csv" `
    -NoTypeInformation

    Write-Output "Report Generated Successfully"

}
catch {

    Write-Error $_.Exception.Message
}
