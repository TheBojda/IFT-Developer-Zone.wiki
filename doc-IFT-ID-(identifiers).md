# IBM Food Trust&trade; (IFT) Identifiers

In some instances, you may need to use identifiers that are not registered with GS1. For these cases, IBM Food Trust (IFT) provides the following identifiers:
- **IFT Company Prefixes**
- **IFT Product Identifiers** (supports a lot or serial number)
- **IFT Location Identifiers** (supports a sub-location extension)
- **IFT Logistic Unit Identifiers**

If you do not have a GS1 registered Company Prefix, an IFT Company Prefix can be provided and used. For transactions and events submitted to IFT, IFT identifiers can be used in place of their GS1/EPC counterparts, for products, locations, and logistic units.  All IFT identifiers are fully-qualified URNs that follow [RFC 2141](https://www.ietf.org/rfc/rfc2141.txt) (similar to GS1 URNs). For each instance of an IFT identifier in your submitted data, the fully-qualified URN must be specified.

## IFT Company Prefixes
IFT Company Prefixes (CPs) are 13 or more numeric digits. Each IFT Company Prefix is a unique identifier (UUID) and assigned to a single company.

Example of an IFT CP: `1234567890123`

## Format for IFT Identifier Fields
With the exception of IFT Company Prefixes, the IFT identifier fields referenced in this document are strings that follow the [RFC 2141](https://www.ietf.org/rfc/rfc2141.txt) URN syntax specification (similar to GS1 URNs), with one restriction. IFT identifier fields cannot contain a colon character `:` or a period character `.`, which are reserved for use as delimiters in IFT URNs.

The following IFT identifier fields must conform to the IFT identifier field format:
- `<Item Reference>`
- `<Lot Number>`
- `<Serial Number>`
- `<Location Reference>`
- `<Extension>`
- `<Serial Reference>`

## IFT Identifiers - Types and Formats
Table 1 displays the IFT identifier types and URN formats:  
 
    Table 1. IFT Identifiers Summary Table
|  Element  | Example and Syntax |
| --- | --- |
| Product |urn:ibm:ift:product:class:1234567890123.product-123 <br> urn:ibm:ift:product:class:`<Company Prefix>.<Item Reference>` |
| Product with Lot # | urn:ibm:ift:product:lot:class:1234567890123.product-123.lot4 <br> urn:ibm:ift:product:lot:class:`<Company Prefix>.<Item Reference>.<Lot Number>` |
| Product with Serial # | urn:ibm:ift:product:serial:obj:1234567890123.product-123.serial-number-4567 <br> urn:ibm:ift:product:serial:obj:`<Company Prefix>.<Item Reference>.<Serial Number>` |
| Location | urn:ibm:ift:location:loc:1234567890123.store-123 <br> urn:ibm:ift:location:loc:`<Company Prefix>.<Location Reference>` |
| Location with Extension | urn:ibm:ift:location:extension:loc:1234567890123.store-123.toy-department <br> urn:ibm:ift:location:extension:loc:`<Company Prefix>.<Location Reference>.<Extension>` |
| Logistic Unit | urn:ibm:ift:lpn:obj:1234567890123.pallet-12345678 <br> urn:ibm:ift:lpn:obj:`<Company Prefix>.<Serial Reference>` |

## IFT Location Identifiers in GLN-based Business Transaction Identifiers
GLN-based business transaction identifiers have the format `urn:epcglobal:cbv:bt:<GLN>:<Transaction ID>`
When using IFT Location IDs, the `<Company Prefix>.<Location Reference>` portion of the IFT Location ID can be used in place of `<GLN>` in a GLN-based business transaction identifier.

## APIs for Generating IFT Identifiers
IFT provides the following APIs for generating fully-qualified IFT identifier URNs:

[IFT Product ID URN Generation API](https://fs-360-dev.mybluemix.net/swagger/#/default/get_api_v0_ibm_ift_id_product__companyPrefix___itemReference_)

[IFT Location ID URN Generation API](https://fs-360-dev.mybluemix.net/swagger/#/default/get_api_v0_ibm_ift_id_location__companyPrefix___locationReference_)
