# Bulk AD User Onboarding from HR CSV
param([string]$CsvPath='.\hr-new-hires.csv')
Import-Module ActiveDirectory
Import-Csv $CsvPath | ForEach-Object {
  New-ADUser -Name $_.FullName -SamAccountName $_.Sam -UserPrincipalName "$($_.Sam)@corp-mena.local" -Path $_.TargetOU -Enabled $true -ChangePasswordAtLogon $true -AccountPassword (ConvertTo-SecureString $_.TempPass -AsPlainText -Force)
}
