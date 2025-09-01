class OrderItems {
  int? statusCode;
  OrderItemData? data;

  OrderItems({this.statusCode, this.data});

  OrderItems.fromJson(Map<String, dynamic> json) {
    statusCode = json['status_code'];
    data = json['data'] != null ? OrderItemData.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status_code'] = statusCode;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class OrderItemData {
  List<OrderEntriesData>? orderEntries;

  OrderItemData({this.orderEntries});

  OrderItemData.fromJson(Map<String, dynamic> json) {
    if (json['order_entries'] != null) {
      orderEntries = <OrderEntriesData>[];
      json['order_entries'].forEach((v) {
        orderEntries!.add(OrderEntriesData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (orderEntries != null) {
      data['order_entries'] = orderEntries!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class OrderEntriesData {
  String? idOrderEntry;
  String? orderId;
  String? invoiceNumber;
  String? locationCode;
  String? skuCode;
  String? skuDescription;
  String? quantity;
  String? weight;
  String? balanceRollerCages;
  String? orderDate;
  String? shipmentAssigned;
  String? orderOverload;
  String? assignedShipmentId;
  String? acceptedQuantity;
  String? orderDeliveryStatus;
  String? orderDeliveryDate;

  OrderEntriesData(
      {this.idOrderEntry,
      this.orderId,
      this.invoiceNumber,
      this.locationCode,
      this.skuCode,
      this.skuDescription,
      this.quantity,
      this.weight,
      this.balanceRollerCages,
      this.orderDate,
      this.shipmentAssigned,
      this.orderOverload,
      this.assignedShipmentId,
      this.acceptedQuantity,
      this.orderDeliveryStatus,
      this.orderDeliveryDate});

  OrderEntriesData.fromJson(Map<String, dynamic> json) {
    idOrderEntry = json['id_order_entry'];
    orderId = json['order_id'];
    invoiceNumber = json['invoice_number'];
    locationCode = json['location_code'];
    skuCode = json['sku_code'];
    skuDescription = json['sku_description'];
    quantity = json['quantity'];
    weight = json['weight'];
    balanceRollerCages = json['balance_roller_cages'];
    orderDate = json['order_date'];
    shipmentAssigned = json['shipment_assigned'];
    orderOverload = json['order_overload'];
    assignedShipmentId = json['assigned_shipment_id'];
    acceptedQuantity = json['accepted_quantity'];
    orderDeliveryStatus = json['order_delivery_status'];
    orderDeliveryDate = json['order_delivery_date'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id_order_entry'] = idOrderEntry;
    data['order_id'] = orderId;
    data['invoice_number'] = invoiceNumber;
    data['location_code'] = locationCode;
    data['sku_code'] = skuCode;
    data['sku_description'] = skuDescription;
    data['quantity'] = quantity;
    data['weight'] = weight;
    data['balance_roller_cages'] = balanceRollerCages;
    data['order_date'] = orderDate;
    data['shipment_assigned'] = shipmentAssigned;
    data['order_overload'] = orderOverload;
    data['assigned_shipment_id'] = assignedShipmentId;
    data['accepted_quantity'] = acceptedQuantity;
    data['order_delivery_status'] = orderDeliveryStatus;
    data['order_delivery_date'] = orderDeliveryDate;
    return data;
  }
}
