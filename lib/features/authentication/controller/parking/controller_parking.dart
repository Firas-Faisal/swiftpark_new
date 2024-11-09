import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

class ParkingController extends GetxController {
  var isLoading = true.obs;
  var parkingData = <String, String>{
    'P1': 'Free',
    'P2': 'Free',
    'P3': 'Free',
    'P4': 'Free',
  }.obs;

  final FirebaseFirestore firestore = FirebaseFirestore.instance;
  final CollectionReference parkingCollection =
      FirebaseFirestore.instance.collection('parking');

  @override
  void onInit() {
    super.onInit();
    _listenToParkingData(); // Start listening to real-time updates
  }

  // Method to set up a real-time listener for the parking data
  void _listenToParkingData() {
    isLoading.value = true;

    parkingCollection.doc('sensor_data').snapshots().listen(
      (snapshot) {
        if (snapshot.exists) {
          final data = snapshot.data() as Map<String, dynamic>;

          // Update the observable parking data map
          parkingData.value = data.map(
            (key, value) => MapEntry(key.toString(), value.toString()),
          );

          if (kDebugMode) {
            print("Real-time data update: $parkingData");
          }
        } else {
          if (kDebugMode) {
            print("No real-time data available");
          }
        }

        isLoading.value = false;
      },
      onError: (error) {
        if (kDebugMode) {
          print("Error listening to real-time data: $error");
        }
        isLoading.value = false;
      },
    );
  }
}
