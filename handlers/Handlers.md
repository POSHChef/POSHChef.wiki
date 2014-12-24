Handlers
========

Handlers in POSHChef allow the module to perform functions outside of the normal DSC run.  At the moment two types of handler are supported:

- Test
- Report

A test handler can be used to test the machine after the POSHChef run has completed to check that everything has been done as is required.

A report handler is used to send information back to a central point, such as Logstash, so that the number of successful and failed runs can be monitored for example.

Note:  Both handlers are executed after the main DSC run.  This is so that libraries and other modules, such as Pester, which may use output functions such as 'Write-Host' do not cause the main DSC run to fail.

Both types of handler should accept any of the following parameters.

|    Name    |                       Description                       |
|------------|---------------------------------------------------------|
| status     | The status of the chef run                              |
| attributes | All the attributes that have been resolved for the node |

The status is an object that is passed to the function(s) by POSHChef.  The default object looks as follows:

```PowerShell
@{
    status = "failed"

    start = "2014-12-15 15:04:12 T"

    end = $false

    stopwatch = [System.Diagnostics.StopWatch]::StartNew()

    elapsed = $false
}
```

This object represents the default run_status object.  Before any handlers are executed this object is updated with the status of the DSC run before being passed.

The accompanying POSHChef cookbook contains examples of how Report Handlers can be written and deployed.