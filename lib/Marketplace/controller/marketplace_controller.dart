
import 'package:get/get.dart';
import 'package:hashfame_app/Marketplace/model/marketplace_model.dart';
import 'package:hashfame_app/api_service/marketplace_api.dart';

class MarketplaceController extends GetxController{
   var marketplaceList = <MarketplaceModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    fetchMarketplaceList();
  }

Future<List<dynamic>?> fetchMarketplaceList() async {
  try {
    Map<String, dynamic> postParams = {
      // Add any parameters if needed
    };

    var response = await MarketplaceApi.getmarketplaceList(postParams);

    if (response != null) {
      marketplaceList.value = response; // Assign the fetched data
      return marketplaceList;
    } else {
      return null;
    }
  } catch (e) {
    // Handle errors appropriately
    return null;
  }
}
}