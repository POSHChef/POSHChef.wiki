## Registry Resource

Full name: POSHChef_RegistryResource
Friendly Name: POSHChef_Registry

### Synopis

Modifies keys in the registry and optionally notifies services to restart

### Parameters

|         Name        |                      Description                       |   Type  |                  Permitted Values                  | Mandatory |
|---------------------|--------------------------------------------------------|---------|----------------------------------------------------|-----------|
| Key                 | Registry key to be modified                            | string  |                                                    | true      |
| ValueName           | Attribute name of key to be modified                   | string  |                                                    | true      |
| ValueData           | The value to set the attribute to                      | array   |                                                    |           |
| ValueType           | The type of data being added                           | string  | String,Binary,Dword,QWord,MultiString,ExpandString |           |
| Ensure              | State if the value attribute should exist or not       | string  | Present, Absent                                    |           |
| Hex                 | Is the value a hex value                               | boolean | true, false                                        |           |
| Force               | Whether to force the value                             | boolean | true, false                                        |           |
| Notifies            | An array containing the services to notify             | array   |                                                    |           |
| NotifiesServicePath | Path to the file to update                             | string  |                                                    |           |
| Reboot              | Specify if machine should reboot after registry change | boolean |                                                    |           |

### Description

This is a direct copy of the the standard DSC Registry Resource with a modification.  For information about how the resource works please refer to the page .

The modification that has been made here is to alert services when settings that they rely on have been changed.  When they have POShChef will restart any services that have been listed as needing notification.  Please see the section [[Notifications]] for more information.

### Examples

#### Update registry key and notify MSDTC service to restart

```
    POSHChef_Registry "Update Registry" {
        Ensure = "Present"
        Key =  "HKEY_LOCAL_MACHINE\Software\Microsoft\MSDTC\Security"
        ValueName = "NetworkDTcAccess"
        ValueData = "1"
        ValueType = "DWord"
        Notifies = @("MSDTC")
        NotifiesServicePath = "C:\POSHCHef\notifications\service.txt"
    }
```

This will ensure that the registry setting for MSDTC is set correctly.  If the value has been modified from what was already there then a notification will be regsitered with POSHChef for the MSDTC service to be restarted.