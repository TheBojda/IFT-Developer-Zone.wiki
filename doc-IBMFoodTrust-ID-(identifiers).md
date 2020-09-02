# IBM Food Trust Identifiers

In some instances, you may need to use identifiers that are not registered with GS1. For these cases, IBM Food Trust provides the following identifiers:
- **IBM Food Trust Organization Prefixes**
- **IBM Food Trust Product Identifiers** (supports a lot or serial number)
- **IBM Food Trust Location Identifiers** (supports a sub-location extension)
- **IBM Food Trust Logistic Unit Identifiers**

If you have a GS1 Registered Company Prefix, use it as your IBM Food Trust Organization Prefix. Otherwise, a new IBM Food Trust Organization Prefix can be provided for you. For transactions and events submitted to IBM Food Trust, IBM Food Trust identifiers can be used in place of their GS1/EPC counterparts, for products, locations, and logistic units.  All IBM Food Trust identifiers are fully-qualified URNs that follow <a href="https://www.ietf.org/rfc/rfc2141.txt" target="_blank">RFC 2141</a> (similar to GS1 URNs). For each instance of an IBM Food Trust identifier in your submitted data, the fully-qualified URN must be specified.

## IBM Food Trust Organization Prefixes
IBM Food Trust Organization Prefixes are 13 or more numeric digits. Each prefix is a unique identifier (UUID) and assigned to a single organization.

Example of an IBM Food Trust Organization Prefix: `1234567890123`

## Format for IBM Food Trust Identifier Fields
With the exception of IBM Food Trust Organization Prefixes, the IBM Food Trust identifier fields referenced in this document are strings that follow the <a href="https://www.ietf.org/rfc/rfc2141.txt" target="_blank">RFC 2141</a> URN syntax specification (similar to GS1 URNs), with one restriction. IBM Food Trust identifier fields cannot contain a colon character `:` or a period character `.`, which are reserved for use as delimiters in IBM Food Trust URNs.

The following IBM Food Trust identifier fields must conform to the IBM Food Trust identifier field format:
- `<Item Reference>`
- `<Lot Number>`
- `<Serial Number>`
- `<Location Reference>`
- `<Extension>`
- `<Serial Reference>`

## IBM Food Trust Identifiers - Types and Formats
Table 1 displays the IBM Food Trust identifier types and URN formats:  

**Table 1. IBM Food Trust Identifiers**

