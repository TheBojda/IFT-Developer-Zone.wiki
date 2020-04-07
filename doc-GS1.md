# GS1

[Global Standards One (GS1)](https://www.gs1.org) is a not-for-profit global business organization that develops and maintains standards and services for supply chain participants. GS1 standards enable businesses that use divergent processes and procedures to interact and transact with clarity and efficiency. 

GS1 provides a method for registering identifiers for company prefixes, locations, and products. Each registered identifier is a unique ID (UUID) that can be used on any supply chain, worldwide. The following list of [GS1 Identifier Types](#gs1-identifier-types) are commonly used in IBM Food Trust&trade;. A complete list of [GS1 ID types](https://www.gs1.org/id-keys) is available on the GS1 site.

## GS1 Identifier Types

| Identifier | Description | Examples |
| --- | --- | --- |
| GTIN | Global Trade Item Number (products and services) | Milk, mangoes, tomatoes |
| GLN | Global Location Number (parties and locations) | Businesses, warehouses, retail stores |
| SSCC | Serial Shipping Container Code or Logistics units | Pallets, containers |

## GS1 URNs

As shown in Table 1, IBM Food Trust uses GS1 URNs, which follow the [GS1 Tag Data Standard](https://www.gs1.org/sites/default/files/docs/epc/TDS_1_9_Standard.pdf):
 
    Table 1. GS1 URNs

| Element | Example and Syntax |
| --- | --- | 
|EPC-SSCC | `urn:epc:id:sscc:5012345.0678901234` <br> `urn:epc:id:sscc:<CompanyPrefix>.<SerialRefAndExtension>`(17 Digits) |
| EPC-SGTIN | `urn:epc:id:sgtin:0614141.107346.2017` <br> `urn:epc:id:sgtin:<CompanyPrefix>.<IndicatorDigit><ItemRef>.<SerialNumber>`(13 Digits + Serial Number)|
| EPC-SGLN |  `urn:epc:id:sgln:0614141.00777.0` <br> `urn:epc:id:sgln:<CompanyPrefix>.<LocationReference>.<Extension>`(12 Digits + Extension)  |
| EPC-LGTIN | `urn:epc:class:lgtin:0614141.107346.101` <br> `urn:epc:class:lgtin:<CompanyPrefix>.<IndicatorDigit><ItemRef>.<Lot>`(13 digits + Lot)|
| EPC-GTIN |  `urn:epc:idpat:sgtin:0614141.107346.*` <br> `urn:epc:idpat:sgtin:<CompanyPrefix>.<IndicatorDigit><ItemRef>.*`(13 Digits + '*')|
| GS1-GTIN | `40987650000223` <br> `<Indicator><CompanyPrefix><ItemRef><CheckDigit>`(14 Digits) |
| GS1-SSCC | `409876506700001010` <br> `<Extension><CompanyPrefix><SerialReference><CheckDigit>`(18 Digits) |
| GS1-GLN* | `4098765000010` <br> `<CompanyPrefix><LocationReference><CheckDigit>`(13 Digits) |

&#42; For EPCIS Events without fixed master location data, such as an event on a vehicle or ship in transit, read point geo-coordinates are supported (&lt;readPoint&gt; tag in XML), using RFC5870 compliant geo-coordinate URNs. Valid geographic coordinates for the &lt;geo&gt; element are either a comma-separated pair of coordinates which represent latitude,longitude or a comma-separated list of three coordinates which represent latitude,longitude,altitude.

For example:  

`<readPoint> <geo>geo:13.4125,-103.8667</geo> </readPoint>` - (latitude,longitude)  
`<readPoint> <geo>geo:13.4125,103.8667,9.098</geo> </readPoint>` - (latitude,longitude,altitude)

**IBM Food Trust surfaces read point data to applications only, it is not available through the UI.**

For read point details, refer to section 7.3.4 of the [GS1 EPCIS Standard, at https://www.gs1.org/sites/default/files/docs/epc/EPCIS-Standard-1.2-r-2016-09-29.pdf](https://www.gs1.org/sites/default/files/docs/epc/EPCIS-Standard-1.2-r-2016-09-29.pdf).