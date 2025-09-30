import 'package:clot/core/app/recources/styles/app_color.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geocoding/geocoding.dart';

class MapScreen extends StatefulWidget {
  final LatLng? initialLatLng;

  const MapScreen({super.key, this.initialLatLng});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  GoogleMapController? mapController;
  LatLng? _selectedLatLng;
  String? _address;

  @override
  void initState() {
    super.initState();
    if (widget.initialLatLng != null) {
      _selectedLatLng = widget.initialLatLng;
      _getAddressFromLatLng(widget.initialLatLng!);
    } else {
      _getCurrentLocation();
    }
  }

  Future<void> _getCurrentLocation() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) return;

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }
    if (permission == LocationPermission.deniedForever ||
        permission == LocationPermission.denied) {
      return;
    }

    final position = await Geolocator.getCurrentPosition(
      // ignore: deprecated_member_use
      desiredAccuracy: LocationAccuracy.high,
    );

    final currentLatLng = LatLng(position.latitude, position.longitude);

    setState(() {
      _selectedLatLng = currentLatLng;
    });

    await _getAddressFromLatLng(currentLatLng);

    mapController?.animateCamera(
      CameraUpdate.newCameraPosition(
        CameraPosition(target: currentLatLng, zoom: 15),
      ),
    );
  }

  Future<void> _getAddressFromLatLng(LatLng latLng) async {
    final placemarks = await placemarkFromCoordinates(
      latLng.latitude,
      latLng.longitude,
    );
    if (placemarks.isNotEmpty) {
      final place = placemarks.first;
      setState(() {
        _address =
            "${place.street ?? ''}, ${place.subLocality ?? ''}, ${place.locality ?? ''}";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text(
          "choose_location".tr(),
          style: TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 24.sp,
            letterSpacing: 1,
          ),
        ),
        centerTitle: true,
      ),
      body: Stack(
        children: [
          GoogleMap(
            initialCameraPosition: CameraPosition(
              target: widget.initialLatLng ?? LatLng(41.2995, 69.2401),
              zoom: 14,
            ),
            onMapCreated: (controller) {
              mapController = controller;

              if (widget.initialLatLng != null) {
                controller.animateCamera(
                  CameraUpdate.newCameraPosition(
                    CameraPosition(target: widget.initialLatLng!, zoom: 15),
                  ),
                );
              }
            },
            onTap: widget.initialLatLng != null
                ? null
                : (latLng) {
                    setState(() {
                      _selectedLatLng = latLng;
                    });
                    _getAddressFromLatLng(latLng);
                  },
            markers: _selectedLatLng == null
                ? {}
                : {
                    Marker(
                      markerId: MarkerId("selected"),
                      position: _selectedLatLng!,
                    ),
                  },
            myLocationEnabled: widget.initialLatLng == null,
            myLocationButtonEnabled: widget.initialLatLng == null,
          ),

          if (_address != null)
            Positioned(
              bottom: 90.h,
              left: 20.w,
              right: 20.w,
              child: Card(
                child: Padding(
                  padding: EdgeInsets.all(15.sp),
                  child: Text(_address!, style: TextStyle(fontSize: 16.sp)),
                ),
              ),
            ),

          if (widget.initialLatLng == null)
            Positioned(
              bottom: 20.h,
              left: 0,
              right: 0,
              child: Center(
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.deepPurple,
                    foregroundColor: AppColors.mainWhite,
                    padding: EdgeInsets.symmetric(
                      horizontal: 24.w,
                      vertical: 14.h,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                  ),
                  onPressed: () {
                    if (_selectedLatLng != null && _address != null) {
                      Navigator.pop(context, {
                        'address': _address,
                        'latitude': _selectedLatLng!.latitude,
                        'longitude': _selectedLatLng!.longitude,
                      });
                    } else if (_selectedLatLng != null) {
                      Navigator.pop(context, {
                        'latitude': _selectedLatLng!.latitude,
                        'longitude': _selectedLatLng!.longitude,
                      });
                    } else {
                      Navigator.pop(context);
                    }
                  },
                  icon: Icon(Icons.check),
                  label: Text(
                    "confirm_location".tr(),
                    style: TextStyle(fontSize: 16.sp),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
