# IBM Food Trust&trade; Basic Spreadsheet Converter

**Contents:**
1. [Overview](#overview)
1. [Sample Files](#sample-files)
1. [Empty Template Files](#empty-template-files)
1. [Entitlement Mode](#entitlement-mode)
1. [Usage](#usage)
1. [Swagger API](#swagger)
1. [API Responses](#api-responses)
1. [Next Steps](#next-steps)

## Overview

> There are two APIs available for converting Microsoft Excel spreadsheet files (.xlsx) for uploading data to IBM Food Trust -- a basic converter and a full converter. Their main difference is the basic version requires completing only a minimum number of fields to generate data **in JSON**, while the full version requires all fields to be defined for conversion **directly to XML**. The Basic version requires the additional step of converting JSON to XML, using the XML Generator tool, before uploading the data.
> <br/><br/> *_Why are there two?_* <br/>The partial API was developed first as a tool to help users become familiar with the IBM Food Trust Messages. Over time the need arose to provide a capability for users to submit bulk data via Excel spreadsheets. This necessitated providing every XML field in the Excel Templates.

> *This page is dedicated to the Basic Spreadsheet File Converter which has very limited capability.*   For new users or if you need to convert every XML field, please see the [Spreadsheet Converter API](tool-Spreadsheet-Converter).

IBM Food Trust&trade; **Spreadsheet File Converter** converts Microsoft&reg; Excel&reg; files into JSON format for submission to [IBM Food Trust XML Generator](tool-XML-Generator). Used together, the tools enable you to easily generate valid IBM Food Trust messages from Excel files. Two endpoints are provided&mdash;one for generating single messages, and one for generating a logical sequence of supply chain messages (scenario).

To start, download a sample Excel spreadsheet (see below) and review the worksheets and the layout required by Excel File Converter. For either a single message or a scenario, your input file will contain two worksheets&mdash;one for locations and one for products. Together, these two worksheets consist of your **Master Data**, and provide a single source of attributes and values for easy reuse. The worksheets contain drop-down lists to easily select values that Excel File Converter requires. 

## Sample Files

Click on a link to view a completed spreadsheet example: 

[Products](files/basic_excel_converter/samples/BobsFarmHouseSampleProducts.xlsx)  
[Facilities](files/basic_excel_converter/samples/BobsFarmHouseSampleFacilities.xlsx)  
[Purchase Order](files/basic_excel_converter/samples/BobsFarmHouseSamplePO.xlsx)  
[Despatch Advice](files/basic_excel_converter/samples/BobsFarmHouseSampleDA.xlsx)  
[Receive Advice](files/basic_excel_converter/samples/BobsFarmHouseSampleRA.xlsx)  
[EPCIS Events](files/basic_excel_converter/samples/BobsFarmHouseSampleEvents.xlsx)  

## Blank Template Files

Click on a blank template and **save the file as `Excel Workbook (.xslx)`** as the extension:

[Products](files/basic_excel_converter/templates/basic_Products_Template.xltx)  
[Facilities](files/basic_excel_converter/templates/basic_Facilities_Template.xltx)  
[Purchase Order](files/basic_excel_converter/templates/basic_PurchaseOrder_Template.xltx)  
[Despatch Advice](files/basic_excel_converter/templates/basic_DespatchAdvice_Template.xltx)  
[Receive Advice](files/basic_excel_converter/templates/basic_ReceiveAdvice_Template.xltx)  
[EPCIS Events](files/basic_excel_converter/templates/basic_Events_Template.xltx)  

## Entitlement Mode

All spreadsheets have an Entitlement Mode dropdown which lets you change the default data access control level.  

To change the default entitlement mode select a new value from the dropdown.  This entitlement mode applies to the entire XML that is generated from a spreadsheet.  

Please see [data entitlement and access control](Data-Entitlement-and-Access-Control) to learn about Data Entitlement and default access control levels please visit our Documentation section.

Note:  The Data Entitlement documentation discusses setting the entitlement mode via an IFT-Entitlement-Mode header when submitting the XML to the IBM Food Trust API.  This takes precedence over setting the entitlement mode in the spreadsheet. 

## Usage

> Please check out our How-To section for a walkthrough of [how to populate the Excel files](how-to-use-excel-templates) with data.

Once you become comfortable with the input file format, you can either modify your downloaded sample (or create it programmatically) and submit it to the Spreadsheet File Converter. If you have multiple single events to convert to JSON, simply enter the additional events on their corresponding worksheets and submit them to the tool:

For details on uploading data to IBM Food Trust (integration environment), refer to [submitting a message to IBM Food Trust](how-to-upload-data-to-IBMFoodTrust).

**Attention**: To comply with data privacy laws, **NO** data that personally identifies an individual can be submitted to IBM Food Trust.

**NOTE**: To submit JSON produced by the Spreadsheet File Converter to XML Generator, you must set the strict mode header (X-Strict-Mode) to `false`, as described in the [XML Generator Usage](tool-XML-Generator#usage) documentation.

## Swagger
The [Spreadsheet File Converter API](https://ift-converter.mybluemix.net/swagger-ui.html#!/Convert/convertFileUsingPOST) is available on Swagger.

### Endpoint Prerequisite
To submit data to an [Spreadsheet File Converter](https://ift-converter.mybluemix.net/swagger-ui.html#!/Convert/convertFileUsingPOST) endpoint, you must include the following Authorization Header:

| Header | Value |
| --- | --- |
| Authorization | Bearer &lt;token&gt; |

**Note**: If necessary, refer to the details on [obtaining a valid authentication token](How-To-Get-an-Authentication-Token-for-System-Users).

## Single Event Endpoint

To convert one or more single messages to JSON, call the following endpoint:

| HTTP Method| Endpoint | Purpose |
| --- | --- | --- |
| POST | /fs/scenario/converter/v1/excelSingles | Accepts one or more Excel file representations of single events, and returns JSON for XML Generator|

## API Responses
One of three responses is typically returned by calling an **Spreadsheet File Converter API** endpoint:

| Response | Meaning |
| --- | ---|
| 200 | Success|
| 400 | Error in Spreadsheet File |
| 401 | User Unauthorized |

### Error Messages
**401: User Unauthorized** - Indicates a problem with the caller's authorization token, such as a missing Authorization Header, or an expired token (valid for three hours after assignment). This message can also result from specifying a token for the incorrect zone (integration or production).

**400: Bad Data** - Indicates a problem with the submitted data, with a detailed description.

Any warnings and/or errors are returned in the response body as an array of messages. Here is an example:
```
{
  "message": "Conversion Error: Violations to format found.",
  "errors": [
    "Sheet<Products> has invalid Company Prefix and GTIN pairs (Indicator.CompanyPrefix.ItemRef): [[ABC, product-123]]."
  ]
}
```

| Warnings (non-fatal) | Description | Message Format |
| --- | --- | --- |
| duplicate header | A worksheet contains multiple copies of header entries (columns) | `Sheet <sheet_name> contains duplicate header(s) <header_names>. Only the last field will be used.` |


| Errors (fatal) | Description | Message Format |
| --- | --- | --- |
| Excess Sheets | The workbook contains too many sheets | `Generation of type <message_type> only expects sheets <sheet_names>, but found excess sheets <sheet_names>.` |
| Missing Sheet | The workbook is missing a required worksheet | `Missing Sheet <sheet_name>` |
| Missing Header | A worksheet is missing a header entry (column) | `Sheet <sheet_name> missing header(s) <header_names>` |
| Duplicate Required Header | A worksheet contains multiple copies of required header entries (columns) | `Sheet <sheet_name> contains duplicate required header(s) <header_names>` |
| Invalid Company Prefix | Error with either the company prefix and/or the GTIN (see [IBM Food Trust Solution Errors](api-Error-Messages) for formatting guidelines) | `Sheet<sheet_names> has invalid Company Prefix and GTIN pairs (Indicator.CompanyPrefix.ItemRef): [<company_prefix>,<GTIN>].` |
| Duplicate Event Ids | Duplicate event identifiers were found | `Sheet <sheet_name> contains duplicate event ids <id_list>` |
| Missing Field | The row specified is missing a value | `Sheet<sheet_name> row<row_name> missing values <values>` |

***

## Next Steps

Once you have successfully converted your Spreadsheet data to JSON, you will submit the returned JSON files to [XML Generator](tool-XML-Generator) for conversion to XML.