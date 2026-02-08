import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:http/http.dart' as http;
import 'package:lock_smith_car_service/core/constants/app_url.dart';
import 'package:lock_smith_car_service/presentation/controllers/common_controller/patch_controller.dart';
import 'package:uuid/uuid.dart';
import 'package:lock_smith_car_service/core/constants/app_colors.dart';
import 'package:lock_smith_car_service/presentation/widgets/custom_button.dart';
import 'package:lock_smith_car_service/routes/app_routes.dart';

// --- MODELS ---
class Prediction {
  final String? placeId;
  final String? description;
  Prediction({required this.placeId, required this.description});

  factory Prediction.fromJson(Map<String, dynamic> json) {
    return Prediction(
      placeId: json['place_id'] as String?,
      description: json['description'] as String?,
    );
  }
}

class PlaceDetails {
  final LatLng location;
  final String? formattedAddress;
  PlaceDetails({required this.location, this.formattedAddress});

  factory PlaceDetails.fromJson(Map<String, dynamic> json) {
    final geometry = json['geometry'] as Map<String, dynamic>?;
    final locationData = geometry?['location'] as Map<String, dynamic>?;
    if (locationData == null) throw const FormatException('Invalid location');
    return PlaceDetails(
      location: LatLng(
          (locationData['lat'] as num).toDouble(),
          (locationData['lng'] as num).toDouble()
      ),
      formattedAddress: json['formatted_address'] as String?,
    );
  }
}

// --- SERVICE ---
class GoogleMapsService {
  final String apiKey;
  static const String _baseUrl = 'https://maps.googleapis.com/maps/api/place';

  GoogleMapsService(this.apiKey);

  Future<List<Prediction>> getAutocomplete(String input, String sessionToken) async {
    // UPDATED: Removed 'components=country:bd' to allow global searching
    // Added 'language=en' for consistent global results
    final uri = Uri.parse(
        '$_baseUrl/autocomplete/json?input=$input&key=$apiKey&sessiontoken=$sessionToken&language=en');

    try {
      final response = await http.get(uri);
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return (data['predictions'] as List)
            .map((p) => Prediction.fromJson(p))
            .toList();
      }
    } catch (_) {}
    return [];
  }

  Future<PlaceDetails> getPlaceDetails(String placeId, String sessionToken) async {
    final uri = Uri.parse(
        '$_baseUrl/details/json?place_id=$placeId&key=$apiKey&sessiontoken=$sessionToken&fields=geometry,formatted_address');
    final response = await http.get(uri);
    final data = json.decode(response.body);
    return PlaceDetails.fromJson(data['result']);
  }
}

// --- UI SCREEN ---
class LocationScreen extends StatefulWidget {

  const LocationScreen({super.key});

  @override
  State<LocationScreen> createState() => _LocationScreenState();
}

class _LocationScreenState extends State<LocationScreen> {

  final locationController=Get.find<BasePatchController>();



  final TextEditingController _searchController = TextEditingController();
  GoogleMapController? _mapController;
  late GoogleMapsService _mapsService;

  LatLng _currentPosition = const LatLng(23.8103, 90.4125);
  List<Prediction> _predictions = [];
  String _sessionToken = const Uuid().v4();
  bool _isLoading = false;
  bool _isLocationSelected = false;
  Timer? _debounceTimer;

  @override
  void initState() {
    super.initState();
    _mapsService = GoogleMapsService(dotenv.env['GOOGLE_PLACES_API_KEY'] ?? '');
  }

  void _onSearchChanged(String value) {
    _debounceTimer?.cancel();

    if (_isLocationSelected) {
      setState(() => _isLocationSelected = false);
    }

    if (value.isEmpty) {
      setState(() { _predictions = []; _isLoading = false; });
      return;
    }
    if (value.length < 3) {
      setState(() => _predictions = []);
      return;
    }

    setState(() => _isLoading = true);
    _debounceTimer = Timer(const Duration(milliseconds: 500), () async {
      final results = await _mapsService.getAutocomplete(value, _sessionToken);
      if (mounted) {
        setState(() {
          _predictions = results;
          _isLoading = false;
        });
      }
    });
  }

