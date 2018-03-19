# IBM Food Trust&trade; Message Data Types

To enable supply chain tracking and tracing, the IBM Food Trust (IFT) solution leverages several types of messages (data types). These are XML messages, each in a unique format, based on or derived from GS1 standards.

With the exception of Facility Certificates, each message uploaded to IFT must be in the supported XML format for its data type. We have provided tools for you to learn about message formats, and to test linking your supply chain messages in a meaningful way, at https://fs-onboarding-ui-dev.mybluemix.net.

The following four data types are implemented by the IFT solution:

1. [Master Data](#master-data)
1. [Business Transactions](#business-transactions)
1. [EPCIS Events](#epcis-events)
1. [Certificate Data](#certificate-data)

We explain these data types, and their associated message types, in the following sections.

---

## Master Data 

**Master Data** describes facility locations and trade items, and are expected
to be largely static. **Three types of Master Data** are supported by IFT (Figure 1): 

    Figure 1. Master Data Types  
  
![masterdata.png](images/masterdata.png)  
  

Master Data Types, their corresponding Message Types, and Samples are shown in Table 1: 

    Table 1. Master Data Message Types  

Master Data Type | Message Type | Sample XML Message
-- | -- | --
[Master Facility Data](#master-facility-data) | Basic Facility Registration | [MasterData_Facility_Annotated](xml_MasterData_Facility_Annotated)
[Master Item Data](#master-item-data) | Item Data Notification | [MasterData_Item_Annotated](xml_MasterData_Item_Annotated)
[Instance/Lot Master Data (ILMD)](#instancelot-master-data-ilmd) | Object Add or Transformation | [EPCIS_Commission](xml_EPCIS_Commission) / [EPCIS_Transformation](xml_EPCIS_Transformation)

### Master Facility Data

The **Master Facility Data** XML message type is derived from the GS1 Basic Party Registration XML message type, and describes facility information in IFT. 

Master Facility Data is generally uploaded by a facility representative, and consists of the following data points:  

- Facility GLN (Global Location Number)
- Facility Address (physical)
- Facility Type (e.g. farm, warehouse) 

### Master Item Data

The **Master Item Data** XML message type is derived from the GS1 Item Data Notification XML message type, and is used for registering trade items (products) in IFT.

Master Item Data is class-level master data corresponding to a GTIN (Global Trade Item Number), is generally uploaded by the creator of the GTIN in IFT, and consists of the following data points:

- Text description
- GTIN
- SKU (Stock Keeping Unit)


### Instance/Lot Master Data (ILMD)

**Instance/Lot Master Data (ILMD)** has no message type specific to IFT, unlike Master Facility Data and Master Item Data. For ILMD, IFT uses **[EPCIS Commission](#commission)** and **[EPCIS Transformation](#transformation)** events (i.e. events that lead to the creation of an object), with optional ILMD fields.

Instance/Lot Master Data (ILMD) is Master Data corresponding to a specific item lot or item instance, and includes the following data: 

- Item expiration (best by) date
- Item weight
- Item harvest date

When a specific item lot is defined on the network, an LGTIN (GTIN with a preceding Lot/Batch number) is used in ILMD; when a specific item instance is defined, an SGTIN (Serialized GTIN) is used.

---

## Business Transactions

Three types of business transactions are recognized by IFT (Figure 2):

    Figure 2. Business Transaction Types

![businesstransactions.png](images/businesstransactions.png)

Business Transaction Data Types, their corresponding Message Types, and Samples are shown in Table 2:

    Table 2. Business Transaction Message Types

Business Transaction Data Type | Message Type | Sample XML Message
-- | -- | --
[Purchase Order](#purchase-order) | Order | [PurchaseOrder_Annotated](xml_PurchaseOrder_Annotated)
[Despatch Advice](#despatch-advice) (Advanced Shipping Notice; ASN) | Despatch Advice | [DespatchAdvice_Annotated](xml_DespatchAdvice_Annotated)
[Receiving Advice](#receiving-advice) | Receiving Advice | [ReceiveAdvice_Annotated](xml_ReceiveAdvice_Annotated)

### Purchase Order (PO)

The **Purchase Order (PO)** XML message type corresponds to the GS1 Order XML message type, and describes a specific trade item transaction in IFT. 

Purchase Order Data is generally uploaded by the seller, and includes the following data points:  

- Buyer GLN
- Receiving Facility GLN
- Trade Item GTINs and Quantities

### Despatch Advice (DA)

The **Despatch Advice (DA)** XML message type corresponds to the GS1 Despatch Advice XML message type (aka Advance Shipping Notice or ASN), and describes the trade items being sent (one Purchase Order per line).

Despatch Advice Data is generally uploaded by the shipper, and includes the following data points:  

- Shipper GLN
- Receiver GLN
- Shipping Facility GLN
- Receiving Facility GLN
- Trade Item GTINs and Quantities
- Purchase Order Identifiers

### Receiving Advice (RA)

The **Receiving Advice (RA)** XML message type corresponds to the GS1 Receiving Advice XML message type, and describes the trade items received and their condition. 

Receiving Advice Data is generally uploaded by the receiver, and includes the following data points:  

- Shipper GLN
- Receiver GLN
- Shipping Facility GLN
- Receiving Facility GLN
- Trade Item GTINs and Quantities
- Condition of Received Trade Items
- Purchase Order Identifiers
- Despatch Advice Identifiers

---

### EPCIS Events

EPCIS (Electronic Product Code Information Service) Events correspond to the GS1 EPCIS XML message type, and 
describe trade item observations, transformations, and creation and removal, for both individual and aggregated objects. 

The GS1 EPCIS standard is used to codify the event data that members upload to the network. An EPCIS event specifies the What, Where, When and Why of an event, for one or more trade items.

Six EPCIS event types are recognized by IFT (Figure 3):

    Figure 3. EPCIS Event Types

![epcisevents.png](images/epcisevents.png)

Event Data Names, their corresponding EPCIS Event Types, Event Actions, and Samples are shown in Table 3:

    Table 3. EPCIS Event Message Types

Event Data Name | EPCIS Event Type | Event Action | Sample XML Message
-- | -- | -- | --
[Commission](#commission) | Object | ADD | [EPCIS_Commission](xml_EPCIS_Commission)
[Decommission](#decommission) | Object | DELETE | [EPCIS_Decommission](xml_EPCIS_Decommission)
[Observation](#observation) | Object | OBSERVE | [EPCIS_Observation](xml_EPCIS_Observation)
[Transformation](#transformation) | Transformation | Transformation | [EPCIS_Transformation](xml_EPCIS_Transformation)
[Aggregation](#aggregation) | Aggregation | ADD | [EPCIS_Aggregation](xml_EPCIS_Aggregation)
[Disaggregation](#disaggregation) | Aggregation | DELETE | [EPCIS_Disaggregation](xml_EPCIS_Disaggregation)

### Commission

**Commission** Event Data describe the creation of objects (commissioning of a new object EPC), such as a new trade item lot from a harvest event, or a new pallet SSCC (Serial Shipping Container Code). 

Each commission event involves one of the following data points:
* SSCC  [(Serial Shipping Container Code)](GS1-URN-Syntax)
* List of class-level trade items [(LGTINs)](GS1-URN-Syntax) or instance-level trade items [(SGTINs)](GS1-URN-Syntax) (or both).

Commission events can also contain [Instance/Lot Master Data (ILMD)](#instancelot-master-data-ilmd).

### Decommission

**Decommission** Event Data describe the deletion of trade items (removal of an object EPC). 

Each decommission event involves one of the following data points:
* SSCC 
* List of class-level trade items (LGTINs) or instance-level trade items (SGTINs) (or both).

### Observation

**Observation** Event Data describe trade item observations, such as a product scan at a retailer.

In general, observation events involve one of the following data points, observed at a specific location at a specific time in the course of a business process: 
* SSCC 
* List of class-level trade items (LGTINs) or instance-level trade items (SGTINs) (or both).


### Transformation

**Transformation** Event Data describe an irreversible combination of input objects into output objects, such as 
the creation of chicken breasts from live chicken. 
 
Each transformation event involves both of the following data points:
* List of class-level input items (LGTINs) or instance-level input items (SGTINs) (or both)
* List of class-level output items (LGTINs) or instance-level output items (SGTINs) (or both).

Transformation events can also contain [Instance/Lot Master Data (ILMD)](#instancelot-master-data-ilmd).

### Aggregation (Agg)

**Aggregation** Event Data describe a reversible aggregation of input objects into output objects, such as 
boxes of produce into pallets of produce. Outbound shipping from a supplier to a retailer distribution center is mandated to be an aggregation event. 
 
Each aggregation event involves both of the following data points:
* Single parent item (represented, for example, by an SSCC)
* List of class-level child items (LGTINs) or instance-level child items (SGTINs) (or both).

### Disaggregation (DisAgg)

**Disaggregation** Event Data describe a disaggregation of objects from a reversible aggregation, such as pallets of produce into boxes of produce. 

Each disaggregation event involves both of the following data points:
* Single parent item (represented by an SSCC, e.g.)
* List of class-level child items (LGTINs) or instance-level child items (SGTINs) (or both).

---

## Certificate Data

Certificate data describe facility certificates, such as certificate binaries with descriptive metadata for the auditing body, audit dates and scores, expiration dates and location GLNs, e.g.

The following example shows facility certificate metadata (JSON):

```
{
    "certificateID": "1234",
    "timestamp": "01-02-03T04:05:06.789Z",
    "expiryDate": "d",
    "issueDate": "f",
    "locationGLNList": [
        "1234567890123"
    ],
    "fileType": "pdf",
    "auditedBy": "auditor",
    "auditReferenceNumber": "1234",
    "auditStartDate": "01-02-3004",
    "certificationStatus": "valid",
    "scheme": "SQF",
    "schemeOwner": "GFSI",
    "scope": "Something"
}
```
