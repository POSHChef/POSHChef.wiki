# Invoke-ChefQuery

NOTE:  This is not an exported cmdlet from POSHChef.  However it is included here as it can be used in custom plugins which will have access to this cmdlet.

This cmdlet is responsible for execute the REST request against the chef server.  It will use the configuration file to determine the private key to use to sign the requests and build up the correct headers.

Any REST request that can be submitted to the Chef server can be achieved using this cmdlet.  The following page has information about the [Chef server API](https://docs.chef.io/api_chef_server.html]).

## Parameters

The following parameters can be passed

| Argument    | Mandatory | Description                                                          | Default          |
|:------------|:----------|:---------------------------------------------------------------------|:-----------------|
| uri         | true      | The REST request                                                     |                  |
| method      |           | The method to use with the request                                   | GET              |
| data        |           | If the request is a POST or a PUT this is the payload to send        |                  |
| raw         |           | State if the response should be sent in raw form or as an object     | false            |
| contenttype |           | The content type to be used for the request                          | application/json |
| passthru    |           | Pass an errors that have been generated back to the calling function | false            |

## Examples

### Example 1

```PowerShell
Invoke-ChefQuery -uri "/clients"
```

Retrieve a list of clients that are known to the chef server.

### Example 2

The following JSON will be used to update the ```tutorial-01``` node on the chef server.

```JSON
{
  "name": "tutorial-01",
  "chef_environment": "_default",
  "run_list": [
    "recipe[base]"
  ]
  "json_class": "Chef::Node",
  "chef_type": "node",
  "normal": {
    "tags": [ ]
  },
  "default": {
  },
  "override": {
  }
}
```

The JSON is set in a variable called ```$payload```.

```PowerShell
Invoke-ChefQuery -uri "/nodes/tutorial-01" -method PUT -data $payload
```

This will set the run list for the node to 'recipe[base]'.  The node has to exist for this work as the method is PUT.
