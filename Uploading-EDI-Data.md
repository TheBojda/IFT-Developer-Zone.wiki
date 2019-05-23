# Uploading EDI Data

The **EDI Data Upload API** is provided for food product suppliers to upload **Advanced Shipping Notice (ASN)** (aka Despatch Advice) EDI data to IBM Food Trust. 

After meeting the prerequisites below, you can upload one or more ASN documents, which are automatically converted to their respective event types. You can then share the event data with the appropriate supply chain partners, as dictated by your organization's Data Access Control Policy.

## Prerequisites

To upload ASN EDI Data to IBM Food Trust, your **Organization** must meet the following prerequisites. You can register your products and facilities using the [IBM Food Trust UI](https://food.ibm.com).

1. **Register Facilities** - You must register an IBM Food Trust **Facility** for each of your locations (addresses) referenced as a **Ship From** location in an N1 segment with Entity Identifier Code `SF`. For locations that are **NOT specified** in the EDI 856 using a GLN (i.e. there is no Identification Code (N104) with corresponding Identification Code Qualifier (N103) = `UL`), the registered location must include the Street Address, City, State and Zip Code that match the information supplied in the N3 and N4 segments that reference the location.

2. **Register Products** - You must register an IBM Food Trust **Product** for each of your GTIN-14 items. 

## Technical Details 

IBM Food Trust provides a REST service that accepts an EDI 856 message formatted according to the retailer specification: 

1. REST service endpoint: `POST https://food.ibm.com/ift/api/edi`
2. REST Service parameters:
 - IFT Service token as Bearer token in the Authorization header: [How To Get an Authentication Token for System Users](https://github.com/IBM/IFT-Developer-Zone/wiki/How-To-Get-an-Authentication-Token-for-System-Users)
 - EDI message as body of the POST request
3. Example curl command: `curl -i -X POST -H "Authorization: Bearer<ift-service-token>" https://food.ibm.com/ift/api/edi -d '<sample-edi-data>' `

The REST service translates an EDI 856 ASN message into a set of Despatch Advice messages (Observation and Aggregation events are created automatically, as needed), which are then submitted through the IBM Food Trust Connector:  
- Each Tare-Level HL Loop generates an Aggregation (shipping) event with the parent pallet (SSCC) coming from the MAN segment of the loop.
- Child Quantity List elements are generated for each Pack-level HL Loop with EPC constructed from the GTIN-14 of the Pack-Level LIN segment and the Lot Identifier from the LIN segment of any nested Lot-level HL Loops; quantity and unit of measure are obtained from the Lot-level SN segment.
- If the EDI 856 does not contain Tare-Level HL Loops, a single Observation (shipping) event is generated with Quantity List elements derived from each Pack-Level HL Loop (and its nested Lot-Level HL Loops), as described above. 

**Notes:**
<pre> 
    HL03_xxx = “P”
        - LIN segments must contain a “UK” Product Service Qualifier
    HL03_xxx = “ZZ”
        - LIN segments contain a “LT” Product Service Qualifier and Service ID contains Lot # 
        - SN segments contain ”Quantity” and “Unit of Measure”
</pre>

## Status Codes

    202 Accepted - the EDI message was successfully accepted
    401 Unauthorized - the Authorization header was missing or contained an invalid token
    500 Internal Error - an error occurred processing the EDI message, please contact support