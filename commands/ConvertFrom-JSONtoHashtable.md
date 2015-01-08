# ConvertFrom-JSONtoHashtable

Although PowerShell contains a function to convert a JSON string into an object it converts it to a PSCustomObject.  This is not acceptable for a couple of reasons.

POSHChef augments the object that is generated.  When modifing a PSCustomObject members have to be added rather than just adding a new item to a hashtable.

When ConvertFrom-JSON executes, it is case insensitive so there can be issues when valid JSON is not converted properly, e.g.

``` PowerShell
$json = @'
{
    "POSHChef": {
        "version": "1.2"
    },
    "PoshChef": {
        "basedir": "C:\\POSHChef"
    }
}
'@
```

So the following command:

``` PowerShell
PS C:\> $result = ConvertFrom-Json $json
```

results in the following error:

<img src="../wiki/images/convert_from_json_failure.png" alt="POSHChef Icon">

The ```ConvertFrom-JSONtoHashtable``` cmdlet uses the .NET JavaScript library to convert the JSON into a hastable which is much easier to modify and it is case sensitive so the if the command is modified to:

``` PowerShell
PS C:\> $result = ConvertFrom-JsonToHashtable $json
```

There are no errors and the result is a Dictionary`2 object which can used as a Hashtable:

<img src="../wiki/images/convert_from_json_to_hashtable.png" alt="POSHChef Icon">

## Parameters

The following table shows the options for the cmdlet.

| Argument    | Mandatory | Description                             | Default |
|:------------|:----------|:----------------------------------------|:--------|
| InputObject | Yes       | The JSON object to turn into dictionary |         |

## Examples

### Example 1

``` PowerShell
PS C:\> $result = $json | ConvertFrom-JsonToHashtable
```

The command supports using the pipeline to pass in data.  This is the equivalent to the command used in the description of this cmdlet.
