import 'dart:typed_data';

class Shipment {
  int? statusCode;
  Data? data;

  Shipment({statusCode, data});

  Shipment.fromJson(Map<String, dynamic> json) {
    statusCode = json['status_code'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['status_code'] = statusCode;
    data['data'] = data;
    return data;
  }
}

class Data {
  Main? main;
  List<ViaLocations>? viaLocations;

  Data({main, viaLocations});

  Data.fromJson(Map<String, dynamic> json) {
    main = json['main'] != null ? Main.fromJson(json['main']) : null;
    if (json['via_locations'] != null) {
      viaLocations = <ViaLocations>[];
      json['via_locations'].forEach((v) {
        viaLocations!.add(ViaLocations.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    if (main != null) {
      data['main'] = main!.toJson();
    }
    if (viaLocations != null) {
      data['via_locations'] = viaLocations!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Main {
  String? shipmentId;
  String? tmsShpRequestNo;
  String? startLocation;
  String? tmsShpPickupLoc;
  String? pickUpLocLon;
  String? pickUpLocLat;
  String? endLocation;
  String? tmsShpDeliveryLoc;
  String? deliveryLocCode;
  String? deliveryLocLon;
  String? deliveryLocLat;
  String? startTime;
  String? endTime;
  String? tmsShpEstimatedIn;
  String? tmsShpEstimatedOut;
  int? numberOfJobs;
  String? totalMileage;
  double? unloadTime;
  String? tmsShpVisited;
  String? duration;
  List<OrderEntries>? orderEntries;
  String? tms_shp_status;
  String? loading_unloading_from_mapp;
  String? tms_shp_pickup_door_open;
  String? tms_shp_pickup_door_close;

  Main(
      {shipmentId,
      tmsShpRequestNo,
      startLocation,
      tmsShpPickupLoc,
      pickUpLocLon,
      pickUpLocLat,
      endLocation,
      tmsShpDeliveryLoc,
      deliveryLocCode,
      deliveryLocLon,
      deliveryLocLat,
      startTime,
      endTime,
      tmsShpEstimatedIn,
      tmsShpEstimatedOut,
      numberOfJobs,
      totalMileage,
      unloadTime,
      tmsShpVisited,
      duration,
      orderEntries,
      tms_shp_status,
      loading_unloading_from_mapp,
      tms_shp_pickup_door_open,
      tms_shp_pickup_door_close});

  Main.fromJson(Map<String, dynamic> json) {
    shipmentId = json['ShipmentId'];
    tmsShpRequestNo = json['tms_shp_request_no'];
    startLocation = json['StartLocation'];
    tmsShpPickupLoc = json['tms_shp_pickup_loc'];
    pickUpLocLon = json['pick_up_loc_lon'];
    pickUpLocLat = json['pick_up_loc_lat'];
    endLocation = json['EndLocation'];
    tmsShpDeliveryLoc = json['tms_shp_delivery_loc'];
    deliveryLocCode = json['delivery_loc_code'];
    deliveryLocLon = json['delivery_loc_lon'];
    deliveryLocLat = json['delivery_loc_lat'];
    startTime = json['StartTime'];
    endTime = json['EndTime'];
    tmsShpEstimatedIn = json['tms_shp_estimated_in'];
    tmsShpEstimatedOut = json['tms_shp_estimated_out'];
    numberOfJobs = json['NumberOfJobs'];
    totalMileage = json['TotalMileage'];
    unloadTime = json['UnloadTime'] * 1.00;
    tmsShpVisited = json['tms_shp_visited'];
    duration = json['Duration'];
    tms_shp_status = json['tms_shp_status'];
    tms_shp_pickup_door_open = json['tms_shp_pickup_door_open'];
    tms_shp_pickup_door_close = json['tms_shp_pickup_door_close'];
    loading_unloading_from_mapp = json['loading_unloading_from_mapp'];
    if (json['order_entries'] != null) {
      orderEntries = <OrderEntries>[];
      json['order_entries'].forEach((v) {
        orderEntries!.add(OrderEntries.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['ShipmentId'] = shipmentId;
    data['tms_shp_request_no'] = tmsShpRequestNo;
    data['StartLocation'] = startLocation;
    data['tms_shp_pickup_loc'] = tmsShpPickupLoc;
    data['pick_up_loc_lon'] = pickUpLocLon;
    data['pick_up_loc_lat'] = pickUpLocLat;
    data['EndLocation'] = endLocation;
    data['tms_shp_delivery_loc'] = tmsShpDeliveryLoc;
    data['delivery_loc_code'] = deliveryLocCode;
    data['delivery_loc_lon'] = deliveryLocLon;
    data['delivery_loc_lat'] = deliveryLocLat;
    data['StartTime'] = startTime;
    data['EndTime'] = endTime;
    data['tms_shp_estimated_in'] = tmsShpEstimatedIn;
    data['tms_shp_estimated_out'] = tmsShpEstimatedOut;
    data['NumberOfJobs'] = numberOfJobs;
    data['TotalMileage'] = totalMileage;
    data['UnloadTime'] = unloadTime;
    data['tms_shp_visited'] = tmsShpVisited;
    data['Duration'] = duration;
    if (orderEntries != null) {
      data['order_entries'] = orderEntries!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class OrderEntries {
  String? idOrderEntry;
  String? orderId;
  String? invoiceNumber;
  String? operationType;
  String? client;
  String? locationCode;
  String? skuCode;
  String? skuDescription;
  String? locationName;
  String? priority;
  String? uom;
  String? quantity;
  String? cbm;
  String? weight;
  String? totalRollerCages;
  String? balanceRollerCages;
  String? orderDate;
  String? shipmentAssigned;
  String? orderOverload;
  String? assignedShipmentId;
  String? acceptedQuantity;
  String? remark;
  String? orderName;
  String? orderPhone;
  String? orderStreet;
  String? orderAddress1;
  String? orderAddress2;
  String? orderCity;
  String? orderEmail;
  String? orderPayMethod;
  String? orderValue;
  String? orderDiscount;
  String? orderArea;
  String? orderDeliveryStatus;
  String? orderDeliveryDate;
  String? orderLocLon;
  String? orderLocLan;

  OrderEntries(
      {idOrderEntry,
      orderId,
      invoiceNumber,
      operationType,
      client,
      locationCode,
      skuCode,
      skuDescription,
      locationName,
      priority,
      uom,
      quantity,
      cbm,
      weight,
      totalRollerCages,
      balanceRollerCages,
      orderDate,
      shipmentAssigned,
      orderOverload,
      assignedShipmentId,
      acceptedQuantity,
      remark,
      orderName,
      orderPhone,
      orderStreet,
      orderAddress1,
      orderAddress2,
      orderCity,
      orderEmail,
      orderPayMethod,
      orderValue,
      orderDiscount,
      orderArea,
      orderDeliveryStatus,
      orderDeliveryDate,
      orderLocLon,
      orderLocLan});

  OrderEntries.fromJson(Map<String, dynamic> json) {
    idOrderEntry = json['id_order_entry'];
    orderId = json['order_id'];
    invoiceNumber = json['invoice_number'];
    operationType = json['operation_type'];
    client = json['client'];
    locationCode = json['location_code'];
    skuCode = json['sku_code'];
    skuDescription = json['sku_description'];
    locationName = json['location_name'];
    priority = json['priority'];
    uom = json['uom'];
    quantity = json['quantity'];
    cbm = json['cbm'];
    weight = json['weight'];
    totalRollerCages = json['total_roller_cages'];
    balanceRollerCages = json['balance_roller_cages'];
    orderDate = json['order_date'];
    shipmentAssigned = json['shipment_assigned'];
    orderOverload = json['order_overload'];
    assignedShipmentId = json['assigned_shipment_id'];
    acceptedQuantity = json['accepted_quantity'];
    remark = json['remark'];
    orderName = json['order_name'];
    orderPhone = json['order_phone'];
    orderStreet = json['order_street'];
    orderAddress1 = json['order_address_1'];
    orderAddress2 = json['order_address_2'];
    orderCity = json['order_city'];
    orderEmail = json['order_email'];
    orderPayMethod = json['order_pay_method'];
    orderValue = json['order_value'];
    orderDiscount = json['order_discount'];
    orderArea = json['order_area'];
    orderDeliveryStatus = json['order_delivery_status'];
    orderDeliveryDate = json['order_delivery_date'];
    orderLocLon = json['order_loc_lon'];
    orderLocLan = json['order_loc_lan'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['id_order_entry'] = idOrderEntry;
    data['order_id'] = orderId;
    data['invoice_number'] = invoiceNumber;
    data['operation_type'] = operationType;
    data['client'] = client;
    data['location_code'] = locationCode;
    data['sku_code'] = skuCode;
    data['sku_description'] = skuDescription;
    data['location_name'] = locationName;
    data['priority'] = priority;
    data['uom'] = uom;
    data['quantity'] = quantity;
    data['cbm'] = cbm;
    data['weight'] = weight;
    data['total_roller_cages'] = totalRollerCages;
    data['balance_roller_cages'] = balanceRollerCages;
    data['order_date'] = orderDate;
    data['shipment_assigned'] = shipmentAssigned;
    data['order_overload'] = orderOverload;
    data['assigned_shipment_id'] = assignedShipmentId;
    data['accepted_quantity'] = acceptedQuantity;
    data['remark'] = remark;
    data['order_name'] = orderName;
    data['order_phone'] = orderPhone;
    data['order_street'] = orderStreet;
    data['order_address_1'] = orderAddress1;
    data['order_address_2'] = orderAddress2;
    data['order_city'] = orderCity;
    data['order_email'] = orderEmail;
    data['order_pay_method'] = orderPayMethod;
    data['order_value'] = orderValue;
    data['order_discount'] = orderDiscount;
    data['order_area'] = orderArea;
    data['order_delivery_status'] = orderDeliveryStatus;
    data['order_delivery_date'] = orderDeliveryDate;
    data['order_loc_lon'] = orderLocLon;
    data['order_loc_lan'] = orderLocLan;
    return data;
  }
}

class ViaLocations {
  String? tmsSvlEntId;
  String? tmsShpId;
  String? tmsLocId;
  String? tmsSvlEntLocCode;
  String? tmsSvlEntLocName;
  String? tmsSvlEntArrivalTime;
  String? tmsSvlEntDepartureTime;
  String? tmsSvlEntAllocatedQuantity;
  String? tmsSvlEntContactPerson;
  String? tmsSvlEntContactNo;
  String? tmsSvlEntType;
  String? tmsSvlEntActualDatetimeIn;
  String? tmsSvlEntActualDatetimeOut;
  String? tmsSvlEntVisited;
  String? tmsSvlEntDoorOpen;
  String? tmsSvlEntDoorClose;
  String? tmsSvlEntArrivalTemp;
  String? tmsSvlEntDepartureTemp;
  String? tmsSvlEntDistance;
  String? tmsSvlEpodSignature;
  String? tmsSvlEntCbm;
  String? tmsSlvEntWeight;
  String? tmsSvlEntEstimatedIn;
  String? tmsSvlEntEstimatedOut;
  String? deliveryLocLon;
  String? deliveryLocLat;
  List<OrderEntries>? orderEntries;
  double? unloadTime;
  double? status;
  bool? enabled;
  String? from;
  String? endLocation;
  int? signature_added;
  String? tms_shp_status;
  String? tms_svl_ent_door_open;
  String? tms_svl_ent_door_close;
  int? delivery_priority;

  ViaLocations(
      {tmsSvlEntId,
      tmsShpId,
      tmsLocId,
      tmsSvlEntLocCode,
      tmsSvlEntLocName,
      tmsSvlEntArrivalTime,
      tmsSvlEntDepartureTime,
      tmsSvlEntAllocatedQuantity,
      tmsSvlEntContactPerson,
      tmsSvlEntContactNo,
      tmsSvlEntType,
      tmsSvlEntActualDatetimeIn,
      tmsSvlEntActualDatetimeOut,
      tmsSvlEntVisited,
      tmsSvlEntDoorOpen,
      tmsSvlEntDoorClose,
      tmsSvlEntArrivalTemp,
      tmsSvlEntDepartureTemp,
      tmsSvlEntDistance,
      tmsSvlEpodSignature,
      tmsSvlEntCbm,
      tmsSlvEntWeight,
      tmsSvlEntEstimatedIn,
      tmsSvlEntEstimatedOut,
      deliveryLocLon,
      deliveryLocLat,
      orderEntries,
      unloadTime,
      status,
      enabled,
      from,
        endLocation,
      signature_added,
      tms_shp_status,
      tms_svl_ent_door_open,
      tms_svl_ent_door_close,
      delivery_priority});

  ViaLocations.fromJson(Map<String, dynamic> json) {
    tmsSvlEntId = json['tms_svl_ent_id'];
    tmsShpId = json['tms_shp_id'];
    tmsLocId = json['tms_loc_id'];
    tmsSvlEntLocCode = json['tms_svl_ent_loc_code'];
    tmsSvlEntLocName = json['tms_svl_ent_loc_name'];
    tmsSvlEntArrivalTime = json['tms_svl_ent_arrival_time'];
    tmsSvlEntDepartureTime = json['tms_svl_ent_departure_time'];
    tmsSvlEntAllocatedQuantity = json['tms_svl_ent_allocated_quantity'];
    tmsSvlEntContactPerson = json['tms_svl_ent_contact_person'];
    tmsSvlEntContactNo = json['tms_svl_ent_contact_no'];
    tmsSvlEntType = json['tms_svl_ent_type'];
    tmsSvlEntActualDatetimeIn = json['tms_svl_ent_actual_datetime_in'];
    tmsSvlEntActualDatetimeOut = json['tms_svl_ent_actual_datetime_out'];
    tmsSvlEntVisited = json['tms_svl_ent_visited'];
    tmsSvlEntDoorOpen = json['tms_svl_ent_door_open'];
    tmsSvlEntDoorClose = json['tms_svl_ent_door_close'];
    tmsSvlEntArrivalTemp = json['tms_svl_ent_arrival_temp'];
    tmsSvlEntDepartureTemp = json['tms_svl_ent_departure_temp'];
    tmsSvlEntDistance = json['tms_svl_ent_distance'];
    tmsSvlEpodSignature = json['tms_svl_epod_signature'];
    tmsSvlEntCbm = json['tms_svl_ent_cbm'];
    tmsSlvEntWeight = json['tms_slv_ent_weight'];
    tmsSvlEntEstimatedIn = json['tms_svl_ent_estimated_in'];
    tmsSvlEntEstimatedOut = json['tms_svl_ent_estimated_out'];
    deliveryLocLon = json['delivery_loc_lon'];
    deliveryLocLat = json['delivery_loc_lat'];
    signature_added = json['signature_added'];
    tms_svl_ent_door_open = json['tms_svl_ent_door_open'];
    tms_svl_ent_door_close = json['tms_svl_ent_door_close'];
    delivery_priority = int.parse(json['delivery_priority'] ?? '0');
    if (json['order_entries'] != null) {
      orderEntries = <OrderEntries>[];
      json['order_entries'].forEach((v) {
        orderEntries!.add(OrderEntries.fromJson(v));
      });
    }
    unloadTime = json['UnloadTime'] * 1.00;
    tms_shp_status = json['tms_shp_status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['tms_svl_ent_id'] = tmsSvlEntId;
    data['tms_shp_id'] = tmsShpId;
    data['tms_loc_id'] = tmsLocId;
    data['tms_svl_ent_loc_code'] = tmsSvlEntLocCode;
    data['tms_svl_ent_loc_name'] = tmsSvlEntLocName;
    data['tms_svl_ent_arrival_time'] = tmsSvlEntArrivalTime;
    data['tms_svl_ent_departure_time'] = tmsSvlEntDepartureTime;
    data['tms_svl_ent_allocated_quantity'] = tmsSvlEntAllocatedQuantity;
    data['tms_svl_ent_contact_person'] = tmsSvlEntContactPerson;
    data['tms_svl_ent_contact_no'] = tmsSvlEntContactNo;
    data['tms_svl_ent_type'] = tmsSvlEntType;
    data['tms_svl_ent_actual_datetime_in'] = tmsSvlEntActualDatetimeIn;
    data['tms_svl_ent_actual_datetime_out'] = tmsSvlEntActualDatetimeOut;
    data['tms_svl_ent_visited'] = tmsSvlEntVisited;
    data['tms_svl_ent_door_open'] = tmsSvlEntDoorOpen;
    data['tms_svl_ent_door_close'] = tmsSvlEntDoorClose;
    data['tms_svl_ent_arrival_temp'] = tmsSvlEntArrivalTemp;
    data['tms_svl_ent_departure_temp'] = tmsSvlEntDepartureTemp;
    data['tms_svl_ent_distance'] = tmsSvlEntDistance;
    data['tms_svl_epod_signature'] = tmsSvlEpodSignature;
    data['tms_svl_ent_cbm'] = tmsSvlEntCbm;
    data['tms_slv_ent_weight'] = tmsSlvEntWeight;
    data['tms_svl_ent_estimated_in'] = tmsSvlEntEstimatedIn;
    data['tms_svl_ent_estimated_out'] = tmsSvlEntEstimatedOut;
    data['delivery_loc_lon'] = deliveryLocLon;
    data['delivery_loc_lat'] = deliveryLocLat;
    if (orderEntries != null) {
      data['order_entries'] = orderEntries!.map((v) => v.toJson()).toList();
    }
    data['UnloadTime'] = unloadTime;
    return data;
  }
}
