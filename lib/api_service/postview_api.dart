// Package imports:
import 'dart:convert';

import 'package:get/get.dart';
import 'package:hashfame_app/PostView/controller/singlepost_controller.dart';
import 'package:hashfame_app/PostView/model/singlepost_model.dart';
import 'package:hashfame_app/api_service/get_request.dart';

class PostviewApi extends GetxService {
  // Define your API methods here
  static Future<List<PostviewModel>> viewPostDetails(String postParams) async {
    List<PostviewModel> postDetailsView = [];
    try {
      var response = await getRequest(
        url: 'https://staging1.hashfame.com/api/v1/interview.mplist?id_hash=$postParams',
      );

      if (response != null && response.body != null) {
        final responseBody = response.body;
        
        // Decode the response body into a Map
        Map<String, dynamic> data = json.decode(responseBody);

        final controller = Get.find<SinglepostController>();

        if (data['web_marketplace_requests'] != null) {
          List<dynamic> rawList = data['web_marketplace_requests'].value;

          // Parse the JSON list into PostviewModel objects
          postDetailsView = rawList.map((item) {
            return PostviewModel.fromJson(item as Map<String, dynamic>);
          }).toList();

          // Update the controller's observable list
          controller.postDetails.value = postDetailsView;
        } else {
          // Handle the case where no marketplace requests are found
        }
      } else {
        // Handle the case where the response or body is null.
      }
    } catch (error) {
      // Handle errors appropriately
    }

    return postDetailsView;
  }
}
