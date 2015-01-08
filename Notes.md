# Notes

This page conatins information about POSHChef that do not necessarily fit in with any other area and is not an issue that can be fixed.

## Case Sensitivity

This can be issue when working with POSHChef because Windows is not case sensitive but Chef is.

So if a new cookbook is created with the name ```caveat``` and then it is uploaded with the command:

```PowerShell
PS C:\> poshknife cookbook upload -name Caveat
```

It will be uploaded correctly by POSHChef as Windows is case insensitive, however it will have been registered on the Chef server with the name 'Caveat'.  Now if this is specified in a role as:

    recipe[caveat::default]

It will not found on Chef server as it has been registered with a capital 'c'.

## Installation

Currently installation of the modules is done by either cloning the repository or downloading the Zip file from Github.  In time builds will be made available so that they can be installed using NuGet and Chocolatey.
