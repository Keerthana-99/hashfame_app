import 'package:get/get.dart';
import 'package:hashfame_app/PostView/model/singlepost_model.dart';
import 'package:hashfame_app/api_service/postview_api.dart';

class SinglepostController extends GetxController {
  // Observable for holding the selected post details
  var postDetails = <PostviewModel>[].obs;

  // Example method to call the API
Future<List<dynamic>?> fetchPostDetails(String idHash) async {
  try {

    var response = await PostviewApi.viewPostDetails(idHash);

    if (response != null) {
      postDetails.value = response; // Assign the fetched data
      return postDetails;
    } else {
      return null;
    }
  } catch (e) {
    return null;
  }
}

}
