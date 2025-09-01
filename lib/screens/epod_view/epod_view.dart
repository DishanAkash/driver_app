import 'dart:convert';
import 'dart:io';

import 'package:collection/collection.dart';
import 'package:e_driver/models/images.dart';
import 'package:e_driver/models/order_items.dart';
import 'package:e_driver/models/shpment.dart';
import 'package:e_driver/screens/epod_view/signature.dart';
import 'package:e_driver/services/shared_preferances_service.dart';
import 'package:e_driver/models/order_items.dart';
import 'package:e_driver/services/localization_service.dart';
import 'package:e_driver/services/shipment_service.dart';
import 'package:e_driver/settings/config.dart';
import 'package:e_driver/settings/constants.dart';
import 'package:e_driver/shared_widgets/alert_views/job_accept_alert.dart';
import 'package:e_driver/shared_widgets/rectangular_button.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:signature/signature.dart';

import 'accepted_qty_addition_view.dart';

class EpodView extends StatefulWidget {
  final List<OrderEntries> orderEntries;
  final String tmsLocId;
  final String shipmentId;
  final String locationId;
  final Function callback;
  final Shipment? shipment;

  EpodView(
      {required this.orderEntries,
      required this.shipmentId,
      required this.tmsLocId,
      required this.locationId,
      required this.callback,
      required this.shipment});

  @override
  State<EpodView> createState() => _EpodViewState();
}

class _EpodViewState extends State<EpodView> {
  OrderItems? items;
  var itemData = [];

  @override
  void initState() {
    super.initState();
    setData(widget.orderEntries);
    // WidgetsBinding.instance
    //     ?.addPostFrameCallback((_) => getData(loading: true));
  }

  setData(data) async {
    var em = [OrderEntriesData()];

    setState(() {
      itemData = groupBy(data, (OrderEntries obj) => obj.invoiceNumber)
          .values
          .toList();
    });
  }

  getData() async {
    var res = await ShipmentService().getProcessedShipmentInfo(loading: false);
    setData(res?.data?.viaLocations![0].orderEntries);
  }

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    var dateFormat = DateFormat('yyyy-MM-dd');

