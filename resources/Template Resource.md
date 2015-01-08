## Template Resource

Full Name: POSHChef_TemplateResource
Friendly Name: Template

### Synopsis

Take a tokenised template file from the cookbook, renders the token values and saves to the desired location on disk.

### Parameters

| Name                | Description                                                                          | Type     | Permitted Values | Mandatory | Default |
|:--------------------|:-------------------------------------------------------------------------------------|:---------|:-----------------|:----------|:--------|
| Source              | Name of the file to copy from cookbook                                               | String   |                  | true      |         |
| Destination         | Where on disk the file should be copued to                                           | String   |                  | true      |         |
| Ensure              | State whether the file should exist or not                                           | String   | Absent, Present  |           |         |
| Cookbook            | Name of the cookbook containing the file                                             | String   |                  |           |         |
| CacheDir            | Path to the cache dir containing the downloaded cookbooks                            | String   |                  |           |         |
| Notifies            | Array of services to notify to restart after file copy                               | String[] |                  |           |         |
| NotifiesServicePath | Path to the services notification file                                               | String   |                  |           |         |
| Reboot              | Specify if the machine should be rebooted after a change                             | Boolean  |                  |           |         |
| Attributes          | A JSON string of the attributes to pass to the resource                              | String   |                  |           |         |
| Variables           | JSON string of recipe derived values that are not attributes to pass to the template | String   |                  |           |         |
| BeginTag            | The characters used to denote the beginning of the token value in the template       | String   |                  |           | [[      |
| EndTag              | The characters used to denote the end of the token value in the template             | String   |                  |           | ]]      |

### Description

This resource takes the named template file from the specified cookbook and passes it through a rendering engine.  This engine is a regular expression analyser that looks for the begin and end tags in the text.  This is assumed to be valid PowerShell and its resultant value will be the replacement value for the token.

The engine does not work with multi-line powershell commands so it is not as powerful as Ruby's ERB engine.  If there is any computation that is required in the template it is recommended that this is perfomed in the recipe and passed to the template as a variable.

The 'Attributes' and 'Variables' objects should be passed to the template as a JSON string.  This is due to a limiation in DSC where is it not possible to pass nested hashtables using the DSC engine.  By passing as JSON string it can be passed in its entirety and the resource will turn it is into a hashtable to work with.

The ```Source``` parameter is a relative path to the templates directory in the POSHChef section of the named cookbook.  The file should end in '.tmpl' to denote to the system that it is template file that needs to be evaluated.

The ```CacheDir``` parameter is optional.  This is the path to where POSHChef has downloaded cookbooks and recipes to.  POSHChef will attempt to derive this path if it is has not been provided.

It is possible to specify the cookbook from which the file should be copied by using the ```cookbook``` parameter.  Normally this will be the name of the cookbook that the recipe is part of.

### Examples

#### Database Path

This example configures a fictitious database engine with the path to its database.  The name of the cookbook is 'tutorial' and the 'config' recipe is to be created.

The template file is called 'dbsettings.conf.tmpl' and is saved in the cookbook template directory 'tutorial\templates\default'.  Its contents are as follows:

```json
{
  "settings": {
    "db": {
      "path": "[[ $variables.dbpath ]]"
    }
  }
}
```

Now the template resource will be used in the 'config' recipe like:

```PowerShell
Template "Database Configuration" {
  Source = "dbsettings.conf.tmpl"
  Destination = "C:\DB\dbsettings.conf"
  Ensure = "Present"
  Variables = @{dbpath = "d:\database"} | ConvertTo-Json -Depth 999
  Cookbook = "tutorial"
}
```

If this was a real world recipe and the run executed properly a file ```C:\DB\dbsettings.conf``` would be created and would have the following contents:

```json
{
  "settings": {
    "db": {
      "path": "d:\\database"
    }
  }
}
```
#### Passing attributes

The attributes parameter works in the same way as variables as shown in the previous example.

```text
Hello [[ $node.hostname ]]
```

The above file is save in the template area as 'greeting.txt.tmpl'.

The resource is then be configured thus:

```PowerShell
Template "Greeting" {
  Source = "greeting.txt.tmpl"
  Destination = "C:\Windows\temp\greeting.txt"
  Ensure = "Present"
  Attributes = $node | ConvertTo-Json -Depth 999
  Cookbook = "tutorial"
}
```

This will ensure that all the attributes for the run are passed to the template so it can be rendered.  So the text of the file would be similar to the following:

```text
Hello turtorial-node-01
```
