# Quick Start

For the impatient of you that want to get up and running as quickly as possible this page details the steps and the commands that need to be run to get POSHChef up and running on a server and a workstation.

It is assumed that Chef is up and running and that the person running through this quick start has admin rights on the server.

## PowerShell Version

Please ensure that the machines that are going to be running POSHChef have PowerShell 4.0 or greater installed.

If not the Windows Management Framework package can be downloaded from http://www.microsoft.com/en-gb/download/details.aspx?id=40855.

## Module Installation

Download and install the 'Logging' and 'POSHChef' modules from GitHub.  This method assumes that Git is installed on the machines onto which POSHChef will be installed.  However it is possible to download the Zip file of the repository if this is not the case.  Please see [[Notes]] for more information.

### 32 Bit Windows

```PowerShell
PS C:\> cd \Windows\System32\WindowsPowerShell\v1.0\Modules
PS C:\Windows\System32\WindowsPowerShell\v1.0\Modules> git clone https://github.com/POSHChef/Logging
PS C:\Windows\System32\WindowsPowerShell\v1.0\Modules> git clone https://github.com/POSHChef/POSHChef
```

### 64 Bit Windows
Due to 'git' being a 32 bit application on Windows the clone above will not put the files in the correct directory.  To ensure that the modules are put in the right place the commands that should be run are as follows:

```PowerShell
PS C:\> git clone https://github.com/POSHChef/Logging c:\Windows\Sysnative\WindowsPowerShell\v1.0\Modules\Logging
PS C:\> git clone https://github.com/POSHChef/POSHChef c:\Windows\Sysnative\WindowsPowerShell\v1.0\Modules\POSHChef
```

Sysnative is a special redirect for 32 bit processes so that they can see the 64 bit area of Windows.

NOTE:  When the builds for POSHChef and Logging have been finalised then the installation of this modules will be via Nuget.

## Server Steps

### Create Client on Chef server

Either using the ```knife``` command from Chef or the Chef WebUI create a new client for the Windows machine that has had POSHChef installed.

Copy the private key that is generated and save it somewhere on the Windows machine.

### Create node on the Chef server

So that is possible to assign a run list to the machine a node needs to be created.

Craete one with for the Windows machine, using a sensible name.  Using the FQDN of the machine is recommended.

### Configure POSHChef

Now that the client and the node have been created POSHCHef can be configured.

```PowerShell
PS C:\> Import-Module POSHChef
PS C:\> Initialize-POSHChef -server <URL_of_Chef_server> -nodename <Nodename> -client <Path_to_client_key>
```

Replace the values in '<>' with the correct values for the system.

NOTE:  Ensure the PowerShell console that is run is run with elevated privileges.

### Run POSHChef

After configuration POSHChef should run through without errors.  As there is no run list no changes will be made to the machine.

## Workstation Steps

### Create User on the Chef server

When using POSHKknife it needs to use an account that has Admin rights on the chef server, this is so that it can manage the items on the Chef server.

Using the ```knife``` command from Chef or the Chef WebUI create a new user for the workstation and ensure that the 'admin' checkbox is selected.  Save the private key and save it somewhere on the workstation machine.

### Configure POSHKnife

Now that an account has been created POSHKnife needs to be configured.  Run the following command:

```PowerShell
PS C:\> Import-Module POSHChef
PS C:\> Initialize-POSHKknife -server <URL_of_Chef_server> -client <Name_of_user_created> -client_key <Path_to_private_key_file> -cookbook_path <Path_to_cookbooks_directory>
```

This command will create the ```knife.psd1``` file in C:\POSHChef\conf and copy the private key to this directory as well.

### Display Nodes on Chef server

Now that POSHKnife is configured it should be possible to list out all the nodes that are currently registered with the Chef server.

```PowerShell
PS C:\> poshknife node list
```