    return Scaffold(
      appBar: AppBar(
        title: const Text("Item Details Description"),
        backgroundColor: mainAppColor,
      ),
      body: Container(
        padding: const EdgeInsets.fromLTRB(0, 2, 0, 0),
        color: Colors.white,
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // ExpandablePanel(
              //   header: Text("Order Number"),
              //   collapsed: Text(article.body, softWrap: true, maxLines: 2, overflow: TextOverflow.ellipsis,),
              //   expanded: Text(article.body, softWrap: true, ),
              //   tapHeaderToExpand: true,
              //   hasIcon: true,
              // ),

              Column(
                children: List.generate(
                  itemData.length,
                  (ind) {
                    return Padding(
                      padding: const EdgeInsets.only(top: 2.0),
                      child: ExpansionTile(
                          expandedCrossAxisAlignment: CrossAxisAlignment.start,
                          expandedAlignment: Alignment.topLeft,
                          backgroundColor: Colors.white,
                          collapsedBackgroundColor: Colors.grey.shade300,
                          title: Text(
                            "Order Number - ${itemData[ind][0].invoiceNumber} | ${dateFormat.format(
                              DateTime.parse(itemData[ind][0].orderDate),
                            )}",
                            style: const TextStyle(
                                fontSize: 17.0, fontWeight: FontWeight.bold),
                          ),
                          children: <Widget>[
                            Column(
                                children: List.generate(
                                    itemData[ind].length,
                                    (index) => OrderItemView(
                                          accQty: itemData[ind][index]
                                              .acceptedQuantity,
                                          plusBtnAction: () {
                                            Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                  builder: (context) =>
                                                      AcceptedQtyAdditionView(
                                                        idOrderEntry:
                                                            itemData[ind][index]
                                                                .idOrderEntry,
                                                        qty: itemData[ind]
                                                                [index]
                                                            .quantity,
                                                        aceeptedQty: itemData[
                                                                ind][index]
                                                            .acceptedQuantity,
                                                        callback: getData,
                                                      )),
                                            );
                                          },
                                          productCode:
                                              itemData[ind][index].skuCode,
                                          productName: itemData[ind][index]
                                              .skuDescription,
                                          oderQty:
                                              itemData[ind][index].quantity,
                                        ))),
                            Padding(
                              padding:
                                  const EdgeInsets.fromLTRB(20, 15, 20, 20),
                              child: EvidenceImageView(
                                shipmentId: widget.shipmentId,
                                orderId: itemData[ind][0].orderId,
                                locCode: itemData[ind][0].locationCode,
                                id_order_entry: itemData[ind][0].idOrderEntry,
                              ),
                            )
                          ]),
                    );
                  },
                ),
              ),
              if (itemData.isEmpty)
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 15, 20, 20),
                  child: EvidenceImageView(
                    shipmentId: widget.shipmentId,
                    orderId:
                        widget.shipment?.data?.viaLocations?[0].tmsSvlEntId ??
                            '',
                    locCode: widget.shipment?.data?.viaLocations?[0]
                            .tmsSvlEntLocCode ??
                        '',
                    id_order_entry: '0',
                  ),
                ),
              const SizedBox(
                height: 25,
              ),
              RectangularButton(
                text: "Done",
                buttonSize: Size(width - 140, 46),
                fontSize: 16,
                action: () async {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => SignatureView(
                              shipmentId: widget.shipmentId,
                              locId: widget.tmsLocId,
                              callback: widget.callback,
                            )),
                  );
                },
                backgroundColor: Color(0xFF77BED2),
                foregroundColor: Colors.white,
              ),

              const SizedBox(
                height: 25,
              )
            ],
          ),
        ),
      ),
    );
  }
}

class OrderItemView extends StatelessWidget {
  final String productCode;
  final String productName;
  final String oderQty;
  final String accQty;
  final VoidCallback plusBtnAction;

