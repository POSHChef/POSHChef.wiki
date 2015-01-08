Tutorial
========

There are a lot of moving parts within POSHChef and it can be quite daunting to get up and running with it.  Although the excellent [Chef documentation]('http::/docs.chef.io') are a great way to get up to speed with the concepts there are some differences that need to be highlighted before writing a recipe for POSHChef.

This tutorial will illustrate how to create a cookbook from scratch with a simple template to write out a text file.

The following steps will need to be completed for this:

 1. Create cookbook
 2. Update metadata files
 3. Create Template
 4. Create default recipe
 5. Create tests (optional)
 6. Upload to Chef server
 7. Create role
 8. Upload role
 8. Assign Role to node
 9. Execute POSHChef on server

For this tutorial to work there are a few assumptions that have been made.

 * Chef server is up and running
 * POSHChef has been installed and configured on a node and that node is registered with Chef
 * The workstation this tutorial is being run on has POSHChef (including POSHKnife) configured correctly and can upload items to the Chef server.
 * The top level chef-repo is located in c:\chef-repo
