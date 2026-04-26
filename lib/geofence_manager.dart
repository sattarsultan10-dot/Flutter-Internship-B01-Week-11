import 'package:geofence_service/geofence_service.dart';
import 'package:maps_location_services/db_helper.dart';
import 'package:maps_location_services/notification_service.dart';

class GeofenceManager {
  final GeofenceService _service = GeofenceService.instance;
  void init() async {
    _service.setup(
      interval: 5000,
      accuracy: 100,
    ); // Check location in every 5 seconds and accuracy upto 100 meters.
    _service.addGeofenceStatusChangeListener(
      _onEvent,
    ); //Whenever something happens call changelistener.
  }

  void start() {
    // defining the areas
    List<Geofence> geofence = [
      Geofence(
        id: 'home',
        latitude: 33.6844,
        longitude: 73.0479,
        radius: [GeofenceRadius(id: 'home', length: 10)],
      ),
    ]; // list of tracking areas.
    _service.start(geofence); // start tracking.
  }

  Future<void> _onEvent(
    Geofence geofence,
    GeofenceRadius radius,
    GeofenceStatus status,
    Location location,
  ) async {
    if (status == GeofenceStatus.ENTER) {
      await NotificationService.show("Entered", geofence.id);
      await DbHelper.insert(location.latitude!, location.longitude!, "Enter");
    } else if (status == GeofenceStatus.EXIT) {
      await NotificationService.show("Exit", geofence.id);
      await DbHelper.insert(location.latitude!, location.longitude!, "Exit");
    }
  }
}
