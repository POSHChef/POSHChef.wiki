
# Network

Provides network attributes to the Chef run using WMI

## Syntax

    C:\tfs\POSHChef\Src\PoshChef\plugins\attributes\network.ps1 [<CommonParameters>]

## Detailed Description

This plugin is evaluated at runtime and must return a hashtable of attributes at the correct level
These will be combined with the main node_attributes

There are some toplevel attributes that Chef expects, such as IPAddress, fqdn and domain.  These are taken from the first
network card in a machine.  In *NIX land this is easy as they are numbered 'eth0', 'eth1' etc - however Windows does not
have this convention.  So the script will use the 'first' network adapater as defined by the index

Where possible the additional information, such as the address family, has been added to the addresses to maintain as much
compatibility with chef as possible

This script is not able to determine whether the NIC is a virtual or physical adapter




