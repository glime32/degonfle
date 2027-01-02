$ErrorActionPreference = 'Stop'

Install-ChocolateyZipPackage -PackageName 'degonfle' `
  -UnzipLocation "$(Split-Path -Parent $MyInvocation.MyCommand.Definition)" `
  -Url64bit 'https://github.com/glime32/degonfle/releases/download/v0.1.1/degonfle-0.1.1-windows-x86_64.zip' `
  -Checksum64 '@WIN_SHA256@' -ChecksumType64 'sha256'
