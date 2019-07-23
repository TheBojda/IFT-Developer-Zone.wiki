# Payload Data

**IBM Food Trust&trade;** provides the **payload** data upload method to extend support beyond the standard GS-1 data types. Use a payload to attach user-defined data (such as attributes) to events, items (product lots, serial shipping containers, pallets) or locations. 

## Payload Types

Payloads must specify the type of contained data, using the `<payloadTypeURI>` tag. IBM Food Trust defines the following payload types: 

- **Key-value pairs**
- **Sensor data**
- **Strings**

The [examples below](#submit-payload-data) show the `<payloadTypeURI>` value that must be used for each of these payload types.

## Attachment Points

A submitted payload should attach to an item (Product ID), location (Facility ID) or event (EPCIS event ID). Include one of the following data points in your payload:

1. Electronic Product Code (EPC) - Food Product Item or Lot (Product ID) using the epcList element in the payload XML.
2. Global Location Number (GLN) - Supply Chain Location (Facility ID) using the locationList element in the payload XML.
3. EPCIS Event ID - For a Commission, Decommission, Aggregation, Disaggregation, Transformation or Observation event using the eventIDList element in the payload XML.

Note: The content type [examples below](#submit-payload-data) attach to an epc: <epc>urn:ibm:ift:product:serial:obj:1234567890123.LiveCow.lc11</epc>

## Usage Notes 

Consider the following usage notes when uploading payload data:

1. The only payload data visible in the IBM Food Trust UI are **key-value pairs that are attached to a Product ID or Facility ID**.
2. To change the name of the payload in the IBM Food Trust UI, upload a **key-value pair with Title as the key and the new name as the value.**
3. Payload messages **cannot exceed 32KB**.

## Submit Payload Data

Submit your payload using the IBM Food Trust [Connector API](https://food.ibm.com/ift/api/connector/swagger-ui.html#/) **assets** endpoint. Simply paste your payload XML into the **asset** Parameter **Value** field and click the **Try it out!** button. 

The following examples describe the XML for each payload type:

### Key-value Pairs

Use the **key-value pair** payload data type to upload any set of variable-value combinations.

Key-value pairs payload data must be specified using the following <payloadTypeURI> format:

`<payloadTypeURI>urn:ibm:ift:payload:type:json:triple</payloadTypeURI>`

The following code shows a sample payload specifying key-value pairs payload data:

```
<ift:payload xmlns:ift="urn:ibm:ift:xsd:1">
  <payloadMessage>
    <payloadID>41b14d7a-5b04-11e9-bdaa-6c4008984c16</payloadID>
    <payloadTime>2019-03-01T08:00:00Z</payloadTime>
    <payloadContentType>application/json</payloadContentType>
    <payloadTypeURI>urn:ibm:ift:payload:type:json:triple</payloadTypeURI>
    <epcList>
      <epc>urn:ibm:ift:product:serial:obj:1234567890123.LiveCow.lc11</epc>
    </epcList>
    <payload>[{key":"title", "value":"My test payload","type":"string"}, {"key": "Lot Number", "value": "LiveCow.lc11", "type": "string"}, {"key": "Lairage Intake Date", "value": "2019-03-01 08:00:00", "type": "string"}, {"key": "Herd Number", "value": "Herd-lc11", "type": "string"}, {"key": "Site Code", "value": "Site0001", "type": "string"}, {"key": "Eartag", "value": "Ear-lc11", "type": "string"}]</payload>
  </payloadMessage>
</ift:payload>
```

### Sensor Data

Use the **sensor** payload data type to upload any data collected by sensor devices.

The **sensor data** payload data type must be specified using the following <payloadTypeURI> format:

`<payloadTypeURI>urn:ibm:ift:payload:type:json:sensor:v1</payloadTypeURI>`

The following code shows a sample sensor data payload:

```
<ift:payload xmlns:ift="urn:ibm:ift:xsd:1">
  <payloadMessage>
    <payloadID>41b14d7a-5b04-11e9-bdaa-6c4008984c16</payloadID>
    <payloadTime>2019-03-01T08:00:00Z</payloadTime>
    <payloadContentType>application/json</payloadContentType>
    <payloadTypeURI>urn:ibm:ift:payload:type:sensor:v1</payloadTypeURI>
    <epcList>
    <epc>urn:ibm:ift:product:serial:obj:1234567890123.LiveCow.lc11</epc>
    </epcList>
    <payload>
{
    "payload": {
        "sensorReadings": [
            {
                "sensorId": "S00001",
                "measureType": "TEMPERATURE",
                "uom": "FAH",
                "timestamp": "2018-09-12T01:00:00.000Z",
                "latitude": 40,
                "longitude": -73,
                "value": 80
            },
            {
                "sensorId": "S00002",
                "measureType": "TEMPERATURE",
                "uom": "FAH",
                "timestamp": "2018-09-12T02:00:00.000Z",
                "latitude": 45,
                "longitude": -78,
                "value": 40
            }
        ],
        "alerts": [
            {
                "alertId": "a8aee7dfb536472e8046ad76ce408539",
                "code": "aboveRange",
                "desc": "The sensor reading value is too high",
                "severity": "critical",
                "timestamp": "2018-09-12T01:00:00.000Z",
                "sourceType": "sensor",
                "sensors":[
                    "S00001"
                ]

            }
        ]
    }
}
</payload>
</payloadMessage>
</ift:payload>
```

### Strings

Use the **string** payload data type to upload any string. The **string** payload data type must be specified using the following <payloadTypeURI> format:

`<payloadTypeURI>string</payloadTypeURI>`

```
<ift:payload xmlns:ift="urn:ibm:ift:xsd:1">
  <payloadMessage>
    <payloadID>41b14d7a-5b04-11e9-bdaa-6c4008984c16</payloadID>
    <payloadTime>2019-03-01T08:00:00Z</payloadTime>
    <payloadContentType>application/json</payloadContentType>
    <payloadTypeURI>string</payloadTypeURI>
    <epcList>
    <epc>urn:ibm:ift:product:serial:obj:1234567890123.LiveCow.lc11</epc>
    </epcList>
<payload>
Any customized string up to the 32 KB length limit.
</payload>
  </payloadMessage>
  </ift:payload>
  ```

## Related Topics

- [Payload example XML](xml_Payload)
- [Data types](doc-IFT-Message-Types)
