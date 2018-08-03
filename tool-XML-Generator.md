# IBM Food Trust&trade; XML Generator

**Contents:**
1. [Overview](#overview)
1. [Usage](#usage)
1. [Swagger API](#swagger-api)
1. [API Responses](#api-responses)

## Overview
IBM Food Trust XML Generator converts JSON objects into valid XML files for uploading to IBM Food Trust object storage. XML Generator can create single event XML files, and XML scenarios, which are groups of messages that represent logical supply chain processes. 

Microsoft&reg; Excel files can be submitted to the [Basic Excel Converter API](tool-Basic-Spreadsheet-Converter), which returns them as  JSON Objects for conversion to XML. For details on uploading data to IBM Food Trust (integration environment), refer to [submitting a message to IBM Food Trust](how-to-upload-data-to-IBMFoodTrust).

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
To submit JSON to the [**XML Generator API**](https://fs-xml-generator.mybluemix.net/swagger-ui.html), the user must be registered and authenticated to the IBM Food Trust solution. The user must also [obtain a valid IBM Food Trust Authentication token](How-To-Get-an-Authentication-Token-for-System-Users) prior to submitting JSON to the XML Generator API.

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


## Swagger API
The [IBM Food Trust XML Generator API](https://fs-xml-generator.mybluemix.net/swagger-ui.html) provides the following endpoints for generating XML:

| HTTP Method| Endpoint | Purpose | Sample |
| --- | --- | ---| --- |
| POST | /do/xml-gen/v1/xml/aggregation | Create Aggregation XML | [here](files/xml_generator/defaults/Aggregation.json) |
| POST | /do/xml-gen/v1/xml/basicPartyRegistration | Create Master Facility XML | [here](files/xml_generator/defaults/BasicPartyRegistration.json) |
| POST | /do/xml-gen/v1/xml/despatchAdvice | Create Despatch Advice XML | [here](files/xml_generator/defaults/DespatchAdvice.json) |
| POST | /do/xml-gen/v1/xml/disaggregation | Create Disaggregation XML | [here](files/xml_generator/defaults/Disaggregation.json) |
| POST | /do/xml-gen/v1/xml/epcis | Create XML for multiple EPCIS events |  [here](files/xml_generator/defaults/LargeEpcisPartial.json) |
| POST | /do/xml-gen/v1/xml/itemDataNotification | Create Master Data Item XML | [here](files/xml_generator/defaults/ItemDataNotification.json)|
| POST | /do/xml-gen/v1/xml/objectAdd | Create EPCIS Object Add XML | [here](files/xml_generator/defaults/ObjectAdd.json) |
| POST | /do/xml-gen/v1/xml/objectDelete | Create EPCIS Object Delete XML | [here](files/xml_generator/defaults/ObjectDelete.json) |
| POST | /do/xml-gen/v1/xml/objectObserve | Create EPCIS Object Observe XML | [here](files/xml_generator/defaults/ObjectObserve.json) |
| POST | /do/xml-gen/v1/xml/purchaseOrder | Create Purchase Order XML | [here](files/xml_generator/defaults/PurchaseOrder.json) |
| POST | /do/xml-gen/v1/xml/receivingAdvice | Create Receiving Advice XML | [here](files/xml_generator/defaults/ReceivingAdvice.json) |
| POST | /do/xml-gen/v1/xml/transformation | Create Transformation XML| [here](files/xml_generator/defaults/Transformation.json) |
| POST | /do/xml-gen/v1/xml/scenario | Create a group of XML messages for a scenario | [here](files/xml_generator/scenario.json) |


## API Responses
One of three responses is typically returned by calling an **[XML Generator API](#swagger-api)** endpoint:

| Response | Meaning |
| --- | ---|
| 200 | Success|
| 400 | Error in Excel File |
| 401 | User Unauthorized |

### Error Messages
**401: User Unauthorized** - Indicates a problem with the caller's authorization token, such as a missing Authorization header, or an expired token (valid for three hours after assignment). This message can also result from specifying a token for the incorrect zone (integration or production).

**400: Bad Data** - Indicates a problem with the submitted data, with a detailed description.

For additional error messages, refer to [IBM Food Trust Error Messages](api-Error-Messages).
