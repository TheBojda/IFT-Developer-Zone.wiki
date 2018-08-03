# IBM Food Trust&trade; Identifiers

In some instances, you may need to use identifiers that are not registered with GS1. For these cases, IBM Food Trust provides the following identifiers:
- **IBM Food Trust Company Prefixes**
- **IBM Food Trust Product Identifiers** (supports a lot or serial number)
- **IBM Food Trust Location Identifiers** (supports a sub-location extension)
- **IBM Food Trust Logistic Unit Identifiers**

If you do not have a GS1 registered Company Prefix, an IBM Food Trust Company Prefix can be provided and used. For transactions and events submitted to IBM Food Trust, IBM Food Trust identifiers can be used in place of their GS1/EPC counterparts, for products, locations, and logistic units.  All IBM Food Trust identifiers are fully-qualified URNs that follow [RFC 2141](https://www.ietf.org/rfc/rfc2141.txt) (similar to GS1 URNs). For each instance of an IBM Food Trust identifier in your submitted data, the fully-qualified URN must be specified.

## IBM Food Trust Company Prefixes
IBM Food Trust Company Prefixes (CPs) are 13 or more numeric digits. Each IBM Food Trust Company Prefix is a unique identifier (UUID) and assigned to a single company.

Example of an IBM Food Trust CP: `1234567890123`

## Format for IBM Food Trust Identifier Fields
With the exception of IBM Food Trust Company Prefixes, the IBM Food Trust identifier fields referenced in this document are strings that follow the [RFC 2141](https://www.ietf.org/rfc/rfc2141.txt) URN syntax specification (similar to GS1 URNs), with one restriction. IBM Food Trust identifier fields cannot contain a colon character `:` or a period character `.`, which are reserved for use as delimiters in IBM Food Trust URNs.

The following IBM Food Trust identifier fields must conform to the IBM Food Trust identifier field format:
- `<Item Reference>`
- `<Lot Number>`
- `<Serial Number>`
- `<Location Reference>`
- `<Extension>`
- `<Serial Reference>`

## IBM Food Trust Identifiers - Types and Formats
Table 1 displays the IBM Food Trust identifier types and URN formats:  

    Table 1. IBM Food Trust Identifiers Summary Table
|  Element  | Example and Syntax |
| --- | --- |
| Product |urn:ibm:ift:product:class:1234567890123.product-123 <br> urn:ibm:ift:product:class:`<Company Prefix>.<Item Reference>` |
| Product with Lot # | urn:ibm:ift:product:lot:class:1234567890123.product-123.lot4 <br> urn:ibm:ift:product:lot:class:`<Company Prefix>.<Item Reference>.<Lot Number>` |
| Product with Serial # | urn:ibm:ift:product:serial:obj:1234567890123.product-123.serial-number-4567 <br> urn:ibm:ift:product:serial:obj:`<Company Prefix>.<Item Reference>.<Serial Number>` |
| Location | urn:ibm:ift:location:loc:1234567890123.store-123 <br> urn:ibm:ift:location:loc:`<Company Prefix>.<Location Reference>` |
| Location with Extension | urn:ibm:ift:location:extension:loc:1234567890123.store-123.toy-department <br> urn:ibm:ift:location:extension:loc:`<Company Prefix>.<Location Reference>.<Extension>` |
| Logistic Unit | urn:ibm:ift:lpn:obj:1234567890123.pallet-12345678 <br> urn:ibm:ift:lpn:obj:`<Company Prefix>.<Serial Reference>` |
| Business Transaction Identifier | urn:ibm:ift:bt:1234567890123.store-123.1234 <br> urn:ibm:ift:bt:`<Company Prefix>.<Location Reference>.<Transaction Id>` |

## APIs for Generating IBM Food Trust Identifiers
IBM Food Trust provides the following APIs for generating fully-qualified IBM Food Trust identifier URNs:

[IBM Food Trust Product ID URN Generation API](https://fs-360.mybluemix.net/swagger/#/default/get_api_v0_ibm_ift_id_product__companyPrefix___itemReference_)

[IBM Food Trust Location ID URN Generation API](https://fs-360.mybluemix.net/swagger/#/default/get_api_v0_ibm_ift_id_location__companyPrefix___locationReference_)
