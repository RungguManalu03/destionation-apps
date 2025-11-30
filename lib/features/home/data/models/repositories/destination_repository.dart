import 'package:apps/features/home/data/models/destination_model.dart';
import 'package:apps/services/api_service.dart';

class DestinationRepository {
  Future<List<DestinationModel>> getAllDestinations() async {
    try {
      final response = await ApiService.getDestinations();
      return response.map((json) => DestinationModel.fromJson(json)).toList();
    } catch (e) {
      print('Error in repository: $e');
      return [];
    }
  }

  Future<DestinationModel?> getDestinationById(int id) async {
    try {
      final response = await ApiService.getDestinationById(id);
      if (response != null) {
        return DestinationModel.fromJson(response);
      }
      return null;
    } catch (e) {
      print('Error in repository: $e');
      return null;
    }
  }
}