  Future<void> _onPlaceSelected(Prediction prediction) async {
    FocusScope.of(context).unfocus();
    setState(() => _isLoading = true);

    final details = await _mapsService.getPlaceDetails(prediction.placeId!, _sessionToken);

    setState(() {
      _currentPosition = details.location;
      _searchController.text = prediction.description ?? '';
      _predictions = [];
      _isLoading = false;
      _isLocationSelected = true;
    });

    _mapController?.animateCamera(
      CameraUpdate.newLatLngZoom(_currentPosition, 16),
    );
  }

  void _confirmLocation() async{
    final locationData = {
      'latitude': _currentPosition.latitude,
      'longitude': _currentPosition.longitude,
      'address': _searchController.text,
    };


    /// submit the selected location of user

       bool result=await locationController.patchData(url: AppUrl.updateProfile, body: {"location":_searchController.text.trim()});


       if(result){
         Get.offAllNamed(AppRoutes.bottomNav);
       }






  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          _buildMap(),
          _buildBackButton(),
          _buildBottomPanel(),
        ],
      ),
    );
  }

  Widget _buildMap() {
    return Positioned.fill(
      child: GoogleMap(
        initialCameraPosition: CameraPosition(target: _currentPosition, zoom: 12),
        onMapCreated: (c) => _mapController = c,
        scrollGesturesEnabled: false,
        zoomGesturesEnabled: true,
        rotateGesturesEnabled: false,
        tiltGesturesEnabled: false,
        zoomControlsEnabled: false,
        myLocationButtonEnabled: false,
        markers: _isLocationSelected
            ? {
          Marker(
            markerId: const MarkerId('selected_location'),
            position: _currentPosition,
          )
        }
            : {},
      ),
    );
  }

  Widget _buildBackButton() {
    return Positioned(
      top: 45,
      left: 15,
      child: CircleAvatar(
        backgroundColor: Colors.white,

        child: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),
    );
  }

  Widget _buildBottomPanel() {
    return Align(
      alignment: Alignment.bottomCenter,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10, spreadRadius: 2)],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _searchController,
              onChanged: _onSearchChanged,
              decoration: InputDecoration(
                hintText: 'Search any location globally...',
                prefixIcon: const Icon(Icons.search, color: Colors.grey),
                suffixIcon: _searchController.text.isNotEmpty
                    ? IconButton(
                  icon: const Icon(Icons.cancel, color: Colors.grey, size: 20),
                  onPressed: () {
                    _searchController.clear();
                    setState(() {
                      _predictions = [];
                      _isLoading = false;
                      _isLocationSelected = false;
                    });
                  },
                )
                    : (_isLoading
                    ? const Padding(
                  padding: EdgeInsets.all(12.0),
                  child: SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
                )
                    : null),
                filled: true,
                fillColor: Colors.grey[100],
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),

            AnimatedSwitcher(
              duration: const Duration(milliseconds: 250),
              child: _predictions.isNotEmpty
                  ? ConstrainedBox(
                constraints: const BoxConstraints(maxHeight: 200),
                child: ListView.separated(
                  shrinkWrap: true,
                  padding: const EdgeInsets.only(top: 10),
                  itemCount: _predictions.length,
                  separatorBuilder: (_, __) => const Divider(height: 1),
                  itemBuilder: (context, i) => ListTile(
                    leading: const Icon(
                      Icons.location_on_outlined,
                      color: AppColors.red500,
                      size: 20,
                    ),
                    title: Text(
                      _predictions[i].description ?? '',
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontSize: 14),
                    ),
                    onTap: () => _onPlaceSelected(_predictions[i]),
                  ),
                ),
              )
                  : const SizedBox.shrink(),
            ),

            const SizedBox(height: 20),

            GetBuilder<BasePatchController>(builder: (controller){

              return   CustomButton(
                text: 'Confirm Location',
                isLoading: controller.isLoading,
                onPressed: (_isLocationSelected && !_isLoading)
                    ? _confirmLocation
                    : null,
              );

            }),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}