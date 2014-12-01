# Installation

POSHChef is built as a PowerShell module and as such does not need much in the way of compilation.

## From Source

The most important thing to remember here is that the module MUST be located by whatever process or user that attempts to import it.  For this reason the chosen module directory should be one of the system ones:

* C:\Windows\System32\WindowsPowerShell\v1.0\Modules
* C:\Program Files\WindowsPowerShell\Modules

* Note:  It is recommended that in new versions of Windows, such as Windows 2012, the module is installed in the second of these two directories.

Download the zip file and unpack into the chosen location or perform the following from a PowerShell command prompt.

``` ruby
PS C:\> cd "\Program Files\WindowsPowerShell\Modules"
PS C:\Program Files\WindowsPowerShell\Modules> git clone https://github.com/POSHChef/POSHChef.git
```



