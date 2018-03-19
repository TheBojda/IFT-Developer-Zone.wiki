# IBM Food Trust&trade; Message/Data Types

IBM Food Trust (IFT) leverages several types of messages to enable supply chain tracking.  Those messages are in XML formats based on or derived from GS1 standards.

Since IFT leverages this format, messages sent to the solution need to be in this XML format (with the exception of Certificates). If this sounds daunting, it isn't. We've even created some tools that you can use to learn more about each message format and test linking the messages together in a meaningful way for your supply-chain. 

Each message type is used to convey a different type of data and there are four broad data types that are used in IFT:

1. [Master Data](#master-data)
1. [Business Transactions](#business-transactions)
1. [EPCIS Events](#epcis-events)
1. [Certificate Data](#certificate-data)

We will explain these data types and associated message types in the following sections.

---

## Master Data 

Master data are data about business locations and items and they are expected
to be largely static. **Three types of master data** are recognized by IFT.

![masterdata.png](images/masterdata.png)

Master Data Type | Message Type | Sample XML Message
-- | -- | --
[Master Facility Data](#master-facility-data) | Basic Party Registration | [MasterData_Facility_Annotated](xml_MasterData_Facility_Annotated)
[Master Item Data](#master-item-data) | Item Data Notification | [MasterData_Item_Annotated](xml_MasterData_Item_Annotated)
[Instance/Lot Master Data (ILMD)](#instancelot-master-data-ilmd) | Object Add or Transformation | [EPCIS_Commission](xml_EPCIS_Commission) / [EPCIS_Transformation](xml_EPCIS_Transformation)

### Master Facility Data

Master Facility Data is generally provided by the owner of the business facility and includes 

- facility GLN (Global Location Number)
- facility address
- facility type (e.g. farm, warehouse, etc.) 

The **Master Facility Data** XML message type is derived from the GS1 Basic Party Registration XML message type and is used for registering facility information in IFT.

### Master Item Data

Master Item Data is class-level master data corresponding to a GTIN (Global Trade Item Number).  Generally provided by the creator of the GTIN. Item master data includes 

- a textual description of the object
- GTIN
- object SKU (Stock Keeping Unit)

The **Master Item Data** XML message type is derived from the GS1 XML Item Data Notification message and is used for registering products/items in IFT.

### Instance/Lot Master Data (ILMD)

Instance/Lot Master Data (ILMD) is master-data corresponding to a specific item lot or item instance. This includes data such as 

- item expiration/best-buy dates
- item weights
- harvest dates, etc.

When a specific item lot is stored, an LGTIN (GTIN with a Batch/Lot) is used in the ILMD.  When a specific item instance is stored, an SGTIN (Serialized GTIN) is used.

Unlike Master Facility Data or Master Item Data, there is no separate message type for ILMD. Instead **[ECPIS Comission](#commission)** and **[ECPIS Transformation](#transformation)** events (i.e. events that lead to the creation of an object) optionally include ILMD fields with the above types of data.

---

## Business Transactions

Three types of business transactions are recognized by IFT.

![businesstransactions.png](images/businesstransactions.png)

Business Transaction Data Type | Message Type | Sample XML Message
-- | -- | --
[Purchase Order](#purchase-order) | Order | [PurchaseOrder_Annotated](xml_PurchaseOrder_Annotated)
[Despatch Advice](#despatch-advice) (Advanced Shipping Notice; ASN) | Despatch Advice | [DespatchAdvice_Annotated](xml_DespatchAdvice_Annotated)
[Receiving Advice](#receiving-advice) | Receiving Advice | [ReceiveAdvice_Annotated](xml_ReceiveAdvice_Annotated)

### Purchase Order (PO)

Generally provided by the retailer. The PO includes information such as:

- buyer’s GLN
- the GLN of the location to be shipped to
- an itemized list of the quantity and GTIN of each of multiple requested items

The **PO** corresponds to the "Order" GS1 XML message.

### Despatch Advice (DA)

The DA is also called an Advanced Shipping Notice (ASN) and it is generally provided by the supplier/shipper. It provides information about a shipment to a receiver. One DA may correspond to multiple Purchase Orders (POs) (one per line item) and includes information such as:

- shipper's GLN
- receiver's GLN
- the GLN of the location to be shipped from
- the GLN of the location to be shipped to
- an itemized list of the quantity and GTIN of each of multiple requested items
- a PO identifier for each line item specified

**Despatch Advice** GS1 XML message is used for Despatch Advice (ASN).

### Receiving Advice (RA)

Generally provided by the retailer. The RA informs the shipper of the goods received and their condition. An RA may correspond to multiple Despatch Advices (DA) and Purchase Orders (PO). It includes information such as 

- shipper's GLN
- receiver's GLN 
- the GLN of the location to be shipped from
- the GLN of the location to be shipped to
- an itemized list of the quantity and GTIN of each of multiple requested items
- the condition of the received items
- a PO identifier for each line item
- a DA identifier for each line item

**Receiving Advice** GS1 XML message is used for RAs. 

---

## EPCIS Events

EPCIS (Electronic Product Code Information Service) Events provide information about trade item (network asset) observations, transformations, creation and removal, for both individual and aggregated objects. 

The GS1 EPCIS standard is used to codify the event data that members upload to the network. An EPCIS event specifies the What, Where, When and Why of an event, which will involve one or more trade items (network assets). 

Following six event types are recognized by IFT.  **GS1 EPCIS** XML message is used with different event types/actions.

![epcisevents.png](images/epcisevents.png)

Event Data Name | EPCIS Event Type | Event Action | Sample XML Message
-- | -- | -- | --
[Commission](#commission) | Object | ADD | [EPCIS_Commission](xml_EPCIS_Commission)
[Decommission](#decommission) | Object | DELETE | [EPCIS_Decommission](xml_EPCIS_Decommission)
[Observation](#observation) | Object | OBSERVE | [EPCIS_Observation](xml_EPCIS_Observation)
[Transformation](#transformation) | Transformation | | [EPCIS_Transformation](xml_EPCIS_Transformation)
[Aggregation](#aggregation) | Aggregation | ADD | [EPCIS_Aggregation](xml_EPCIS_Aggregation)
[Disaggregation](#disaggregation) | Aggregation | DELETE | [EPCIS_Disaggregation](xml_EPCIS_Disaggregation)

### Commission

Used to inform the system of events involving the creation of objects (more accurately, the commissioning of a new object EPC). An example of a commission event is the commissioning of a new lot from a harvest event. Another example is the commissioning of a new pallet SSCC (Serial Shipping Container Code). 

Commission events involve either:
* an SSCC  [(Serial Shipping Container Code)](GS1-URN-Syntax)
* a list of class-level trade items [(LGTINs)](GS1-URN-Syntax) or instance-level trade items[(SGTINs)](GS1-URN-Syntax) (or both). 

Also, they may contain [Instance/Lot Master Data (ILMD)](#instancelot-master-data-ilmd).

### Decommission

Used to inform the system of events involving the decommissioning of objects. An EPC is assumed to stop existing post decommissioning.

Decommission events involve either:
* an SSCC 
* a list of class-level trade items (LGTINs) or instance-level trade items(SGTINs) (or both)

### Observation

Used to inform the system of object observations. An example of an observation event is a store scan at a retailer. 

In general, observation events involve either: 
* an SSCC 
* a list of class-level trade items (LGTINs) or instance-level trade items (SGTINs) (or both) 

that have been observed at a specific location at a specific time in the course of a business process. 

### Transformation

 Used to represent an irreversible combining of input objects into output objects. An example might be the creation of chicken breasts from live chicken. 
 
 Transformation events involve a list of class-level input items (LGTINs) and/or instance-level input items (SGTINs); and, additionally, a list of class-level output items (LGTINs) and/or instance-level output items (SGTINs).  Also they may contain [Instance/Lot Master Data (ILMD)](#instancelot-master-data-ilmd).

### Aggregation (Agg)

 Used to represent a reversible aggregation of objects, for example, into pallets. Outbound shipping from supplier to retailer distribution center is mandated to be an aggregation event. 
 
 Aggregation events involve a single parent item (represented, for example, by an SSCC) and a list of class-level child items (LGTINs) and/or instance-level child items (SGTINs).

### Disaggregation (DisAgg)

Used to represent a disaggregation of objects from a reversible aggregation, for example, from pallets. 

Disaggregation events involve a single parent item (represented, for example, by an SSCC) and a list of class-level child items (LGTINs) and/or instance-level child items (SGTINs).

---

## Certificate Data

The system can be provided certificate data corresponding to facility certificates. Certificate data can include certificate binaries along with meta-data such as the auditing body, audit dates and scores, expiration dates, the location GLNs the certificate applies to etc.

Here is an example Certificate JSON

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
