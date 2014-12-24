## Test Handler

A test handler is run after the main DSC run and only if that has passed correctly.  The test handler will then run all the tests that it has been designed to do and pass back information to POSHChef.

In the event of a test failure POSHChef will fail the run with an error messages that will be passed to the report handlers.

By default test handlers are not run.  The enable it the following attribute must be set in a cookbook, role or environment:

```PowerShell    
@{
    tests = @{
        enabled = $true
    }
}
```

### Parameters

The following parameters can be passed to the function.

|    Name    |                       Description                       |
|------------|---------------------------------------------------------|
| status     | The status of the chef run                              |
| attributes | All the attributes that have been resolved for the node |

POSHChef will analyse the function that it is about to run and will ensure that only the parameters that the function accepts will be passed to it.

The test handler must have the following signature:

```PowerShell
function Test-Handler {

    return $test_results
}
```

### Return 

A test handler must return an object with the following structure:

```PowerShell
@{
    total = 10
    failed = 0
    duration = 230
}
```
