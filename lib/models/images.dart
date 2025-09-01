class ImageClass {
  int? statusCode;
  Message? message;

  ImageClass({this.statusCode, this.message});

  ImageClass.fromJson(Map<String, dynamic> json) {
    statusCode = json['status_code'];
    message =
        json['message'] != null ? Message.fromJson(json['message']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status_code'] = statusCode;
    if (message != null) {
      data['message'] = message!.toJson();
    }
    return data;
  }
}

class Message {
  List<Images>? images;

  Message({this.images});

  Message.fromJson(Map<String, dynamic> json) {
    if (json['images'] != null) {
      images = <Images>[];
      json['images'].forEach((v) {
        images!.add(Images.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (images != null) {
      data['images'] = images!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Images {
  String? orderImageId;
  String? shipmentId;
  String? orderId;
  String? driverId;
  String? imageData;
  String? createdAt;
  String? idOrderEntry;
  String? locCode;

  Images(
      {this.orderImageId,
      this.shipmentId,
      this.orderId,
      this.driverId,
      this.imageData,
      this.createdAt,
      this.idOrderEntry,
      this.locCode});

  Images.fromJson(Map<String, dynamic> json) {
    orderImageId = json['order_image_id'];
    shipmentId = json['shipment_id'];
    orderId = json['order_id'];
    driverId = json['driver_id'];
    imageData = json['image_data'];
    createdAt = json['created_at'];
    idOrderEntry = json['id_order_entry'];
    locCode = json['loc_code'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['order_image_id'] = this.orderImageId;
    data['shipment_id'] = this.shipmentId;
    data['order_id'] = this.orderId;
    data['driver_id'] = this.driverId;
    data['image_data'] = this.imageData;
    data['created_at'] = this.createdAt;
    data['id_order_entry'] = this.idOrderEntry;
    data['loc_code'] = this.locCode;
    return data;
  }
}
