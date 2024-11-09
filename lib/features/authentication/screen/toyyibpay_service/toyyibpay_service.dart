import 'dart:convert';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:logger/logger.dart';
import 'package:http/http.dart' as http;
import 'package:swiftpark_new/features/personalization/controllers/user_controller.dart';

class ToyyibPayService {
  static const String _baseUrl = 'https://dev.toyyibpay.com/';
  static const String _apiKey =
      'b9tbrvq3-8bw7-rr22-mubk-bvd8soff8as8'; // Replace with your API key
  static const String _categoryId = 'k4s5y54n'; // Replace with your category ID
  final controller = UserController.instance;

  // Initialize logger
  final Logger logger = Logger();

  /// Creates a bill on ToyyibPay and returns the payment URL.
  Future<String?> createBill({
    required String billName,
    required String description,
    required double amount,
    required String customerName,
    required String customerEmail,
    required String customerPhone,
    required String returnUrl, // Pass your actual return URL
    String? callbackUrl, // Optional callback URL, if you need one
  }) async {
    // Construct the URL for the API endpoint
    final url = Uri.parse('${_baseUrl}index.php/api/createBill');

    // Convert amount to cents for ToyyibPay
    final billAmount = (amount * 100).toStringAsFixed(0);

    // Create the body for the POST request
    final body = {
      'userSecretKey': _apiKey,
      'categoryCode': _categoryId,
      'billName': billName,
      'billDescription': description,
      'billPriceSetting': '1', // '1' for fixed price
      'billPayorInfo': '1', // '1' to collect payor info
      'billAmount': billAmount,
      'billReturnUrl': returnUrl, // Redirect URL after payment
      'billCallbackUrl':
          callbackUrl ?? '', // Optional: Callback URL for backend processing
      'billExternalReferenceNo':
          'SWIFTPARK_${DateTime.now().millisecondsSinceEpoch}',
      'billTo': customerName,
      'billEmail': customerEmail,
      'billPhone': customerPhone,
    };

    // Log the request body
    logger.d("Request body for ToyyibPay API: $body");

    try {
      // Sending the POST request to ToyyibPay
      logger.i("Sending POST request to ToyyibPay...");
      final response = await http.post(url,
          headers: {'Content-Type': 'application/x-www-form-urlencoded'},
          body: body);

      // Log the status code and the response body
      logger.d("Response status code: ${response.statusCode}");
      logger.d("Response body: ${response.body}");

      // Parse and handle the response
      if (response.statusCode == 200) {
        final data = json.decode(response.body);

        // Log parsed data for inspection
        logger.d("Parsed response data: $data");

        if (data != null && data is List && data.isNotEmpty) {
          // Successful creation of bill
          logger.i("Successfully created bill with data: ${data[0]}");

          // Generate payment link
          final paymentLink = '$_baseUrl${data[0]['BillCode']}';
          logger.i("Generated payment link: $paymentLink");

          return paymentLink;
        } else {
          // Handle case where response data is empty
          logger
              .e("Error: No valid data received from ToyyibPay API response.");
        }
      } else {
        // Handle unsuccessful status codes
        logger.e("Failed to create bill. Status code: ${response.statusCode}");
        logger.e("Response body on error: ${response.body}");
      }
    } catch (e) {
      // Log any exceptions that occur during the request
      logger.e("Exception occurred while creating bill: $e");
    }

    // Log the return of a null value in case of failure
    logger.w("Returning null, failed to create payment link.");
    return null;
  }

  /// Updates the sessionStage in Firestore to 'paid' after successful payment
  Future<void> updateSessionStageToPaid() async {
    try {
      final userId = controller.user.value.id;
      await FirebaseFirestore.instance
          .collection('Users')
          .doc(userId)
          .update({'SessionStage': 'paid'});

      logger.i("Successfully updated sessionStage to 'paid' in Firestore.");
    } catch (e) {
      logger.e("Failed to update sessionStage to 'paid': $e");
    }
  }
}
