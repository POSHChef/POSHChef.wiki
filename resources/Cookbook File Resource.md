## Cookbook File Resource

Full Name:  POSHChef_CookbookResource
Friendly Name:  CookbookFile

### Synopsis

Copy a file form a cookbook to a specified location on disk

### Parameters

|         Name        |                        Description                        |   Type   | Permitted Values | Mandatory |
|---------------------|-----------------------------------------------------------|----------|------------------|-----------|
| Source              | Name of the file to copy from cookbook                    | String   |                  | true      |
| Destination         | Where on disk the file should be copued to                | String   |                  | true      |
| Ensure              | State whether the file should exist or not                | String   | Absent, Present  |           |
| Cookbook            | Name of the cookbook containing the file                  | String   |                  |           |
| CacheDir            | Path to the cache dir containing the downloaded cookbooks | String   |                  |           |
| Notifies            | Array of services to notify to restart after file copy    | String[] |                  |           |
| NotifiesServicePath | Path to the services notification file                    | String   |                  |           |
| Reboot              | Specify if the machine should be rebooted after a change  | Boolean  |                  |           |

### Description

This resource allows static files to be stored with a cookbook and then written out the to the filesystem as required.  Such things that this is useful for are license keys which are required but do not change when they are copied to disk.

If the requirement is to modify a file before it is copied to disk then please refer to the [[Template Resource]].

The ```Source``` parameter is a relative path to the files directory in the POSHChef section of the named cookbook.

The ```CacheDir``` parameter is optional.  This is the path to where POSHChef has downloaded cookbooks and recipes to.  POSHChef will attempt to derive this path if it is has not been provided.

It is possible to specify the cookbook from which the file should be copied by using the ```cookbook``` parameter.  Normally this will be the name of the cookbook that the recipe is part of.

### Examples

#### Licence key

```
    CookbookFile "Licence Key" {
        Source = "licence.dat"
        Destination = "c:\oven\licence.dat"
        Ensure = "Present"
        Cookbook = "OvenCleaner"
    }
```

This example will copy the ```licence.dat``` file from the 'OvenCleaner' cookbook in the directory:

    C:\POSHChef\cache\cookbooks\OvenCleaner\files\default\licence.dat

into the destination ```c:\oven\licence.dat```.  It will ensure that the directory exists before attempting to save the file on disk.

