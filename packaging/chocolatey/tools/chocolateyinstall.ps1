$ErrorActionPreference = 'Stop'

Install-ChocolateyZipPackage -PackageName 'degonfle' `
  -UnzipLocation "$(Split-Path -Parent $MyInvocation.MyCommand.Definition)" `
  -Url64bit 'https://github.com/glime32/degonfle/releases/download/v0.1.1/degonfle-0.1.1-windows-x86_64.zip' `
  -Checksum64 'cf8fc85286c94d5551d1d1ec454a3a6a0c33e810f6496d9a4d55a668046bb13a' -ChecksumType64 'sha256'
