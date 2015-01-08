# Invoke-POSHChef

Aliases: POSHChef

This is the main command that will be run to ensure that a server has the correct configuration.  With the use of the POSHChef cookbook, it is possible to schedule this command to run at a specified interval.

When run on its own the cmdlet will use default values to determine where the configuration file is.  There are more options that can be specified to change the way in which it runs.  The following table shows the parameters that can be specified.

## Parameters

The following table shows the options for the cmdlet.

| Argument    | Description                                                                                | Default                      | Type      |
|:------------|:-------------------------------------------------------------------------------------------|:-----------------------------|:----------|
| runlist     | Specific runlist to use.  Path to a JSON file                                              |                              | string    |
| basedir     | Base directory for POSHChef files                                                          | C:\POSHChef                  | string    |
| download    | Specify if cookbooks should be downloaded                                                  | true                         | boolean   |
| logtargets  | Array of log targets to use                                                                | @()                          | array     |
| logfilename | Filename to use when logging a chef run                                                    | client.log                   | string    |
| skip        | Array containing sections of chef run to miss                                              | @()                          | array     |
| outputlog   | Switch to output the log messages at the end of the run                                    | false                        | switch    |
| config      | Path to configuration file to use                                                          | C:\POSHChef\conf\client.psd1 | string    |
| force       | Force a DSC run if the previous one failed                                                 | false                        | switch    |
| attributes  | Specify a hashtable of attributes to consider.  These will override any derived attributes |                              | hashtable |

Some of the parameters that are available are more geared to development and debugging.  For example the ```download``` argument can be set to false so that POSHChef does not download cookbooks from the server - this allows local editing of the cookbook files for rapid testing.

The skip option allows certain aspects of the POSHChef run to be skipped. This can be very useful for local development.  The supported skip keywords are

- runconfig
    Do not run DSC after all the recipes have been compiled
- notify | notifies | notifications
    Do not run any notifications of services.  The system will display those services that would be restarted but will not actually do it.

## Folder Structure

When POSHChef runs it will ensure that the necessary directories exist.  The directories are created below the specified ```basedir```.

```
C:\POSHChef\
├── cache
├── conf
│   ├── client.pem
│   └── client.psd1
├── handlers
├── logs
├── mof
├── notification
└── plugins
    ├── chef
    └── knife
```

Each directory has a specific purpose

- cache <br />
  When POSHChef runs it analyses the cookbooks that are required.  It will download them into this directory so that the recipe files can be sourced and executed.
  This is also the directory that stores any downloads that are required.

- config <br />
  Configuation directory.  Holds all the private keys and files for connecting to different Chef servers.

- handlers <br />
  PowerShell script files that are run at the completion of a chef run.  There are no handlers by default.

- logs <br />
  The output of POSHChef runs is saved in a date specific folder within here.  By default the system will keep 20 log directories.  A directory is create for each POSHChef run.

- mof <br />
  When POSHChef has completed the compilation of the recipes a MOF file is generate which is the file that is read by DSC.  This is the directory that the mof files are saved in.

- notification <br />
  Hold notification files for POSHChef to handle, such things inlucde the restarting of services.

- plugins <br />
  Both POSHChef and POSHKnife can use plugins to extend their functionality.  POSHChef plugins gather more information about a machine and pass the information back to the Chef server as attruibutes.

  POSHKnife plugins add more sub commands that are used to manage the Chef server.

## Run List
It is possible to specify a runlist on the command line.  This will override any configured runlist that has been set on the node on the Chef server.

The runlist parameter expects an array recipes and/or roles:

```PowerShell
$runlist = @(
    recipe[POSHChef]
    recipe[POSHChef::task]
)
```

The command to run this would now be

```Shell
PS C:\> POSHChef -runlist $runlist
```

This would run the default POSHChef recipe and attempt to run the task recipe which ensures POSHChef is run on regular intervals.

## Specifying Log Targets

POSHChef relies on the Logging module which has the concept of LogTargets.  These targets are powershell scripts which determine where the log information is sent.  By default there are three targets:

1. Screen - output information to the screen
2. LogFile - output all information to a log file
3. DevNull - do not output anything, silent

**Note:  Custom providers can be added, please refer to the Logging module documentation for information on how to do this**

POSHChef is configured to write information to the screen and a log file.  The name of the log file is defined by the parameter ```logfilename``` and is set to 'client.log' by default.

If the output should only be sent to a log file then the logtargets array would like the following:

```PowerShell
    @(
        logProvider = "LogFile"
        verbosity = "info"
        logdir = "c:\POSHChef\Logs"
        logfilename = "client.log"
    )
```

If then POSHChef was run on 30th September 2014 at 1530 the log file would be:

    c:\POSHChef\Logs\2014-09-30 1530\client.log

Log messages are stored by the Logging module in memory as objects.  Sometimes it is useful to be able to run POSHChef with standard logging, but also get the log messages back as an object for extra processing.  The following command will perform POSHChef run and pass the log messages into a variable:

```Shell
PS C:\> $message = POSHChef -outputlog
```

## Configuration File

It is possible to make POSHChef use a different configuration file.  To do this pass the ```config``` parameter to the POSHChef command:

```Shell
PS C:\> POSHChef -config c:\poshchef\conf\another_configuration.psd1
```

The only requirement here is that the file is a valid PowerShell data file.
