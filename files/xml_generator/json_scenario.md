```json
{
  "products": [
    {
      "productName":"Organic Wheat 20lbs",
      "companyPrefix": "222222",
      "gtin":"82222224444444"
    },
    {
      "productName":"Organic Corn 20lbs",
      "companyPrefix": "222222",
      "gtin":"82222225555552"
    },
    {
      "productName":"Organic Wheat 10lbs",
      "companyPrefix": "111111",
      "gtin":"81111112222220"
    },
    {
      "productName":"Organic Corn 10lbs",
      "companyPrefix": "111111",
      "gtin":"81111113333338"
    }
  ],
  "facilities": [
    {
      "name": "Bobs Farm House",
      "role": "Farm",
      "city": "Newberry Springs",
      "state": "CA",
      "companyPrefix": "111111",
      "gln": "1111112222224"

    },
    {
      "name": "Main Facility",
      "role": "Manufacturer of Goods",
      "city": "Newberry Springs",
      "state": "CA",
      "companyPrefix": "222222",
      "gln": "2222223333330"
    },
    {
      "name": "Store #2001",
      "role": "Store",
      "city": "Victorville",
      "state": "CA",
      "companyPrefix": "333333",
      "gln": "3333334444446"

    }
  ],
  "transactions": [
    {
      "name": "Store #2001 purchased products from Main Facility",
      "who": "Store #2001",
      "did": "purchased",
      "what": [
        {"productName":"Organic Wheat 10lbs", "qty": 200, "uom": "EA", "lot":"L3333"},
        {"productName":"Organic Corn 10lbs", "qty": 200, "uom": "EA", "lot":"L3333"}],
      "from": "Main Facility",
      "on": "2017-08-04T01:00:00.000Z"
    },
    {
      "name": "Main Facility purchased products from Bobs Farm House",
      "who": "Main Facility",
      "did": "purchased",
      "what": [
        {"productName":"Organic Wheat 20lbs", "qty": 100, "uom": "EA", "lot":"L1111"},
        {"productName":"Organic Corn 20lbs", "qty": 100, "uom": "EA", "lot":"L2222"}],
      "from": "Bobs Farm House",
      "on": "2017-08-04T02:00:00.000Z"
    },
    {
      "name": "Products despatched by Bobs Farm House to Main Facility",
      "who": "Bobs Farm House",
      "did": "despatched",
      "what": [
        {"productName":"Organic Wheat 20lbs", "qty": 100, "uom": "EA", "lot":"L1111"},
        {"productName":"Organic Corn 20lbs", "qty": 100, "uom": "EA", "lot":"L2222"}],
      "for": ["Main Facility purchased products from Bobs Farm House"],
      "on": "2017-08-04T05:00:00.000Z",
      "sscc": "123456789012345675"
    },
    {
      "name": "Products received by Main Facility from Bobs Farm House",
      "who": "Main Facility",
      "did": "received",
      "what": [
        {"productName":"Organic Wheat 20lbs", "qty": 100, "uom": "EA", "lot":"L1111"},
        {"productName":"Organic Corn 20lbs", "qty": 100, "uom": "EA", "lot":"L2222"}],
      "for": ["Products despatched by Bobs Farm House to Main Facility"],
      "on": "2017-08-04T06:00:00.000Z"
    },
    {
      "name": "Products despatched by Main Facility to Store #2001",
      "who": "Main Facility",
      "did": "despatched",
      "what": [
        {"productName":"Organic Wheat 10lbs", "qty": 100, "uom": "EA", "lot":"L3333"},
        {"productName":"Organic Corn 10lbs", "qty": 100, "uom": "EA", "lot":"L3333"}],
      "for": ["Store #2001 purchased products from Main Facility"],
      "on": "2017-08-04T11:00:00.000Z"
    },
    {
      "name": "Products received by Store #2001 from Main Facility",
      "who": "Store #2001",
      "did": "received",
      "what": [
        {"productName":"Organic Wheat 10lbs", "qty": 100, "uom": "EA", "lot":"L3333"},
        {"productName":"Organic Corn 10lbs", "qty": 100, "uom": "EA", "lot":"L3333"}],
      "for": ["Products despatched by Main Facility to Store #2001"],
      "on": "2017-08-04T12:00:00.000Z"
    }
  ],
  "events": [
    {
      "name": "Wheat manufactured by Bobs Farm House",
      "who": "Bobs Farm House",
      "did": "produced",
      "what": [{"productName":"Organic Wheat 20lbs", "qty": 100, "uom": "EA", "lot":"L1111"}],
      "for":["Main Facility purchased products from Bobs Farm House"],
      "on": "2017-08-04T03:00:00.000Z"
    },
    {
      "name": "Corn manufactured by Bobs Farm House",
      "who": "Bobs Farm House",
      "did": "produced",
      "what": [{"productName":"Organic Corn 20lbs", "qty": 100, "uom": "EA", "lot":"L2222"}],
      "for":["Main Facility purchased products from Bobs Farm House"],
      "on": "2017-08-04T03:00:00.000Z"
    },
    {
      "name": "Products packed by Bobs Farm House",
      "who": "Bobs Farm House",
      "did": "packed",
      "what": [
        {"productName":"Organic Wheat 20lbs", "qty": 100, "uom": "EA", "lot":"L1111"},
        {"productName":"Organic Corn 20lbs", "qty": 100, "uom": "EA", "lot":"L2222"}],
      "for": ["Products despatched by Bobs Farm House to Main Facility"],
      "on": "2017-08-04T04:00:00.000Z"
    },
    {
      "name": "Products observed by Main Facility for products packed by Bobs Farm House",
      "who": "Main Facility",
      "did": "observed",
      "what": [
        {"productName":"Organic Wheat 20lbs", "qty": 100, "acceptedQty":90, "uom": "EA", "lot":"L1111"},
        {"productName":"Organic Corn 20lbs", "qty": 100, "acceptedQty":90, "uom": "EA",  "lot":"L2222"}],
      "for": ["Products received by Main Facility from Bobs Farm House"],
      "on": "2017-08-04T07:00:00.000Z"
    },
    {
      "name": "Products unpacked by Main Facility",
      "who": "Main Facility",
      "did": "unpacked",
      "what": [
        {"productName":"Organic Wheat 20lbs", "qty": 100, "uom": "EA", "lot":"L1111"},
        {"productName":"Organic Corn 20lbs", "qty": 100, "uom": "EA", "lot":"L2222"}],
      "for": ["Products received by Main Facility from Bobs Farm House"],
      "on": "2017-08-04T08:00:00.000Z"
    },
    {
      "name": "Products transformed by Main Facility from Products unpacked by Main Facility",
      "who": "Main Facility",
      "did": "transformed",
      "what": [
        {"productName":"Organic Wheat 20lbs", "qty": 100, "uom": "EA", "lot":"L1111"},
        {"productName":"Organic Corn 20lbs", "qty": 100, "uom": "EA", "lot":"L2222"}],
      "to": [
        {"productName":"Organic Wheat 10lbs", "qty": 200, "uom": "EA", "lot":"L3333"},
        {"productName":"Organic Corn 10lbs", "qty": 200, "uom": "EA", "lot":"L3333"}],
      "for": ["Store #2001 purchased products from Main Facility"],
      "on": "2017-08-04T09:00:00.000Z"
    },
    {
      "name": "Products destroyed by Main Facility from Products transformed by Main Facility",
      "who": "Main Facility",
      "did": "destroyed",
      "what": [
        {"productName":"Organic Wheat 20lbs", "qty": 100, "uom": "EA", "lot":"L1111"},
        {"productName":"Organic Corn 20lbs", "qty": 100, "uom": "EA", "lot":"L2222"}],
      "for": ["Products received by Main Facility from Bobs Farm House"],
      "on": "2017-08-04T09:01:00.000Z"
    },
    {
      "name": "Products packed by Main Facility for Store #2001",
      "who": "Main Facility",
      "did": "packed",
      "what": [
        {"productName":"Organic Wheat 10lbs", "qty": 100, "uom": "EA", "lot":"L3333"},
        {"productName":"Organic Corn 10lbs", "qty": 100, "uom": "EA", "lot":"L3333"}],
      "for": ["Store #2001 purchased products from Main Facility"],
      "on": "2017-08-04T10:00:00.000Z"
    }
  ]
}
```