
# Databag Get

Attempts to retrieve the specified items from the named databag

## Syntax

    databag_get [[-name] <String>] [[-items] <String[]>] [<CommonParameters>]

## Detailed Description

Plugin to retrieve the named items from the databag.  If the results of the plugin
are not being added to a variable then the number of items found will be
displayed.

The system will check that the items exist before trying to display them.  Any
that do not are alerted as a warning at the end.

## Parameters

|Name           |Description                                                           |Required  |PipelineInput|DefaultValue   |
|---------------|----------------------------------------------------------------------|----------|-------------|---------------|
|name           |Name of databag to list out the items for                             |false     |false        |               |
|items          |String array of items to get from the named bag                       |false     |false        |               |

## Examples

### Example 1

    PS C:\> Invoke-POSHKnife databag get -name acme -item roadrunner

If the roadrunner item exists in the named databag then this fact will be shown in the
logtargets

### Example 2

    PS C:\> $items = @(Invoke-POSHKnife get -name acme -item roadrunner,coyote)

Returns an array of the items 'roadrunner' and 'coyote' and adds them to the '$items' variable.


