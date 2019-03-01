# XML Generator

**Usage of XML Generator is deprecated and functionality will be restricted.**

**Contents:**
1. [Overview](#overview)
1. [Usage](#usage)
1. [API Responses](#api-responses)

## Overview
IBM Food Trust XML Generator converts JSON objects into valid XML files for uploading to IBM Food Trust object storage. XML Generator can create single event XML files, and XML scenarios, which are groups of messages that represent logical supply chain processes. 

**Attention**: To comply with data privacy laws, **NO** data that personally identifies an individual can be submitted to IBM Food Trust.

## Entitlement Mode

All JSON submitted to the endpoints (excluding the scenario endpoint) may contain an optional metadata node where entitlement mode defaults can be overwritten.

JSON with a specified entitlement mode will generate XML with metadata/entitlement mode.  When the XML is submitted to the IBM Food Trust API without an entitlement mode, the default entitlement is applied.

Please see [data entitlement and access control](Data-Entitlement-and-Access-Control) to learn about Data Entitlement and default access control levels please visit our Documentation section.

Note:  The Data Entitlement documentation discusses setting the entitlement mode via an IFT-Entitlement-Mode header when submitting the XML to the IBM Food Trust API.  This takes precedence over setting the entitlement mode in JSON or XML.

Example JSON with Entitlement Mode:
```
  {
    "metaData" : {
      "entitlementMode" : "open"
    },
    "party" : [ {
      "isPartyActive" : true,
      "registeringParty" : "1111112222224",
      "gln" : "1111112222224",
      "partyAddress" : {
        "city" : "Newberry Springs",
        "name" : "Bobs Farm House"
      },
      "partyRole" : [ {
        "partyName" : "Bobs Farm House",
        "partyRoleCode" : {
          "value" : "FARM"
        }
      } ]
    } ]
  }
``` 

## Usage
To submit JSON to the [**XML Generator API**](https://food.ibm.com/ift/api/xml-generator/swagger-ui.html), the user must be registered and authenticated to the IBM Food Trust solution. The user must also [obtain a valid IBM Food Trust Authentication token](How-To-Get-an-Authentication-Token-for-System-Users) prior to submitting JSON to the XML Generator API.

**Authorization Header**

The Authorization Header for any XML Generator API call must contain a valid **Bearer token**:

| Header | Value |
| --- | --- |
| Authorization | Bearer &lt;token&gt; |

**Strict Mode**

All XML Generator API endpoints (with the exception of XML Scenario) accept an **X-Strict-Mode** header, which defaults to **true**. When **true**, the body (JSON) must contain all required fields, or an error will be returned. When **false**, any required field not submitted is returned with pre-populated XML data. 

**Strict Mode Header**

The following header and value are required for Strict Mode:

| Header | Value |
| --- | --- |
| X-Strict-Mode | Boolean (default = true) |

## API Responses
One of three responses is typically returned:

| Response | Meaning |
| --- | ---|
| 200 | Success|
| 400 | Error in Excel File |
| 401 | User Unauthorized |

### Error Messages
**401: User Unauthorized** - Indicates a problem with the caller's authorization token, such as a missing Authorization header, or an expired token (valid for three hours after assignment). This message can also result from specifying a token for the incorrect zone (integration or production).

**400: Bad Data** - Indicates a problem with the submitted data, with a detailed description.

For additional error messages, refer to [IBM Food Trust Error Messages](api-Error-Messages).
