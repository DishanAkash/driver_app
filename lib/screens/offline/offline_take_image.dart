import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:e_driver/screens/bottom_tab_bar.dart';
import 'package:e_driver/screens/offline/offline.screen.dart';
import 'package:e_driver/settings/constants.dart';
import 'package:e_driver/widgets/sql_helper.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../../services/localization_service.dart';
import '../../shared_widgets/rectangular_button.dart';

class ImageItem extends StatefulWidget {
  final String shipmentId;

  //final String orderId;
  final String locCode;

  //final String id_order_entry;

  ImageItem({required this.locCode, required this.shipmentId});

  @override
  State<ImageItem> createState() => _ImageItem();
}

class _ImageItem extends State<ImageItem> {
  XFile? _image;
  XFile? _imageSignature;
  ImagePicker picker = ImagePicker();
  String _picture = '';

  String _signature='';

  Future<void> _updateItem(String id, String picture) async {
    await SQLHelper.updatePicture(id, picture);
    // ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
    //   content: Text('Successfully Update!'),
    // ));
  }
  Future<void> _updateItemWithSignature(String id, String picture) async {
    await SQLHelper.updateSignature(id, picture);
    // ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
    //   content: Text('Successfully Update!'),
    // ));
  }

  Future<void> _updateItemLocOutTime(String id) async {
    await SQLHelper.updateLocationOutTime(
        id);
    // ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
    //   content: Text('Successfully Update!'),
    // ));
  }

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

  void _showPickerSignature(context) {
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
                      _imgSignatureFromGallery();
                      Navigator.of(context).pop();
                    }),
                ListTile(
                  leading: const Icon(Icons.photo_camera),
                  title:
                  Text(AppLocalizations.of(context)!.translate('camera')),
                  onTap: () {
                    _imgSignatureFromCamera();
                    Navigator.of(context).pop();
                  },
                ),
              ],
            ),
          );
        });
  }
  void _imgFromCamera() async {
    final picker = ImagePicker();
    XFile? image =
        await picker.pickImage(source: ImageSource.camera, imageQuality: 20);

    if (image != null) {
      setState(() {
        _image = image;
      });

      // Read the image file as bytes
      List<int> bytes = await File(image.path).readAsBytes();

      // Encode the bytes as base64
      String base64Image = base64Encode(bytes);
      print(base64Image);

      _picture = base64Image;
    }
  }

  _imgFromGallery() async {
    final picker = ImagePicker();
    XFile? image =
        await picker.pickImage(source: ImageSource.gallery, imageQuality: 20);

    if (image != null) {
      setState(() {
        _image = image;
      });

      // Read the image file as bytes
      List<int> bytes = await File(image.path).readAsBytes();

      // Encode the bytes as base64
      String base64Image = base64Encode(bytes);
      print(base64Image);

      _picture = base64Image;
    }
  }



  void _imgSignatureFromCamera() async {
    final picker = ImagePicker();
    XFile? imageSignature =
    await picker.pickImage(source: ImageSource.camera, imageQuality: 20);

    if (imageSignature != null) {
      setState(() {
        _imageSignature = imageSignature;
      });

      // Read the image file as bytes
      List<int> bytes = await File(imageSignature.path).readAsBytes();

      // Encode the bytes as base64
      String base64Image = base64Encode(bytes);
      print(base64Image);

      _signature = base64Image;
    }
  }

  _imgSignatureFromGallery() async {
    final picker = ImagePicker();
    XFile? imageSignature =
    await picker.pickImage(source: ImageSource.gallery, imageQuality: 20);

    if (imageSignature != null) {
      setState(() {
        _imageSignature = imageSignature;
      });

      // Read the image file as bytes
      List<int> bytes = await File(imageSignature.path).readAsBytes();

      // Encode the bytes as base64
      String base64Image = base64Encode(bytes);
      print(base64Image);

      _signature = base64Image;
    }
  }

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    return Scaffold(
        appBar: AppBar(
          title: const Text("Item Details Description"),
          backgroundColor: offlineColor,
        ),
        body: Padding(
            padding: const EdgeInsets.only(left: 0),
            child: Column(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  //alignment: AlignmentDirectional.topEnd,
                  children: [
                    const SizedBox(height: 20,),
                    Text(
                      AppLocalizations.of(context)!.translate('evidence_images'),
                      style: const TextStyle(
                          fontSize: 16,
                          color: Colors.black,
                          fontWeight: FontWeight.bold),
                    ),
                   const  SizedBox(height: 20,),
                    if (_image != null) ...[
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            _image = null;
                          });
                        },
                        child: const Padding(
                          padding: EdgeInsets.only(left: 90, top: 20),
                          // alignment: Alignment.topCenter,
                          child: CircleAvatar(
                            radius: 14.0,
                            backgroundColor: Colors.grey,
                            child: Icon(Icons.close, color: Colors.black),
                          ),
                        ),
                      ),
                    ],
                    Container(
                      margin: const EdgeInsets.only(top: 1.0, right: 8.0),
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

                    // Signature...............................................................
                    const SizedBox(height: 20,),
                    if (_imageSignature != null) ...[
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            _imageSignature = null;
                          });
                        },
                        child: const Padding(
                          padding: EdgeInsets.only(left: 90, top: 20),
                          // alignment: Alignment.topCenter,
                          child: CircleAvatar(
                            radius: 14.0,
                            backgroundColor: Colors.grey,
                            child: Icon(Icons.close, color: Colors.black),
                          ),
                        ),
                      ),
                      // Positioned(
                      //   right: 0.0,
                      //   child:
                      // ),
                    ],
                    Container(
                      margin: const EdgeInsets.only(top: 1.0, right: 8.0),
                      decoration: BoxDecoration(
                        border: Border.all(),
                      ),
                      child: GestureDetector(
                        onTap: () {
                          _showPickerSignature(context);
                        },
                        child: _imageSignature == null
                            ? const Padding(
                                padding: EdgeInsets.all(15),
                                child: Image(
                                  image: AssetImage('assets/camera.png'),
                                  width: 70,
                                  height: 70,
                                ),
                              )
                            : Image.file(
                                File(_imageSignature!.path),
                                width: 100,
                                height: 100,
                              ),
                      ),
                    ),
                  ],
                ),
                SizedBox(
                  height: 25,
                ),
                Center(
                  child: RectangularButton(
                    text: "Location Out",
                    buttonSize: Size(width - 140, 46),
                    fontSize: 16,
                    action: () async {

                      _updateItem(widget.locCode, _picture.toString());
                      _updateItemWithSignature(widget.locCode, _signature.toString());
                      _updateItemLocOutTime(widget.locCode);


                      Navigator.of(context).pop(true);

                      // Navigator.of(context).pushAndRemoveUntil(
                      //     MaterialPageRoute(
                      //         builder: (context) =>   Offline()),
                      //         (Route<dynamic> route) => false);
                    },
                    backgroundColor: Color(0xFF77BED2),
                    foregroundColor: Colors.white,
                  ),
                )
              ],
            )));
  }
}
