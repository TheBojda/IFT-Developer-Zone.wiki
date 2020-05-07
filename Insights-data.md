# Insights Data 

The IBM Food Trust&trade; **Insights API** enables participating Organizations to upload and share supply chain and cold chain metrics for food industry products. To enable this data sharing, authorized users must upload product, location and events data related to food product inventory, such as temperature readings, expiration dates and location entry and exit events.

With the required **Insights** data uploaded for a **specific product instance and its locations (facilities)**, the Insights API returns metrics to authorized users, including the following location-specific data points:

1. **Inventory** - Product quantities, including at-risk inventory
2. **Dwell time** - Time a product has been held at a facility
3. **Time since production** - Age of a product 
4. **Time until expiration** - Remaining shelf life of a product
5. **Temperature exceptions** - Instances over or under a user-defined temperature and time threshold 
<!--4. **Inflow / Outflow** – Volume of a product over time at a facility -->

## Calculating Insights Metrics

Insights metrics are calculated by product instance ID, as follows: 

1. **SGTIN** (Serial GTIN) or IBM Food Trust Item Number - An individual unit or package of a product instance.
2. **LGTIN** (Lot GTIN) or IBM Food Trust Lot Number - A lot containing one or more individual units or packages of a product instance.
3. **SSCC** (Serialized Shipping Container Code) or IBM Food Trust Pallet Number - A container or pallet containing one or more lots and/or individual units or packages of a product instance.

<!-- unconfirmed
**Note:** For **GTIN** (Global Trade Item Number) or IBM Food Trust Product Number, no Insights metrics are returned (for a product class). All metrics are calculated and returned by product instance. (**ASHISH -- True? Can they do anything by GTIN?) ** -->

## Insights Data Requirements 

Insights metrics are calculated by individual location (Facility ID) or sublocation (Facility ID + non-zero extension) and can be aggregated by facility type (party role code). The return of consumable metrics is dependent upon participating Organizations **uploading an entry event and an exit event each time a product instance enters and exits a location**, as defined in detail below. 

Location entry events and exit events are **not** limited to receiving and shipping events only. They also include entry and exit to and from the **supply chain**, such as through the **creation or consumption** of a product instance.

### Data Overview

In order for the Insights API to **return consumable food freshness and supply chain metrics, specific data points must be uploaded by participating Organizations**. At an overview level, these data upload requirements are as follows:

* Each location (Facility ID) or sublocation (Facility ID + non-zero extension) must be defined and have an **entry event or exit event uploaded each time a product instance (SGTIN, LGTIN or SSCC) enters or exits the location or sublocation**.
* The specific supply chain and cold chain **event types that constitute an entry event and an exit event for each location or sublocation**, and the required XML fields, are described in detail below.

**Attention:** The correct [Data Entitlement](Data-Entitlement-and-Access-Control) must be in place in order to make Insights metrics available to your selected supply chain partners.

### Entry Events

Whenever a supply chain or cold chain item (product instance) **enters** a location or sublocation, **ONE of the following event types** must be uploaded (in XML) to constitute the required Insights **entry event**. Each of the following four IBM Food Trust event types qualify as an entry event: 

