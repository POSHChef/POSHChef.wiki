
# Script to perform the publication of the Wiki to the POSHChef.io website
#
# Author: Russell Seymour

[CmdletBinding()]
param (
  [string]
  # Username to use when talking to the rest interface
  $username,

  [string]
  # Password associated with the specified username
  $password,

  [string]
  # Baseuri for publoshing information
  $baseuri
)
# Get the username and password from the environment if they have not been specified
# on the function call
if ([String]::IsNullOrEmpty($username)) {
  $username = $env:API_USERNAME
}

if ([String]::IsNullOrEmpty($password)) {
  $password = $env:API_PASSWORD
}

if ([String]::IsNullOrEmpty($baseuri)) {
  $baseuri = $env:API_BASEURI
}

# If no username or password have been set then error
if ([String]::IsNullOrEmpty($username) -or [String]::IsNullOrEmpty($password)) {
  $message = "##myget[buildProblem description='A username and password must be specified']"
  Write-Output $message
} else {

  Add-Type -AssemblyName System.Drawing

  # Create the credentials header using the information in the enviornment
  $basic_auth = [Convert]::ToBase64String([Text.Encoding]::ASCII.GetBytes(("{0}:{1}" -f $username, $password)))

  # Build up the headers for the request
  $headers = @{
    Authorization = ("Basic {0}" -f $basic_auth)
  }

  # Get all of the MD files from the current directory
  $here = "{0}\" -f (Split-Path -Parent -Path $myInvocation.MyCommand.Definition)
  $wiki_files = Get-ChildItem -Path $here -Recurse -include "*.md"

  foreach ($wiki_file in $wiki_files) {

    # determine the relative path from the here so that the location can be set properly
    $pattern = [System.Text.RegularExpressions.Regex]::Escape($here)
    $relative_path = $wiki_file.FullName -replace $pattern, ""

    # Use the relative path to determine filename and the location
    $title = Split-Path -Path $relative_path -Leaf
    $title = [System.IO.Path]::GetFileNameWithoutExtension($title)
    $location = Split-Path -Path $relative_path -Parent

    $content = (Get-Content -Path $wiki_file.FullName -Raw).ToString()

    # build up the payload to POST to the server
    $postbody = @{
      format = "markdown"
      location = $location
      title = $title
      type = "documentation_poshchef"
      content = $content
      template = "documentation"
    } | ConvertTo-Json -Depth ([Int]::MaxValue)

    # Now build up the argument hash for the arguments to be passed to the command
    $splat = @{
      method = "POST"
      body = $postbody
      headers = $headers
      contenttype = "application/json"
      usebasicparsing = $true
      uri = "{0}/content/{1}" -f $baseuri, $title
    }

    # Output information about the document being uploaded
    Write-Output ("Uploading: {0}" -f $title)
    $status = Invoke-WebRequest @splat
    $status.content

  }

  # Now iterate around the images and upload these as well
  $image_dir = Join-Path $here "\images"
  $image_files = Get-ChildItem -Path $image_dir -Recurse

  foreach ($image_file in $image_files) {

    # Get the mimetype of the image
    $mimetype = [System.Web.MimeMapping]::GetMimeMapping($image_file.FullName)

    $img = New-Object System.Drawing.Bitmap $image_file.FullName

    # determine the subdiretory
    $parent = Split-Path -Path $image_file.FullName -Parent
    $subdir = $parent -replace [System.Text.RegularExpressions.Regex]::Escape($image_dir.ToString()), ""

    # set the subdir if it null
    if ([String]::IsNullOrEmpty($subdir)) {
      $subdir = "."
    } else {
      $subdir = $subdir -replace "\\", "\/"
    }

    # build up the body of the document to post to the URL
    $postbody = @{
      mimetype = $mimetype
      size = $image_file.length
      itemtype = "image"
      data = [convert]::ToBase64String((get-content $image_file.FullName -encoding byte))
      height = $img.Height
      width = $img.width
      subdir = $subdir
      filename = $image_file.Name
      template = "documentation"
    } | ConvertTo-Json

    # Build up hashtable of arguments to post
    $splat = @{
      method = "POST"
      body = $postbody
      headers = $headers
      contenttype = "application/json"
      usebasicparsing = $true
      uri = "{0}/asset/{1}" -f $baseuri, $image_file.basename
    }

    # Output information about the image being uploaded
    Write-Output ("Uploading Image: {0}" -f $image_file.basename)
    $status = Invoke-WebRequest @splat
    $status.content
  }
}
