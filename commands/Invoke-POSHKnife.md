# Invoke-POSHKnife

Aliases: POSHKnife

As with the knife command from Chef, the POSHKnife cmdlet is the tool that is used to manage cookbooks, roles, environments, nodes, clients and databags on the chef server.  The items that are uploaded by it are compatible with the commands from Chef.

It has been implemented using a plugin architecture and as such there are a default set of plugins that have been shipped with POSHChef.  Custom ones can be written and used for custom actions that are required for local domain knowledge.  As there are a lot of plugins with POSHChef the indivdual ones will be discussed in the [[Knife Plugins]] section.  This page will show the basic functionaility of the Invoke-POSHKnife command.

## Parameters

Whilst there are some common parameters for the this cmdlet the system uses dynamic parameters.  This is so that parameters that are specific to a plugin are surfaced at runtime.  The following table shows the command parameters that apply to all plugins.  Specific plugin parameters will be detailed on the appropriate plugin page.

|   Argument  | Mandatory |                    Description                     |   Default   |
|-------------|-----------|----------------------------------------------------|-------------|
| type        | true      | Item type that is being worked on                  |             |
| action      | true      | Action to be performed on the item                 |             |
| basedir     |           | Base directory for configuration files             | c:\POSHChef |
| logdir      |           | Log directory.  If not absolute is under 'basedir' | logs        |
| logfilename |           | Name of the logfile                                | client.log  |
| config      |           | Path to the configuration file to use              | knife.psd1  |
| logtargets  |           | Array of logtarget objects                         |             |
| loglevel    |           | Level to log output at                             | info        |

The configuration file, if left blank, will default to the 'basedir' so the full path would be ```C:\POSHChef\conf\knife.psd1```.  If a relative path is specified this will be relative to the configuration directory in the basedir.  So if 'knife-dev.psd1' was specified the path would be ```C:\POSHChef\conf\knife-dev.psd1```.

For more information on how log targets are specified please refer to the [Providers](https://github.com/POSHChef/Logging.wiki/Providers) page of the Logging module.

## Examples

Please refer to a plugin page to see examples of how this cmdlet is invoked.

