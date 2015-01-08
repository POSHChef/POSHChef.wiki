# Limitations

Whilst POSHChef attempts to imitate Chef as closely as it can, there are some limitations that still remain.  These will be addressed in time, and hopefully some of them will be picked up by the community

* Default is the only level of priority that is supported
* There is no specificity when writing out cookbook or template files
* It is not possible to include a recipe from another recipe
    - Although this will not be too long in coming as it is being worked on at the moment
* It has not been tested against Hosted Chef
* It has only been tested against Open Source Chef 11.x
* It does not check for frozen cookbooks during upload
* It does not check that dependent cookbooks are available on the chef server before uploading
* Only one cookbook can be uploaded at any one time

Third party DSC resources can be incorporated into cookbooks, however without modification they cannot supply notifications to services for example.  A feature that is being worked on for POSHChef is the ability to wrap such resources so that they can be used as is but still take advantage of the functionality given by POSHChef.  This would also make writing resources for cookbooks much easier.
