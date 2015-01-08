## Execute POSHChef

Now that the node has been configured on the Chef server it is time to run POSHChef on the actual server.

Log on to the machine using RDP and then in a PowerShell window run the following command:

```PowerShell
PS C:\> poshchef
```

This will contact the Chef server and get the runlist that has been assigned to it.  POSHChef will then resolve all of the cookbooks that are required and download each one (if it does not exist locally or has changed).

The recipes will be run in the order that they have been specified which will generate a MOF which will then be analyzed and run by Desired State Configuration (DSC).

If the optional tests have been added to the run list the last thing that will happen will be for POSHChef to run the Pester test handler to ensure that the file does indeed exist.

There will be a lot of output from the command.  The following shows what would be expected from the DSC run:

```text
Perform operation 'Invoke CimMethod' with following parameters, ''methodName' = SendConfigurationApply,'clas
sName' = MSFT_DSCLocalConfigurationManager,'namespaceName' = root/Microsoft/Windows/DesiredStateConfiguration'.
An LCM method call arrived from computer LPX-12G-1987EA with user sid S-1-5-21-2044356590-1927958616-312552118-48906.
[LPX-12G-1987EA]: LCM:  [ Start  Set      ]
[LPX-12G-1987EA]: LCM:  [ Start  Resource ]  [[CookbookFile]Pester Tests Handler]
[LPX-12G-1987EA]: LCM:  [ Start  Test     ]  [[CookbookFile]Pester Tests Handler]
[LPX-12G-1987EA]:                            [[CookbookFile]Pester Tests Handler] Using cookbook file: C:\POSHChef\cache\cookbooks\Pester\files\default\pester-test-handler.ps1
[LPX-12G-1987EA]:                            [[CookbookFile]Pester Tests Handler] Getting checksum for cookbook file
[LPX-12G-1987EA]:                            [[CookbookFile]Pester Tests Handler] pL8bbCB0E/i/fWgKj5jw7g==
[LPX-12G-1987EA]:                            [[CookbookFile]Pester Tests Handler] Getting checksum for existing file: C:\POSHChef\handlers\test\pester-test-handler.ps1
[LPX-12G-1987EA]:                            [[CookbookFile]Pester Tests Handler] pL8bbCB0E/i/fWgKj5jw7g==
[LPX-12G-1987EA]: LCM:  [ End    Test     ]  [[CookbookFile]Pester Tests Handler]  in 0.0790 seconds.
[LPX-12G-1987EA]: LCM:  [ Skip   Set      ]  [[CookbookFile]Pester Tests Handler]
[LPX-12G-1987EA]: LCM:  [ End    Resource ]  [[CookbookFile]Pester Tests Handler]
[LPX-12G-1987EA]: LCM:  [ Start  Resource ]  [[Template]Tutorial Template]
[LPX-12G-1987EA]: LCM:  [ Start  Test     ]  [[Template]Tutorial Template]
[LPX-12G-1987EA]:                            [[Template]Tutorial Template] Using template file: C:\POSHChef\cache\cookbooks\trainee\templates\default\settings.json.tmpl
[LPX-12G-1987EA]: LCM:  [ End    Test     ]  [[Template]Tutorial Template]  in 0.0640 seconds.
[LPX-12G-1987EA]: LCM:  [ Start  Set      ]  [[Template]Tutorial Template]
[LPX-12G-1987EA]:                            [[Template]Tutorial Template] Writing patched template: C:\Windows\Temp\settings.json
[LPX-12G-1987EA]: LCM:  [ End    Set      ]  [[Template]Tutorial Template]  in 0.1330 seconds.
[LPX-12G-1987EA]: LCM:  [ End    Resource ]  [[Template]Tutorial Template]
[LPX-12G-1987EA]: LCM:  [ End    Set      ]
[LPX-12G-1987EA]: LCM:  [ End    Set      ]    in  0.3350 seconds.
Operation 'Invoke CimMethod' complete.
Time taken for configuration job to complete is 0.384 seconds
```

The end of the output will contain information about how long it took for POSHChef to complete the run and if the tests have been enabled the output from the tests, for example:

<img src="../wiki/images/poshchef_status.png" alt="POSHChef run status">

This screenshot shows how long the run took and that there was one test and it passed.