  const OrderItemView(
      {required this.productCode,
      required this.productName,
      required this.oderQty,
      required this.accQty,
      required this.plusBtnAction});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 0),
      child: Column(
        children: [
          Row(
            // mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 5,
                child: Column(
                  children: [
                    Text(
                      productCode + " | " + productName,
                      style: const TextStyle(
                        fontSize: 13,
                        color: Colors.black,
                      ),
                      textAlign: TextAlign.start,
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          AppLocalizations.of(context)!.translate('odr_qty') +
                              " : $oderQty",
                          style: const TextStyle(
                            fontSize: 12,
                            color: Colors.black,
                          ),
                        ),
                        Text(
                          AppLocalizations.of(context)!.translate('acc_qty') +
                              " : $accQty",
                          style: const TextStyle(
                              fontSize: 12,
                              color: Colors.blueAccent,
                              fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Expanded(
                flex: 1,
                child: ElevatedButton(
                  onPressed: plusBtnAction,
                  child: const Text(
                    "+",
                    style: TextStyle(
                      fontSize: 26,
                      color: Colors.white,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    primary: Colors.black,
                    shape: const CircleBorder(),
                    padding: const EdgeInsets.all(10),
                  ),
                ),
              )
            ],
          ),
          const Divider(),
        ],
      ),
    );
  }
}

class EvidenceImageView extends StatefulWidget {
  final String shipmentId;
  final String orderId;
  final String locCode;
  final String id_order_entry;

  EvidenceImageView(
      {required this.id_order_entry,
      required this.locCode,
      required this.orderId,
      required this.shipmentId});

  @override
  State<EvidenceImageView> createState() => _EvidenceImageViewState();
}

class _EvidenceImageViewState extends State<EvidenceImageView> {
  ImageClass? images;
  int imagesCount = 2;

  @override
  void initState() {
    // getData();
    super.initState();
  }

  getData() async {
    var res = await ShipmentService().orderImageload(
        widget.shipmentId, widget.locCode, widget.id_order_entry);
    setState(() {
      images = res;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column (
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              AppLocalizations.of(context)!.translate('evidence_images'),
              style: const TextStyle(
                  fontSize: 16,
                  color: Colors.black,
                  fontWeight: FontWeight.bold),
            ),
            const SizedBox(
              width: 15,
            ),
            InkWell(
              child: const Icon(Icons.add_a_photo_outlined),
              onTap: () {
                setState(() {
                  imagesCount += 1;
                });
              },
            )
          ],
        ),
        const SizedBox(
          height: 20,
        ),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: List.generate(
              imagesCount,
              (index) => ImageItem(
                shipmentId: widget.shipmentId,
                orderId: widget.orderId,
                locCode: widget.locCode,
                id_order_entry: widget.id_order_entry,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class ImageItem extends StatefulWidget {
  final String shipmentId;
  final String orderId;
  final String locCode;
  final String id_order_entry;

  ImageItem(
      {required this.id_order_entry,
      required this.locCode,
      required this.orderId,
      required this.shipmentId});

  @override
  State<ImageItem> createState() => _ImageItem();
}

class _ImageItem extends State<ImageItem> {
  XFile? _image;
  ImagePicker picker = ImagePicker();

  void _showPicker(context) {
    showModalBottomSheet(
        context: context,
        builder: (BuildContext bc) {
          return SafeArea(
            child: Wrap(
              children: <Widget>[
                ListTile(
                    leading: const Icon(Icons.photo_library),
                    title: Text(AppLocalizations.of(context)!
                        .translate('photo_library')),
                    onTap: () {
                      _imgFromGallery();
                      Navigator.of(context).pop();
                    }),
                ListTile(
                  leading: const Icon(Icons.photo_camera),
                  title:
                      Text(AppLocalizations.of(context)!.translate('camera')),
                  onTap: () {
                    _imgFromCamera();
                    Navigator.of(context).pop();
                  },
                ),
              ],
            ),
          );
        });
  }

  _imgFromCamera() async {
    XFile? image =
        await picker.pickImage(source: ImageSource.camera, imageQuality: 50);

    setState(() {
      _image = image;
    });
    uploadImage();
  }

  _imgFromGallery() async {
    XFile? image =
        await picker.pickImage(source: ImageSource.gallery, imageQuality: 50);

    setState(() {
      _image = image;
    });
    uploadImage();
  }

  uploadImage() async {
    var res = await ShipmentService().orderImageUpload(widget.shipmentId,
        widget.orderId, _image!, widget.locCode, widget.id_order_entry);
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: AlignmentDirectional.topEnd,
      children: [
        Container(
          margin: const EdgeInsets.only(top: 13.0, right: 8.0),
          decoration: BoxDecoration(
            border: Border.all(),
          ),
          child: GestureDetector(
            onTap: () {
              _showPicker(context);
            },
            child: _image == null
                ? const Padding(
                    padding: EdgeInsets.all(15),
                    child: Image(
                      image: AssetImage('assets/camera.png'),
                      width: 70,
                      height: 70,
                    ),
                  )
                : Image.file(
                    File(_image!.path),
                    width: 100,
                    height: 100,
                  ),
          ),
        ),
        if (_image != null) ...[
          Positioned(
            right: 0.0,
            child: GestureDetector(
              onTap: () {
                setState(() {
                  _image = null;
                });
              },
              child: const Align(
                alignment: Alignment.topRight,
                child: CircleAvatar(
                  radius: 14.0,
                  backgroundColor: Colors.grey,
                  child: Icon(Icons.close, color: Colors.black),
                ),
              ),
            ),
          ),
        ]
      ],
    );
  }
}
