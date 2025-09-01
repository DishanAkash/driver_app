class History {
  String? tmsShpId;
  String? tmsShpOrderId;
  String? tmsShpRequestNo;
  String? tmsShpPickupLoc;
  String? tmsShpDeliveryLoc;
  String? tmsShpTotalMileage;
  String? tmsShpShipmentSpend;
  String? tmsShpStatus;
  String? tmsShpShipmentStart;
  String? tmsShpShipmentEnd;
  String? pickUpLocation;
  String? pickUpLocLon;
  String? pickUpLocLat;
  String? deliveryLocation;
  String? deliveryLocCode;
  String? deliveryLocLon;
  String? deliveryLocLat;
  String? duration;
  double? unloadTime;

  History(
      {this.tmsShpId,
      this.tmsShpOrderId,
      this.tmsShpRequestNo,
      this.tmsShpPickupLoc,
      this.tmsShpDeliveryLoc,
      this.tmsShpTotalMileage,
      this.tmsShpShipmentSpend,
      this.tmsShpStatus,
      this.tmsShpShipmentStart,
      this.tmsShpShipmentEnd,
      this.pickUpLocation,
      this.pickUpLocLon,
      this.pickUpLocLat,
      this.deliveryLocation,
      this.deliveryLocCode,
      this.deliveryLocLon,
      this.deliveryLocLat,
      this.duration,
      this.unloadTime});

  History.fromJson(Map<String, dynamic> json) {
    tmsShpId = json['tms_shp_id'];
    tmsShpOrderId = json['tms_shp_order_id'];
    tmsShpRequestNo = json['tms_shp_request_no'];
    tmsShpPickupLoc = json['tms_shp_pickup_loc'];
    tmsShpDeliveryLoc = json['tms_shp_delivery_loc'];
    tmsShpTotalMileage = json['tms_shp_total_mileage'];
    tmsShpShipmentSpend = json['tms_shp_shipment_spend'];
    tmsShpStatus = json['tms_shp_status'];
    tmsShpShipmentStart = json['tms_shp_shipment_start'];
    tmsShpShipmentEnd = json['tms_shp_shipment_end'];
    pickUpLocation = json['pick_up_location'];
    pickUpLocLon = json['pick_up_loc_lon'];
    pickUpLocLat = json['pick_up_loc_lat'];
    deliveryLocation = json['delivery_location'];
    deliveryLocCode = json['delivery_loc_code'];
    deliveryLocLon = json['delivery_loc_lon'];
    deliveryLocLat = json['delivery_loc_lat'];
    duration = json['Duration'];
    unloadTime = json['UnloadTime'] * 1.00;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['tms_shp_id'] = this.tmsShpId;
    data['tms_shp_order_id'] = this.tmsShpOrderId;
    data['tms_shp_request_no'] = this.tmsShpRequestNo;
    data['tms_shp_pickup_loc'] = this.tmsShpPickupLoc;
    data['tms_shp_delivery_loc'] = this.tmsShpDeliveryLoc;
    data['tms_shp_total_mileage'] = this.tmsShpTotalMileage;
    data['tms_shp_shipment_spend'] = this.tmsShpShipmentSpend;
    data['tms_shp_status'] = this.tmsShpStatus;
    data['tms_shp_shipment_start'] = this.tmsShpShipmentStart;
    data['tms_shp_shipment_end'] = this.tmsShpShipmentEnd;
    data['pick_up_location'] = this.pickUpLocation;
    data['pick_up_loc_lon'] = this.pickUpLocLon;
    data['pick_up_loc_lat'] = this.pickUpLocLat;
    data['delivery_location'] = this.deliveryLocation;
    data['delivery_loc_code'] = this.deliveryLocCode;
    data['delivery_loc_lon'] = this.deliveryLocLon;
    data['delivery_loc_lat'] = this.deliveryLocLat;
    data['Duration'] = this.duration;
    data['UnloadTime'] = this.unloadTime;
    return data;
  }
}
