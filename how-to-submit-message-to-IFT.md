# Submitting a message to the IBM Food Trust&trade; system 

Contents:
* [Overview](#overview)
* [Prerequisuites](#prerequisites)
* [Manual Submission](#manual-submission)
* [Automatic Submission](#automatic-submission)

## Overview

This document describes how to upload test XML to the IFT Integration environment. There are two methods for submitting XML messages: Manually via Swagger or using an automated workflow.

### System Diagram
![System Flow](images/System_Flow.png) 

## Prerequisites
You will need an IBM ID to complete the process; this IBM ID must also be registered with Food Trust by the admin chosen within your organization, using the Manage Users Dashboard, at https://food-safety-bc-integration.mybluemix.net/manageUsers. Attention: To upload XMLs programmatically, you must create System IDs.

1. User registration

    **Before you can submit data to the IBM Food Trust&trade; system, you must first have a registered account.**
 
    You will need an IBM ID to complete the process; this IBM ID must also be registered with the Food Trust Solution by the admin chosen within your organization, using the [Manage Users Dashboard](https://food-safety-bc-integration.mybluemix.net/manageUsers).

2. System ID

    1.	Identity-client.jar [(download link)](https://ibm.box.com/s/w7t219vjnyagynd3g3bukzwn64esbtom) - additional information can be found in the attached README.md file. 
    2.	A System ID must be registered with the Food Trust Solution on the [user management page](https://food-safety-bc-integration.mybluemix.net/manageUsers). (***Link has FS in it***)

    You must manually record the following:

    - System ID 
    - Client ID 
    - Secret. (System IDs are automatically granted data upload access.)


## Manual Submission

create an asset using the Swagger API Connector

You will use the Swagger API to upload your XML at https://fs-connector.mybluemix.net/swagger-ui.html#!/Assets/createAssetUsingPOST . The createAssetUsingPOST API is called, which creates your Food Safety Solution asset. 

Use the following steps to manually create a Food Safety Solution asset:

1.	Sign in to IBM using your IBM ID (described above). 
2.	Connect to the Swagger API page at the URL specified above.
3.	Click "Create asset" to expand the POST /fs/connector/v1/assets method. 
4.	Open one of your XML docs for EPCIS events or PO/RA/DA and paste the contents into the "asset" field. 
5.	Click the "Try it out!" button, under Response Messages.
6.	For success, a 201 response message is displayed. For failure, a 40x response message is displayed, with an explanation.


## Automated Submission 

**Note: A valid token is a prerequisite. See [here](how-to-get-auth-token) for instructions using an example POST request using CURL to send the EPCIS_Observation.xml**

1. Retrieve token from IFT Authentication.
1. Send POST request to IFT System <fs-connector.mybluemix.net/fs/connector/v1/assets>
    1. Put token in Authorization header with value `Bearer (token)`
1. Send xml file to IFT solution
1. Receive Asset ID from system, which denotes successful POST.

### Curl
Example CURL command: 

```powershell
$ curl -X POST --header 'Content-Type: application/xml' --header 'Accept: application/json' --header 'Authorization: Bearer eyJhbGciOiJSUzI1NiIsInR5cCI6IkpXVCJ9.eyJvaWQiOiI5ZGQ1Y2ZhZi04MDJiLTRjNzAtOGFlMy0wNzcwMjMyZjYxYTEiLCJ1aWQiOiIzZWUxMzU0YS03ZWRiLTQwNjQtOGMxNC0yODFhNzZkZTE1NGYiLCJyaWQiOlsiZDJlZDU4ZmMtYmRiMi00NjI1LWJlMjctZDBlZWNkMmVmZTU5Il0sImlhdCI6MTUwNjAxODI3My4yNzUsImV4cCI6MTUwNjAyOTA3MywiaXNzIjoiSUJNLUdURCJ9.HCCz1XM4PNDl9f1aLDe4g1gus-mb1KuxrGCALxKXlmel3tz1YQzH03QPRidkas3AT00IE9HgKZGQ-N7V5VLxpstGr1sG8qngG2DifEWE91YvypuHR6e4S-w7h4CgEQQ629zWoKDjYPX_29ocW9unrZZ_eFfcdiul73bWDThLXuX6gywiecyx5PT7wXywUFvRkyUEUl7eDxcX2qUR23-QgD-wMsWNRF6Csqxb-EWgE4UONngDV0N4s6m7TwyzTohWDyEpFf4tF5KJ9gJnXa-7DNbubOXutaCkqr_Tyde8MG_H6WnEmg1mqENqZjZMaJ0L1nY9neG54fHbPwc7TSZUvQ' -d @EPCIS_Observation.xml 'https://fs-connector.mybluemix.net/fs/connector/v1/assets'
```

Common error responses to the CURL command, and their solutions, can be found [here](IFT-Error-Messages)

### Bash
A sample Bash script can be found [here](files/scripts/POST_IFT.sh).
The script can be run with one simple line.

```powershell
$ POST_IFT.sh -t Token -f File
```

Where **Token** is your authentication token, and **File** is the xml file you wish to upload. Once the file has been uploaded you will receive the Asset ID of the file you just uploaded, or you will receive an error. Potential error resolutions can be found [here](IFT-Error-Messages).
