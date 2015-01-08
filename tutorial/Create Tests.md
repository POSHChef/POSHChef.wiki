## Create Tests (Optional)

One of the functions built into POSHChef is the ability to perform tests on the server after the run has completed.

NOTE:  In order to run tests a testing cookbook that contains a handler is required.  There is one on the POSHChef Github site called ```Pester``` which will run Pester tests.  If tests are required in this tutorial please download this cookbook.  Its default recipe will be added to the runlist of the node.

### Write the Test

This is a very simple test that will just check that the file has been created in the ```C:\Windows\Temp``` directory.

Copy or write the following code to the file ```files\default\POSHChef\tutorial\files\default\tests\tutorial_default.tests.ps1```.

NOTE:  To avoid naming conflicts in the output of the tests it is recommended that the tests are named based on the cookbook and the recipe name.

```PowerShell
<#

.SYNOPSIS
Check that the default recipe has created a file in C:\Windows\Temp

#>

# Read in the attributes for the node so that they can be tested
$attributes_file = (Get-Variable -Name test_attributes -Scope Global).Value

# If the file exists read it in
if (Test-Path -Path $attributes_file) {
  $attributes = Get-Content -Path $attributes_file -Raw | ConvertFrom-Json
  } else {

    Write-Log -LogLevel Error -Message ("Attributes file cannot be found: {0}" -f $attributes_file)
    return
  }


  Describe "[trainee::default]" {

    it "has created the file" {

      # Test that the file has been created
      Test-Path -Path "C:\Windows\Temp\settings.json" | Should be $true

    }
  }
```

As can be seen from this test, it is possible to use an attribute so that the tests become more dynamic.  For more information regarding writing tests for the Pester cookbook, please refer to the Pester cookbook README file.
