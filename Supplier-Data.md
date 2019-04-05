# Supplier Data

At a minimum, food product **Suppliers** register, upload, and share the following **IBM Food Trust&trade; data types** (additional data types are supported but not required):

1. [**Unique Product Identifiers**](doc-IFT-Message-Types#Master-Data) - Can include **GS-1 GTINs** or **IBM Food Trust Product Identifiers**, mapping from **GTINs** to **SKUs** and **UPCs**, and **Product Descriptions**. If you do not have a GS-1 Identifier for a product, you can choose to register for an **IBM Food Trust Product Identifier** in the **Onboarding Module**.
2. [**Unique Location Identifiers**](doc-IFT-Message-Types#Master-Data) - Can include **GS-1 GLNs**, **IBM Food Trust Facility Identifiers**, and **Location Descriptions**, such as Facility Type, Number, Address, and Contact Information. If you do not have a GS-1 Identifier for a facility, you can choose to register for an **IBM Food Trust Facility Identifier** in the **Onboarding Module**.
3. [**Lot or Batch Identifier**](doc-IFT-Message-Types#Master-Data) - The **Lot** or **Batch** **Number** that uniquely identifies the shipment for the product instance. 
4. [**Events**](doc-IFT-Message-Types##EPCIS-Events) - Must include a time and date stamp and references to any **Purchase Orders**, **Despatch Advice (DA)**, **EPCIS Events** (with Lot Number), Receiver **Disaggregation** and **Observation Events**, Processor **Disaggregation**, **Aggregation**, **Observation** and **Transformation Events**, and Shipper **Aggregation** and **Observation Events**.

**Attention:** For detailed descriptions of IBM Food Trust data types, including EPCIS Events, refer to [Data Types](doc-IFT-Message-Types).
