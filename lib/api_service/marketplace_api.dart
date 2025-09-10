// Package imports:
import 'dart:convert';

import 'package:get/get.dart';
import 'package:hashfame_app/Marketplace/model/marketplace_model.dart';
import 'package:hashfame_app/api_service/get_request.dart';
import 'package:hashfame_app/Marketplace/controller/marketplace_controller.dart';

class MarketplaceApi extends GetxService {
  // Define your API methods here
  static Future<List<MarketplaceModel>> getmarketplaceList(Map<String, dynamic> postParams) async {
    List<MarketplaceModel> marketplacedata = [];
    try {
      var response = await getRequest(
        url: 'https://staging1.hashfame.com/api/v1/interview.mplist?page=1',
      );

      if (response != null && response.body != null) {
        final responseBody = response.body;
        
        // Decode the response body into a Map
        Map<String, dynamic> data = json.decode(responseBody);

        final controller = Get.find<MarketplaceController>();

        if (data['marketplace_requests'] != null) {
          List<dynamic> rawList = data['marketplace_requests'];

          // Parse the JSON list into MarketplaceModel objects
          marketplacedata = rawList.map((item) {
            return MarketplaceModel.fromJson(item as Map<String, dynamic>);
          }).toList();

          // Update the controller's observable list
          controller.marketplaceList.value = marketplacedata;
        } else {
          // Handle the case where no marketplace requests are found
        }
      } else {
       // Handle the case where the response or body is null
      }
    } catch (error) {
      // Handle errors appropriately
    }

    return marketplacedata;
  }
}