|  Element  | Syntax and Example |
| --- | --- |
| Product | urn:ibm:ift:product:class:`<Company Prefix>.<Item Reference>` <br> urn:ibm:ift:product:class:1234567890123.product_123 |
| Product with Lot # | urn:ibm:ift:product:lot:class:`<Company Prefix>.<Item Reference>.<Lot Number>` <br> urn:ibm:ift:product:lot:class:1234567890123.product_123.lot4 |
| Product with Serial # | urn:ibm:ift:product:serial:obj:`<Company Prefix>.<Item Reference>.<Serial Number>` <br> urn:ibm:ift:product:serial:obj:1234567890123.product_123.serialnumber_4567 |
| Location | urn:ibm:ift:location:loc:`<Company Prefix>.<Location Reference>` <br> urn:ibm:ift:location:loc:1234567890123.store_123 |
| Location with Extension | urn:ibm:ift:location:extension:loc:`<Company Prefix>.<Location Reference>.<Extension>` <br> urn:ibm:ift:location:extension:loc:1234567890123.store_123.producedepartment  |
| Public Location Type* | urn:ibm:ift:location:`<TYPE>`:loc:`<ID>` <br> urn:ibm:ift:location:unlocode:loc:usnyc |
| Public Location Type with Extension* | urn:ibm:ift:location:`<TYPE>`:ext:loc:`<ID>`.`<EXT>` <br> urn:ibm:ift:location:unlocode:ext:loc:usnyc.import |
| Logistic Unit | urn:ibm:ift:lpn:obj:`<Company Prefix>.<Serial Reference>` <br> urn:ibm:ift:lpn:obj:1234567890123.pallet_12345678 |
| Business Transaction Identifier | urn:ibm:ift:bt:`<Company Prefix>.<Location Reference>.<Transaction Id>` <br>  urn:ibm:ift:bt:1234567890123.store_123.1234 |  
| FTPI |urn:ibm:ift:product:class:1234567890123.product-123 <br> urn:ibm:ift:product:class:`<Company Prefix>.<Item Reference>` |
| LFTPI | urn:ibm:ift:product:lot:class:1234567890123.product-123.lot4 <br> urn:ibm:ift:product:lot:class:`<Company Prefix>.<Item Reference>.<Lot Number>` |
| SFTPI | urn:ibm:ift:product:serial:obj:1234567890123.product-123.serial-number-4567 <br> urn:ibm:ift:product:serial:obj:`<Company Prefix>.<Item Reference>.<Serial Number>` |
| FTLI | urn:ibm:ift:location:loc:1234567890123.store-123 <br> urn:ibm:ift:location:loc:`<Company Prefix>.<Location Reference>` |
| SFTLI | urn:ibm:ift:location:extension:loc:1234567890123.store-123.toy-department <br> urn:ibm:ift:location:extension:loc:`<Company Prefix>.<Location Reference>.<Extension>` |
| FTLPN | urn:ibm:ift:lpn:obj:1234567890123.pallet-12345678 <br> urn:ibm:ift:lpn:obj:`<Company Prefix>.<Serial Reference>` |
| SSCC_LA | urn:ibm:provenance:ids:supplychain:aggregation:lpn:5012345.xyz123 <br> urn:ibm:provenance:ids:supplychain:`<Document Type>`:lpn:`<Company Prefix>`.* |
| IFT_ENTITY | urn:ibm:ift:bt:1234567890123.store-123.1234 <br> urn:ibm:ift:bt:`<Company Prefix>.<Location Reference>.<Transaction Id>` |
| IFT_DISPOSITION | urn:ibm:ift:bv:disp:destroyed <br> urn:ibm:ift:bv:disp:`<Disposition>` <br> Valid Dispositions = active, container_closed, damaged, destroyed, dispensed, disposed, encoded, expired, in_progress, in_transit, inactive, no_pedigree_match, non_sellable_other, partially_dispensed, recalled, reserved, retail_sold, returned, sellable_accessible, sellable_not_accessible, stolen, unknown |
<!-- GRAI pending GA 
| IFT_GRAI | urn:ibm:ift:returnable:obj:0614141.10734.101 <br> urn:ibm:ift:returnable:obj:`<Company Prefix>.<Asset Type>.<Serial Reference>` | 
-->

&#42;Table 2 describes the **Public Location Type** identifier formats for publicly-owned ports, farms, and growing regions:

**Table 2. IBM Food Trust Public Location Type Identifiers**

|  Element  | Syntax and Example |
| --- | --- |
| Public Location Type | urn:ibm:ift:location:`<TYPE>`:loc:`<ID>` <br> urn:ibm:ift:location:unlocode:loc:usnyc |
| Public Location Type with Extension | urn:ibm:ift:location:`<TYPE>`:ext:loc:`<ID>`.`<EXT>` <br> urn:ibm:ift:location:unlocode:ext:loc:usnyc.import |

&#42;Table 3 describes the **Public Location Type** variables and supported values:

**Table 3. Public Location Type Variables and Values**  

|  Variable | Value |
| --- | --- |
| `<TYPE>` | For ports - **unlocode** |
| `<TYPE>` | For growing regions and farms - **pma**. |  
| `<ID>` | For **unlocode** - Any **lowercase five-character (country + location)** <a href="https://www.unece.org/cefact/locode/service/location.html" target="_blank">UNECE identifier</a>  |  
| `<ID>` | For **pma** - Any **lowercase two-character U.S. state abbreviation EXCEPT for ca and az** &#124; **yuma &#124; phoenix &#124; south_az &#124; north_ca &#124; salinas &#124; santa_maria &#124; south_ca &#124; imperial_vly &#124; coachella &#124; central_vly &#124; north_mx &#124; central_mx &#124; south_mx**  |  
| `<EXT>` | For **unlocode** only - **import** &#124; **export** |  

