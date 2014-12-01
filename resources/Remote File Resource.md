## Remote File Resource

Full Name: POSHChef_RemoteFileResource
Friendly Name: POSHChef_RemoteFile

### Synopsis

Retrieves a file from a remote location.

### Parameters

|         Name        |                       Description                        |   Type   | Permitted Values | Mandatory |
|---------------------|----------------------------------------------------------|----------|------------------|-----------|
| Source              | Where the file should be copied from                     | string   |                  | true      |
| Destination         | Name of saved file                                       | string   |                  | true      |
| Ensure              | State of the file should exist locally or not            | string   | Present, Absent  |           |
| Notifies            | Array of services to notify to restart after file copy   | String[] |                  |           |
| NotifiesServicePath | Path to the services notification file                   | String   |                  |           |
| Reboot              | Specify if the machine should be rebooted after a change | Boolean  |                  |           |

### Description

This resource allows remote, or local, files to be copied locally.  Currently the following schemes are supports:

+ file
+ UNC
+ HTTP

### Examples

#### Copy file from internal web server

```
    POSHChef_RemoteFile "Licence File" {
        Source = "http://web.internal/licence.key"
        Destination = "C:\POSHChef\cache"
        Ensure = "Present"
    }
```

This snippet will copy the licence key from the URL ```http://web.internal/licence.key``` and place it in the cache directory for POSHChef.