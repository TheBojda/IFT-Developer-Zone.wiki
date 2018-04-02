# Uploading data to IBM Food Trust&trade; 

Contents:
* [Overview](#overview)
* [Prerequisuites](#prerequisites)
* [Manual Submission](#manual-submission)
* [Automatic Submission](#automatic-submission)

## Overview

This document describes how to upload data to IBM Food Trust (IFT). Data is uploaded to IFT by an authenticated and registered user submitting an XML message. If this POST operation is successful, a new asset that defines the data is created on the network. 

IFT users will execute one of two methods to submit data: 

1. Upload data manually, using the Swagger API (human users)
2. Upload data automatically, using a defined workflow (system users and applications).

In either case, the user (human, system or application) uploading the data must be authenticated (and registered with IFT), as shown in the following IFT flow diagram (Figure 1). The user includes their IFT token with each submitted XML message:

    Figure 1. IFT Flow - uploading data
![IFT Flow](images/System_Flow.png) 


## Prerequisites
To upload data (XML messages) to IFT, the user (human, system or application) must have a valid [IBMid](https://www.ibm.com/account/us-en/signup/register.html). Each IBMid must also be registered with IBM Food Trust, by the Organization Administrator: 

1. **Register human users**: Register the user's IBMid (email address) with IFT, at [Manage Users Dashboard](https://food-safety-bc-integration.mybluemix.net/manageUsers).

2. **Register system users and applications**: Obtain a ServiceId for each system user and application by downloading and running [Identity-client.jar](https://ibm.box.com/s/w7t219vjnyagynd3g3bukzwn64esbtom); see the included README.md file for usage details. Then register each generated ServiceId with IFT, at [Manage Users Dashboard](https://food-safety-bc-integration.mybluemix.net/manageUsers). For each ServiceId, the following values must be recorded manually for subsequent authentication: `Service ID`, `Client ID` and `Secret` (token). (Service IDs are automatically granted data upload access.)


## Manual Submission
Use the following steps to manually (using the Swagger API) upload data to IFT. An authenticated and registered user ID (human users only) is required. Each successfully submitted XML message creates an asset on the network:

1. Sign in to IBM with your [IBMid](https://www.ibm.com/account/us-en/signup/register.html).
2. Connect to the Swagger [Food Safety Connector API](https://fs-connector.mybluemix.net/swagger-ui.html#/).
3. Expand the **Assets** **POST /fs/connector/v1/assets** API.
4. From your local system, copy the XML message file contents (e.g. EPCIS event, Purchase Order, Receive Advice or Despatch Advice); then paste the contents into the **Create Asset** API Parameters **asset** field. 
5. At the bottom of the API, upload the XML message (data) by clicking the **Try it out!** button.
6. If successful, a 201 response message is displayed. If an error occurs, a 40x response message is displayed, with an explanation. If necessary, correct the error and retry the **Create asset** API.

## Automated Submission 

Only authenticated system users or applications (ServiceId) can automatically upload data to IFT. Before defining an automated workflow to upload data, ensure that the ServiceId has a valid token and is registered with IFT.
If necessary, follow the process to [obtain a valid token](how-to-get-auth-token) (example POST request using CURL to send EPCIS_Observation.xml).

Complete the following process to configure a system user or application (authenticated ServiceId) to automatically upload data to IFT:

1. Retrieve a token for the ServiceId from IFT Authentication.
1. Start a POST request at https://fs-connector.mybluemix.net/fs/connector/v1/assets.
1. Paste the token in the **Authorization Header**, as follows: `Bearer` &lt;token&gt;.
1. Submit the XML message to IFT.
1. Receive a new Asset ID from IFT, which indicates a successful POST and upload of data.

### Curl
As shown in the following example, the curl command passes the token and an XML message to the API:

```powershell
$ curl -X POST --header 'Content-Type: application/xml' --header 'Accept: application/json' --header 'Authorization: Bearer eyJhbGciOiJSUzI1NiIsInR5cCI6IkpXVCJ9.eyJvaWQiOiI5ZGQ1Y2ZhZi04MDJiLTRjNzAtOGFlMy0wNzcwMjMyZjYxYTEiLCJ1aWQiOiIzZWUxMzU0YS03ZWRiLTQwNjQtOGMxNC0yODFhNzZkZTE1NGYiLCJyaWQiOlsiZDJlZDU4ZmMtYmRiMi00NjI1LWJlMjctZDBlZWNkMmVmZTU5Il0sImlhdCI6MTUwNjAxODI3My4yNzUsImV4cCI6MTUwNjAyOTA3MywiaXNzIjoiSUJNLUdURCJ9.HCCz1XM4PNDl9f1aLDe4g1gus-mb1KuxrGCALxKXlmel3tz1YQzH03QPRidkas3AT00IE9HgKZGQ-N7V5VLxpstGr1sG8qngG2DifEWE91YvypuHR6e4S-w7h4CgEQQ629zWoKDjYPX_29ocW9unrZZ_eFfcdiul73bWDThLXuX6gywiecyx5PT7wXywUFvRkyUEUl7eDxcX2qUR23-QgD-wMsWNRF6Csqxb-EWgE4UONngDV0N4s6m7TwyzTohWDyEpFf4tF5KJ9gJnXa-7DNbubOXutaCkqr_Tyde8MG_H6WnEmg1mqENqZjZMaJ0L1nY9neG54fHbPwc7TSZUvQ' -d @EPCIS_Observation.xml 'https://fs-connector.mybluemix.net/fs/connector/v1/assets'
```

If necessary, review the [CURL error responses and solutions](IFT-Error-Messages).

### Bash
A [sample Bash script](files/scripts/POST_IFT.sh) is available to configure an automated data submission workflow for system users and applications. The code snippet is shown below; the ServiceId authentication *token*, and the XML *File* to upload must be specified:

```powershell
$ POST_IFT.sh -t <token> -f <File>
```

IFT will return a new Asset ID for the uploaded data, or an [error message](IFT-Error-Messages).
