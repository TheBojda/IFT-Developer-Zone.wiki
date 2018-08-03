```xml
<?xml version="1.0" encoding="UTF-8"?>
<ift:payload xmlns:ift="urn:ibm:ift:xsd:1">
  <!-- XML message to communicate generic string-encoded payloads to IBM Food Trust.-->
  <!-- NOTE : Comments for a field appear BELOW the field. -->
  <payloadMessage>
    <payloadID>string</payloadID>
    <!--Mandatory: ID of this payload.-->
    <payloadTime>2008-09-28T21:49:45Z</payloadTime>
    <!--Optional: Timestamp for this payload message.-->
    <payloadContentType>string</payloadContentType>
    <!--Optional: http content type of payload e.g. https://en.wikipedia.org/wiki/Media_type -->
    <payloadTypeURI>string</payloadTypeURI>
    <!--Mandatory: URI for payload type.-->
    <eventIDList>
      <eventID>eventID1</eventID>
      <eventID>eventID2</eventID>
    </eventIDList>
    <!--Optional: List of events with which this payload is associated.-->
    <epcList>
      <!--Zero or more epc elements of type: GTIN, LGTIN, SGTIN, SSCC -->
      <epc>urn:epc:id:sscc:0614141.0123456789</epc>
      <epc>urn:ibm:ift:product:serial:obj:0614141000000.107346.2016</epc>
    </epcList>
    <!--Optional: List of epcs with which this payload is associated.-->
    <locationList>
      <!--Location elements of type: EPC-SGLN or IBM Food Trust location-with-extension -->
      <location>urn:epc:id:sgln:0614141.00777.0</location>
      <location>urn:ibm:ift:location:extension:loc:1234567890123.store-123.toy-department</location>
    </locationList>
    <!--Optional: List of locations with which this payload is associated.-->
    <payload>string</payload>
    <!--Mandatory: String-encoded payload.-->
  </payloadMessage>
  <!--Optional: Additional payloadMessage(s) can be added.-->
</ift:payload>
```
