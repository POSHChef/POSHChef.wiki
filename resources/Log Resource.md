## Log Resource

Full Name: POSHChef_LogResource
Friendly Name: Log

### Synopsis

Write a message to the verbose stream during the DSC run

### Parameters

|         Name        |                               Description                               |   Type   | Permitted Values | Mandatory |
|---------------------|-------------------------------------------------------------------------|----------|------------------|-----------|
| message             | The message that should be displayed                                    | string   |                  | true      |
| Providers           | JSON object containing all the providers to be used                     | string   |                  |           |
| Level               | Level at which message should be output. Can be overridden in Providers |          |                  |           |
| Notifies            | Array of services to notify to restart after file copy                  | String[] |                  |           |
| NotifiesServicePath | Path to the services notification file                                  | String   |                  |           |
| Reboot              | Specify if the machine should be rebooted after a change                | Boolean  |                  |           |

### Description

As there are two phases to a POSHChef run, it is possible to output information in each phase.  For exmaple, consider the following POSHChef recipe

```
    Configuration "Test Recipe" {

        Write-Verbose "Running Test Recipe"

        Folder "Test Folder" {
            Ensure = "Present"
            path = "C:\Test"
        }
    }
```

When this recipe is run the text 'Running Test Recipe' will be execute by PowerShell in the compilation phase and not the DSC phase.  This is not always desrirable as it might be more appropriate to output this information in the correct place in the DSC run.

This resource allows this to be done.  The following is a modified version of the recipe shown above using the resource

```
    Configuration "Test Recipe" {

        Log "Helpful Message" {
            Message = "Running Test Recipe"
        }

        Folder "Test Folder" {
            Ensure = "Present"
            path = "C:\Test"
        }
    }
```

Now this text will be output during the DSC run in the correct location and as POSHChef captures all Verbose information from DSC it will be in the POSHChef log for later analysis.

#### Known Issue

Microsoft provides a very similar resource called 'Log' that performs the same job but sends the message to the Event logging system within Windows.

This recource will override the one from Microsoft and the output will be in the POSHChef log file.