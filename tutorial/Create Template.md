## Create Template

The template file can be any format that is required as long as it is text based.  This means it is possible for it to be XML, JSON, Text, YAML or any other format that an application or service requires it to be.

The template is intended to be similar in all configurations across all servers that are managed by POSHChef, with the differences coming from the Roles that are applied to the server and the environment that the server has been assigned to.

In this section a file will be written to the server from the template in the cookbook.  This template is just a simple JSON file that contains the name of the node which might be used by an application.

### Template

Write out or copy the following text into the file 'files\POSHChef\tutorial\templates\default\settings.json.tmpl'.

```json
{
  "settings": {
    "name": "[[ $attributes.hostname ]]"
  }
}
```

As can be seen this file has been augmented with a special tag that means POSHChef will evaluate the text between the delimiters '[[' and ']]' as PowerShell code.

In this case the hostname that is within the ```$attributes``` variable will be placed in the file.

NOTE:  This is currently limited to one line, but due to the way in which PowerShell works it is possible to put more advanced commands on one line.  However it is recommended that any advanced calculations should be carried out in the recipe and passed as a variable.
