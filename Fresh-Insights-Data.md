# Fresh Insights Data

The **Fresh Insights** module provides analysis of the following food product supply chain variables:

1. **Current inventory** - product at a facility, including current at-risk inventory
2. **Dwell time** - the time a product is kept at a facility
3. **Time since harvest / Time until expiration** - the aging of a product once it enters a facility
4. **Inflow / Outflow** – the volume of a product over time at a facility

Fresh Insights analysis is done by individual **facility** and can be aggregated by types of facilities. The analysis is dependent upon IBM Food Trust partners uploading the **entry event** and **exit event** data required to calculate these supply chain variables, as described below. 

To enable Fresh Insights analysis, the facility must be referenced in both an **Entry Event and an Exit Event**.

## Required Entry Event Data

Fresh Insights is dependent upon IBM Food Trust Organizations uploading the following **Entry Event** data points. An Entry Event occurs when a traceable food product or ingredient enters a facility: 

1. Each uploaded Entry Event must include a **BizLocation** value (Business Location / Facility ID). 
2. If the food product is **harvested or first collected** at the facility, the **Entry Event** type must be a **Commission Event**. The facility **can be** specified as both the **source location** and the **destination location**, but only one is required.
3. If the food product is **made or manufactured** at the facility, the **Entry Event** type must be a **Transformation Event". The facility **can be** both the **source location** and the **destination location**, but only one is required.
4. If the food product **enters and is unpacked** at the facility, the **Entry Event** type must be a **Disaggregation** (or **Observation**) **Event**. The facility **must be** the **destination location** and **cannot be** the **source location**.

## Required Exit Event Data

Fresh Insights is dependent upon IBM Food Trust Organizations uploading the following required "Exit Event" data points. An **Exit Event** occurs when a traceable food product or ingredient exits a facility: 

1. Each uploaded **Exit Event** must include the **BizLocation** value (Business Location / Facility ID). 
2. If the food product is **used or consumed** at the facility, the **Exit Event** type must be a **Decommission Event**. The facility **can be** both the **source location** and the **destination location**, but only one is required.
3. If the food product or ingredient is **used for making or manufacturing another food product** at the facility, the **Exit Event" type must be a **Transformation Event**. The facility **can be** both the **source location** and the **destination location**, but only one is required.
4. If the food product is **packed and sent from the facility**, the **Exit Event** type must be an **Aggregation** (or **Observation**) **Event**. The facility **must be** the **source location** and **cannot be** the **destination location**. 

