# Get-Checksum

POSHChef makes extensive use of checksums to determine if a file has been updated and to provide the correct signature to the Chef Server for authentication.  This cmdlet generates checksums uses different algorithms that can be specified, it can also optionally Base64 encode the output.

## Parameters

The following table shows the options for the cmdlet.

|  Argument | Parameter Set | Mandatory |                        Description                         | Default |
|-----------|---------------|-----------|------------------------------------------------------------|---------|
| path      | file          |           | Path to file to get the checksum for                       |         |
| string    | string        |           | String to obtain checksum for                              |         |
| algorithm |               |           | Engine to use to perform the checksum                      | md5     |
| encoding  |               |           | Encoding to use                                            | ASCII   |
| trim      |               |           | Specify if whitespace should be trimmed from start and end |         |
| nobase64  |               |           | Do not base 64 encode the output                           |         |

The algorithm parameter can take one of the following options SHA1, MD5 or SHA256.

The encoding parameter is any encoding system that the .NET System.Text class supports, e.g.

* ASCIIEncoding
* UnicodeEncoding
* UTF32Encoding
* UTF7Encoding
* UTF8Encoding

NB:  The string 'encoding' should not be passed as part of the algorithm name

## Examples

### Example 1

``` PowerShell
PS C:\> Get-Checksum -String "Hello World!`r`n"

cBKsux05SyBWff+/CZK2dw==
```

This command uses the defaults to obtain a checksum for the string 'Hello World!'

NB  The line feed carriage return has been added here so that the next example can be used as a comparison.

### Example 2

``` PowerShell
PS C:\> Set-Content -Path C:\Windows\Temp\hello_world.txt -Value "Hello World!"
PS C:\> Get-Checksum -Path C:\Windows\Temp\hello_world.txt

cBKsux05SyBWff+/CZK2dw==
```

This command uses the defaults to obtain the checksum for the specified file.

The cmdlet ```Set-Content``` adds a line feed and a carriage return by default.  This is why the previous example had these added to the string so that the two values would be the same.

It is possible to use a .NET object to write out a variable to a file without the trailing characters:

``` PowerShell
PS C:\> [System.IO.File]::WriteAllText("C:\Windows\Temp\hello_world.txt", "Hello World!")
PS C:\> Get-Checksum -Path C:\Windows\Temp\hello_world.txt

7Qdih1MuhjZehB6Sv8UNjA==
```

### Example 3

``` PowerShell
PS C:\> Get-Checksum -string "Hello World!" -algorithm SHA256

f4OxZX/x/FO5LcGBSKHWXfwtSx+j1ncoSt3SABJtkGk=
```

Use the SHA256 engine to create a checksum for the specified string