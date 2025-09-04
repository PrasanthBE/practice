import 'package:google_maps_flutter/google_maps_flutter.dart';
//import 'package:practice/application.dart';
import 'package:practice/models/api_result_model.dart';
import 'package:practice/api/api.dart';

class MapRepository {
  Future<APIResultModel> getRouteCoordinates(LatLng l1, LatLng l2) {
    return API.getRouteCoordinates({
      'origin': '${l1.latitude},${l1.longitude}',
      'destination': '${l2.latitude},${l2.longitude}',
      'key': Application.GOOGLE_MAPS_API_KEY,
    });
  }
}
