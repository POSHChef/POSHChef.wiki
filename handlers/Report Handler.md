## Report Handler

A report handler passes information about the POSHChef run to a different location, e.g. Logstash or Elasticsearch.  One reason for doing this is that it is possible to chart the successful and failed runs of POSHChef using Graphite, and example of which is shown below:

Report handlers are run at the end of the POSHChef run.

### Parameters

The following parameters can be passed to the function.

|    Name    |                       Description                       |
|------------|---------------------------------------------------------|
| status     | The status of the chef run                              |
| attributes | All the attributes that have been resolved for the node |

POSHChef will analyse the function that it is about to run and will ensure that only the parameters that the function accepts will be passed to it.

The test handler must have the following signature:

```PowerShell
function Report-Handler {

}
```

### Return 

A report handler does not return anything to the calling process.
