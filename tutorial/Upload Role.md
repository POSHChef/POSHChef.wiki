## Upload Role

Now that the role has been created it needs to be uploaded to the Chef server so that it can be used.

To upload the role the upload_role plugin of POSHKnife is used.  This requires the full path to the file.

```PowerShell
PS C:\> poshknife role upload -path c:\chef-repo\roles\trainee.json
```

The output from the role will be similar to the following:

<img src="../wiki/images/poshknife_role_upload.png" alt="POSHKnife Role Upload">
