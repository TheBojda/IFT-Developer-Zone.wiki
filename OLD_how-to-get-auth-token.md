# How do I obtain and use an authorization token?

Contents:
* [Prerequisites](#prerequisites)
* [Overview](#overview) 
* [Command Line Example](#command-line-example)

## Prerequisites

To upload data (XML messages) to the IBM Food Trust&trade; solution, an authenticated user must have a registered User ID (human users) or Service ID (system users and applications). Each user must first obtain an [IBMid](https://www.ibm.com/account/us-en/signup/register.html), which their Organization Administrator then registers with the IBM Food Trust solution at [Manage Users Dashboard](https://food-safety-bc.mybluemix.net/manageUsers), as follows:

1. **Register human users**: Register the user's IBMid (email address) with IBM Food Trust, at [Manage Users Dashboard](https://food-safety-bc.mybluemix.net/manageUsers).

2. **Register system users and applications**: Obtain a ServiceId for each system user and application by downloading [Identity-client.jar](https://ibm.box.com/s/w7t219vjnyagynd3g3bukzwn64esbtom) and obtaining a token; see the included README.md file for usage details. Then register each generated ServiceId with IBM Food Trust, at [Manage Users Dashboard](https://food-safety-bc.mybluemix.net/manageUsers). For each ServiceId, the following values **must be recorded manually** for subsequent authentication: `Service ID`, `Client ID` and `Secret` (token). (Service IDs are automatically granted data upload access.)

## Overview

Complete the following steps to programmatically connect to IBM Food Trust and create Food Trust Solution assets: 
1.	Download and unzip the attached Identity client file (identity-client.jar).
2.	Open the resources/config.json file and update the username text with the SystemId, client_id, and secret.
3.	Run the following java command for the identity-client.jar file:

```powershell
$ java -cp ./:./identity-client.jar:./json-simple-1.1.jar:. IdentityClientExample
```

This returns:

```powershell
Success - token obtained.  Token: eyJhbGciOiJSUzI1NiIsInR5cCI6IkpXVCJ9.eyJvaWQiOiI5ZGQ1Y2ZhZi04MDJiLTRjNzAtOGFlMy0wNzcwMjMyZjYxYTEiLCJ1aWQiOiJhMzcyZDk3MS0yMzcxLTRkMjEtOTBhYy02YWFlZGExNWE0NTMiLCJyaWQiOlsiZDJlZDU4ZmMtYmRiMi00NjI1LWJlMjctZDBlZWNkMmVmZTU5Il0sImlhdCI6MTUwNjAwMTE2NC4yODQsImV4cCI6MTUwNjAxMTk2NCwiaXNzIjoiSUJNLUdURCJ9.GXIPfJBgbt8RuYSMteRmzvKD4gmKOaFauJZEb3kaRN37GeKvo4Uz4iOUE4DHqlDYHDGbaF3hP4tp-PRTH-5qctvTBoavHXAaoPFzMqIskytpDQNRcHzs3e0iP13fUTwNlKKZP8AU8k5g2KioYIERgboBre82twCKSp_nT3CjjG0HEsnNscqZOz4SPyRJSznRINni5YN03CMa5a4e9VcdxW9-jZ6Z7jBoaXx0PbaxNU6Fp1nolpYJ1WlQ6I6JVwGL4BmXy8ZyhBubpkn7bsEcI5a7m_vCALC5r6riC4WE_pic9APY9SC85bJpbke9GUS9_VGBxCgBKwK_cIoD4dllbw
```

Note: The returned token (above) can be used in consecutive calls. 

### Command Line Example

The following command line example POST request uses the CURL command to send the the message file **EPCIS_Observation.xml** to the IBM Food Trust integration zone (URL). The user's Bearer token is specified:

```powershell
$ curl -X POST --header 'Content-Type: application/xml' --header 'Accept: application/json' --header 'Authorization: Bearer eyJhbGciOiJSUzI1NiIsInR5cCI6IkpXVCJ9.eyJvaWQiOiI5ZGQ1Y2ZhZi04MDJiLTRjNzAtOGFlMy0wNzcwMjMyZjYxYTEiLCJ1aWQiOiIzZWUxMzU0YS03ZWRiLTQwNjQtOGMxNC0yODFhNzZkZTE1NGYiLCJyaWQiOlsiZDJlZDU4ZmMtYmRiMi00NjI1LWJlMjctZDBlZWNkMmVmZTU5Il0sImlhdCI6MTUwNjAxODI3My4yNzUsImV4cCI6MTUwNjAyOTA3MywiaXNzIjoiSUJNLUdURCJ9.HCCz1XM4PNDl9f1aLDe4g1gus-mb1KuxrGCALxKXlmel3tz1YQzH03QPRidkas3AT00IE9HgKZGQ-N7V5VLxpstGr1sG8qngG2DifEWE91YvypuHR6e4S-w7h4CgEQQ629zWoKDjYPX_29ocW9unrZZ_eFfcdiul73bWDThLXuX6gywiecyx5PT7wXywUFvRkyUEUl7eDxcX2qUR23-QgD-wMsWNRF6Csqxb-EWgE4UONngDV0N4s6m7TwyzTohWDyEpFf4tF5KJ9gJnXa-7DNbubOXutaCkqr_Tyde8MG_H6WnEmg1mqENqZjZMaJ0L1nY9neG54fHbPwc7TSZUvQ' -d @EPCIS_Observation.xml 'https://fs-connector-integration.mybluemix.net/fs/connector/v1/assets'
```

**Note:** To send the XML message file to another zone, update the URL at the end of the CURL command.**

The CURL command returns the following message:

```json
[
  {"ids":
      ["urn:ibm:provenance:asset:event:observation:9dd5cfaf-802b-4c70-8ae3-0770232f61a1:default:default:e2952199846fee144b34f06ea5485d2afbb04edc7297c03bf19c03ab8b3060e6"]
  }
]
```