[**Commission Event**](doc-IFT-Message-Types#commission) - The product instance (SGTIN, LGTIN, or SSCC) is added to the supply chain (created or produced) at this location. **Required XML entries** - Both the [&lt;source&gt;](xml_EPCIS_Commission) and [&lt;destination&gt;](xml_EPCIS_Commission) must be left blank **OR** they must both be this Facility ID (location) or Facility ID + non-zero extension (sublocation). 

**OR:**  

[**Transformation Event**](doc-IFT-Message-Types#transformation) - The product instance (SGTIN, LGTIN, or SSCC) is **both** manufactured and added to the supply chain at this location. **Required XML entries** - Both the [&lt;source&gt;](xml_EPCIS_Transformation) and [&lt;destination&gt;](xml_EPCIS_Transformation) must be left blank, **OR** they must both be this Facility ID (location) or Facility ID + non-zero extension (sublocation). 

**OR:**

**[Disaggregation Event](doc-IFT-Message-Types#disaggregation) or [Observation Event](doc-IFT-Message-Types#observation)** - The product instance (SGTIN, LGTIN, or SSCC) is received and unpacked (or only received) at this location. **Required XML entries** - The [&lt;source&gt;](xml_EPCIS_Disaggregation) must be the originating location (Facility ID) or sublocation (Facility ID + non-zero extension) **AND** the [&lt;destination&gt;](xml_EPCIS_Disaggregation) must be this Facility ID (location) or Facility ID + non-zero extension (sublocation). 

**In addition, each uploaded entry event must include an accurate time of scan (UTC timestamp)** [&lt;eventTime&gt;](xml_EPCIS_Observation) value. Dates must follow ISO 8601 format yyyy-mm-dd and dates with times must follow ISO 8601 format in UTC time.

### Exit Events

Whenever a supply chain or cold chain item (product instance) **exits** a location or sublocation, **ONE of the following event types** must be uploaded (in XML) to constitute the required Insights **exit event**. Each of the following four IBM Food Trust event types qualify as an exit event: 

[**Decommission Event**](doc-IFT-Message-Types#decommission) - The product instance (SGTIN, LGTIN, or SSCC) is removed from the supply chain at this facility (by sale, loss or destruction). **Required XML entries** - Both [&lt;source&gt;](xml_EPCIS_Decommission) and [&lt;destination&gt;](xml_EPCIS_Decommission) must be left blank **OR** they must both be this Facility ID (location) or Facility ID + non-zero extension (sublocation). 

**OR:**  

[**Transformation Event**](doc-IFT-Message-Types#transformation) - The product instance (SGTIN, LGTIN, or SSCC) is removed from the supply chain at this facility, by consumption as input to a new product instance. Both the [&lt;source&gt;](xml_EPCIS_Transformation) and [&lt;destination&gt;](xml_EPCIS_Transformation) must be left blank **OR** they must both be this Facility ID (location) or Facility ID + non-zero extension (sublocation). 

**OR:**  

**[Aggregation Event](doc-IFT-Message-Types#aggregation) or [Observation Event](doc-IFT-Message-Types#observation)** - The product instance (SGTIN, LGTIN, or SSCC) is packed and shipped, or only shipped, at this facility. **Required XML entries** - The [&lt;source&gt;](xml_EPCIS_Disaggregation) must be this location (Facility ID) or sublocation (Facility ID + non-zero extension) **AND** the [&lt;destination&gt;](xml_EPCIS_Disaggregation) must be the destination Facility ID (location) or Facility ID + non-zero extension (sublocation). 

In addition, each uploaded exit event must include an **accurate time of scan (UTC timestamp)** [&lt;eventTime&gt;](xml_EPCIS_Observation) value. Dates must follow ISO 8601 format yyyy-mm-dd and dates with times must follow ISO 8601 format in UTC time.

<!-- duplicate says Ashish

## Fresh Insights XML Requirements

The following XML values are required for Fresh Insights to return consumable supply chain and cold chain metrics:

### Required Entry Event XML

Fresh Insights is dependent upon IBM Food Trust Organizations uploading the following **Entry Event** data points, in the correct XML format. An Entry Event occurs when a food product or ingredient enters a facility or is added to the supply chain at a facility: 

1. Each uploaded Entry Event must include a **BizLocation** value (Business Location / Facility ID). 
2. If the food product is **harvested or first collected** at the facility, the **Entry Event** type must be a **Commission Event**. The facility **can be** specified as both the **source location** and the **destination location**, but only one is required.
3. If the food product is **made or manufactured** at the facility, the **Entry Event** type must be a **Transformation Event". The facility **can be** both the **source location** and the **destination location**, but only one is required.
4. If the food product **enters and is unpacked** at the facility, the **Entry Event** type must be a **Disaggregation** (or **Observation**) **Event**. The facility **must be** the **destination location** and **cannot be** the **source location**.

### Required Exit Event XML

Fresh Insights is dependent upon IBM Food Trust Organizations uploading the following required exit event data points, in the correct XML format. An exit event occurs when a food product or ingredient exits a facility or is removed from the supply chain at a facility: 

1. Each uploaded exit event must include the **BizLocation** value (Business Location / Facility ID). 
2. If the food product is **used or consumed** at the facility, the exit event type must be a **Decommission Event**. The facility **can be** both the **source location** and the **destination location**, but only one is required.
3. If the food product or ingredient is **used for making or manufacturing another food product** at the facility, the **Exit Event" type must be a **Transformation Event**. The facility **can be** both the **source location** and the **destination location**, but only one is required.
4. If the food product is **packed and sent from the facility**, the exit event type must be an **Aggregation** (or **Observation**) **Event**. The facility **must be** the **source location** and **cannot be** the **destination location**. 

end duplicate -->

### Entry Events and Exit Events Example

As described previously, the diagram below (Figure 1) shows the IBM Food Trust event types that meet the Insights data requirement for entry events and exit events: 

Figure 1. Entry Events and Exit Events
![Entry Events and Exit Events](https://github.ibm.com/FoodSafety/developer-zone/blob/master/EntryExit.PNG)  

## Insights Rules

The following Insights rules apply to uploading and querying supply chain and cold chain product data: 

* For Facility IDs, both [GS1 location syntax](doc-GS1) and [IBM Food Trust location syntax](doc-IBMFoodTrust-ID-(identifiers)) are supported, but are bifurcated. 
* Whenever a product instance (SGTIN, LGTIN, or SSCC) **enters** a location (Facility ID) or sublocation (Facility ID + non-zero extension), it must have a corresponding entry event uploaded to IBM Food Trust. 
* Whenever a product instance (SGTIN, LGTIN, or SSCC) **exits** a Location (Facility ID) or Sublocation (Facility ID + non-zero extension), it must have a corresponding exit event uploaded to IBM Food Trust. 
* If entry events and exit events are provided at the location level (Facility ID with no extension, or a zero (.0) extension), then metrics are computed at the location level. 
* If entry events and exit events are provided at the sublocation level (Facility ID with non-zero extension), then metrics are computed at the sublocation level. 
* For **each sublocation specified, both an entry event and an exit event are required**. If the sublocation data is incomplete, IBM Food Trust calculates the metrics at the location level.
<!-- * For any initial entry of a product instance into a facility, if that entry event specifies a sublocation (instead of a Location) that sublocation must also have an exit event that **references a second sublocation within the same facility** (i.e. the product does not leave the facility). Then following an entry event for the product instance into another sublocation at the same facility, the exit event can **either** reference a third sublocation within the facility, **or** a new location (Facility ID). In the latter case, the product instance exits the sublocation and the facility (for a shipping event) or exits the supply chain (for a destruction, loss, or sale event). The implication of this rule is if a product instance has only one entry event into a facility, described by sublocation, and one exit event described by sublocation, **IBM Food Trust categorizes this data as location data, not sublocation data, despite the use of sublocation facility ID + nonzero extensions.** (And for Ashish, what are the implications for the search - they have to specify the location ID, NOT the location.extension ID in order to retrieve the metrics?)  -->
* Metrics are calculated by **Location** or by **Sublocation**, not both. Locations must have a defined Facility ID, and sublocations must have a defined Facility ID + non-zero extension.
* To return Fresh Insights inventory metrics by **Location** (not sublocation), there must be an **Entry Event** and an **Exit Event** defined for each Location. 
<!-- * If you upload an entry event using location ID (no extension or zero), and the exit event using sublocation ID. - Do we treat the sublocation ID as location?, or is there an error / no returned data? -->
* To return Insights inventory metrics by sublocation (a defined area within a Location, such as a floor or loading dock), there must be an entry event and an exit event defined for each sublocation. 
* For any product instance (SGTIN, LGTIN, or SSCC), metrics are returned starting with the **initial creation of the product instance** only (by Commission Event, Aggregation Event or Transformation Event). No metrics are returned for any earlier events or product instances (ingredients) that contributed to the finished product instance. 

<! -- duplicate 
For example, Figure 2 below shows example events for manufacturing mixed salad. Because Insights returns metrics by SGTIN, LGTIN or SSCC, data is returned starting with the creation of the product (mixed salad). Retrieving metrics for a mixed salad **ingredient, such as carrots**, involves a unique SGTIN, LGTIN or SSCC (for the carrots) and is therefore analyzed separately from the mixed salad.  -->

### Rule Example - Metrics are calculated by single product instance

As shown in the following example (Figure 2), Insights calculates metrics for a single product instance only (SGTIN, LGTIN, or SSCC). Because only one product instance is analyzed at a time, Insights returns metrics for the mixed salad, but not for any of its ingredients. Metrics for the carrots or any other ingredients require separate analysis, by unique product instance ID. 

Figure 2. Insights metrics are returned by a single unique SGTIN, LGTIN, or SSCC only  

![Insights Starts](https://github.ibm.com/FoodSafety/developer-zone/blob/master/FreshStarts.PNG)

### Related Topics

- [Insights API Usage](insights-api-usage)
- [Swagger Insights API](https://food.ibm.com/ift/api/visibility/api-docs/)
