import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shopease/constants/colors.dart';
import 'package:toastification/toastification.dart';
import 'package:image_cropper/image_cropper.dart';

class AppChangeNotifier extends ChangeNotifier {
  // -- PASSWORD TOGGLE
  bool _obscureText = true;
  bool get obscureText => _obscureText;

  void passwordToggle() {
    _obscureText = !_obscureText;
    notifyListeners();
  }

  // -- BUTTON LOADER
  bool _isLoading = false;
  bool get isLoading => _isLoading;
  setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  bool _isGLoading = false;
  bool get isGLoading => _isGLoading;
  setGLoading(bool value) {
    _isGLoading = value;
    notifyListeners();
  }

  final Set<String> _favourites =
      {}; // Store product IDs in a set for efficient membership testing

  Set<String> get favourites => _favourites;

  // Function to toggle the isFav status of a product
  void toggleFavourite(String productId) {
    if (_favourites.contains(productId)) {
      _favourites.remove(productId);
    } else {
      _favourites.add(productId);
    }
    notifyListeners(); // Notify listeners after the status changes
  }

  // Function to check if a product is a favorite
  bool isFavourite(String productId) {
    return _favourites.contains(productId);
  }

  // Add new address label
  final List _dropDownOptions = ["Home", "Office", "others"];
  String _selectedVal = "Home";

  String get getSeletedVal => _selectedVal;
  List get getOptions => _dropDownOptions;

  void setValue(var value) {
    _selectedVal = value;
    notifyListeners();
  }

  void updateSearchResults(value){
    notifyListeners();

  }

// -- SELECT PROFILE PIC METHOD

  File? _image;
  File? get image => _image;
  double _uploadProgress = 0.0; // Add upload progress variable
  double get uploadProgress => _uploadProgress; 

  var picker = ImagePicker();

// -- CHOOSE IMAGE FROM GALLERY
  Future pickImageFromGallery(BuildContext context) async {
    Navigator.pop(context);
    var pickedImage = await picker.pickImage(source: ImageSource.gallery);

    if (pickedImage != null) {
       final croppedImage = await ImageCropper().cropImage(
        sourcePath: pickedImage.path,
        aspectRatio: const CropAspectRatio(ratioX: 1.0, ratioY: 1.0),
        compressQuality: 100,
        maxWidth: 700,
        maxHeight: 700,
        uiSettings: [
          AndroidUiSettings(
          toolbarTitle: 'Crop Image',
          toolbarColor: Colors.white,
          statusBarColor: Colors.black,
          toolbarWidgetColor: Colors.black,
          activeControlsWidgetColor: AppColors.primaryColor,
          // cropFrameColor: Colors.black,
          // cropGridColor: Colors.black,
          backgroundColor: Colors.black,
          // dimmedLayerColor: Colors.black,
          initAspectRatio: CropAspectRatioPreset.original,
          lockAspectRatio: false,
        ),
        ],

        
      );

      if(croppedImage!.path.isNotEmpty){
        _image = File(croppedImage.path);
        uploadImage(context);
        notifyListeners();
      }





      // _image = File(pickedImage.path);
      // await uploadImage(context);
      // notifyListeners();
    }
  }

// -- TAKE IMAGE FROM CAMERA
  Future takePicture(BuildContext context) async {
    Navigator.pop(context);
    var pickedImage = await picker.pickImage(source: ImageSource.camera);
    if (pickedImage != null) {
      
       final croppedImage = await ImageCropper().cropImage(
        sourcePath: pickedImage.path,
        aspectRatio: const CropAspectRatio(ratioX: 1.0, ratioY: 1.0),
        compressQuality: 100,
        maxWidth: 700,
        maxHeight: 700,
        uiSettings: [
          AndroidUiSettings(
          toolbarTitle: 'Crop Image',
          toolbarColor: Colors.white,
          statusBarColor: Colors.black,
          toolbarWidgetColor: Colors.black,
          activeControlsWidgetColor: AppColors.primaryColor,
          // cropFrameColor: Colors.black,
          // cropGridColor: Colors.black,
          backgroundColor: Colors.black,
          // dimmedLayerColor: Colors.black,
          initAspectRatio: CropAspectRatioPreset.original,
          lockAspectRatio: false,
        ),
        ],

        
      );

      if(croppedImage!.path.isNotEmpty){
        _image = File(croppedImage.path);
        uploadImage(context);
        notifyListeners();
      }



    }
  }

  // -- UPLOAD IMAGE FUNCTION
  Future uploadImage(BuildContext context) async {
    String imageName = DateTime.now().millisecondsSinceEpoch.toString();
    String folderName = "/profile_pic/";
    String fileExtension = _image!.path.split(".").last;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: Colors.white,
        duration: const Duration(days: 1),
        content: Row(
          children: [
            SizedBox.square(
              dimension: 25.r,
              child: const CircularProgressIndicator(
              
              ),
            ),
            
            10.horizontalSpace,
            const Text("Uploading image",style: TextStyle(color: Colors.black),)
          ],
        ) 
      )
    );
   
    FirebaseFirestore firestoreService = FirebaseFirestore.instance;
    FirebaseAuth auth = FirebaseAuth.instance;
    Reference storageRef = FirebaseStorage.instance.ref("$folderName/$imageName.$fileExtension");
    UploadTask uploadTask = storageRef.putFile(_image!.absolute);

      uploadTask.snapshotEvents.listen((TaskSnapshot snapshot) {
      double progress = snapshot.bytesTransferred / snapshot.totalBytes.toDouble();
      _uploadProgress = progress;
      notifyListeners(); // Notify listeners of progress change
    });

    

    await uploadTask.whenComplete(() async {
      Toastification toast = Toastification();

      var imgUrl = await storageRef.getDownloadURL();



      ScaffoldMessenger.of(context).hideCurrentSnackBar();

      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Image uploaded",style: TextStyle(color: Colors.black),),backgroundColor: Colors.white,));
      _uploadProgress = 0.0;
      notifyListeners();

      await firestoreService
      .collection('users')
      .doc(auth.currentUser!.uid)
      .update({
        'imageUrl' : imgUrl
      });

      
    
    });
  }
}
