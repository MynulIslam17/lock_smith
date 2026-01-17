import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:http/http.dart' as http;
import 'package:uuid/uuid.dart';
import 'package:lock_smith_car_service/core/constants/app_colors.dart';
import 'package:lock_smith_car_service/presentation/widgets/custom_button.dart';
import '../../../gen/assets.gen.dart';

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
      location: LatLng((locationData['lat'] as num).toDouble(), (locationData['lng'] as num).toDouble()),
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
    final uri = Uri.parse('$_baseUrl/autocomplete/json?input=$input&key=$apiKey&sessiontoken=$sessionToken&components=country:bd');
    try {
      final response = await http.get(uri);
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return (data['predictions'] as List).map((p) => Prediction.fromJson(p)).toList();
      }
    } catch (_) {}
    return [];
  }

  Future<PlaceDetails> getPlaceDetails(String placeId, String sessionToken) async {
    final uri = Uri.parse('$_baseUrl/details/json?place_id=$placeId&key=$apiKey&sessiontoken=$sessionToken&fields=geometry,formatted_address');
    final response = await http.get(uri);
    final data = json.decode(response.body);
    return PlaceDetails.fromJson(data['result']);
  }

  Future<String> getAddressFromLatLng(LatLng pos) async {
    final uri = Uri.parse('https://maps.googleapis.com/maps/api/geocode/json?latlng=${pos.latitude},${pos.longitude}&key=$apiKey');
    final response = await http.get(uri);
    final data = json.decode(response.body);
    if (data['status'] == 'OK' && data['results'].isNotEmpty) {
      return data['results'][0]['formatted_address'];
    }
    return "Unknown Location";
  }
}

// --- UI SCREEN ---
class LocationScreen extends StatefulWidget {
  const LocationScreen({super.key});

  @override
  State<LocationScreen> createState() => _LocationScreenState();
}

class _LocationScreenState extends State<LocationScreen> {
  final TextEditingController _searchController = TextEditingController();
  GoogleMapController? _mapController;
  late GoogleMapsService _mapsService;

  LatLng _currentPosition = const LatLng(23.8103, 90.4125);
  List<Prediction> _predictions = [];
  String _sessionToken = const Uuid().v4();
  bool _isLoading = false;
  Timer? _debounceTimer;

  @override
  void initState() {
    super.initState();
    _mapsService = GoogleMapsService(dotenv.env['GOOGLE_PLACES_API_KEY'] ?? '');
  }

  void _onSearchChanged(String value) {
    _debounceTimer?.cancel();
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
        setState(() { _predictions = results; _isLoading = false; });
      }
    });
  }

  Future<void> _onPlaceSelected(Prediction prediction) async {
    FocusScope.of(context).unfocus(); // Close keyboard
    setState(() => _isLoading = true);
    final details = await _mapsService.getPlaceDetails(prediction.placeId!, _sessionToken);
    setState(() {
      _currentPosition = details.location;
      _searchController.text = prediction.description ?? '';
      _predictions = [];
      _isLoading = false;
    });
    _mapController?.animateCamera(CameraUpdate.newLatLngZoom(_currentPosition, 16));
  }

  void _confirmLocation() async {
    setState(() => _isLoading = true);
    String address = _searchController.text;
    if (address.isEmpty) {
      address = await _mapsService.getAddressFromLatLng(_currentPosition);
    }
    Navigator.pop(context, {
      'latitude': _currentPosition.latitude,
      'longitude': _currentPosition.longitude,
      'address': address,
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          _buildMap(),
          _buildMarker(),
          _buildBackButton(),
          _buildBottomPanel(),
        ],
      ),
    );
  }

  Widget _buildMap() {
    return Positioned.fill(
      child: GoogleMap(
        initialCameraPosition: CameraPosition(target: _currentPosition, zoom: 14),
        onMapCreated: (c) => _mapController = c,
        onCameraMove: (pos) => _currentPosition = pos.target,
        zoomControlsEnabled: false,
        myLocationButtonEnabled: false,
        padding: const EdgeInsets.only(bottom: 300),
      ),
    );
  }

  Widget _buildMarker() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.only(bottom: 35),
        child: SvgPicture.asset(Assets.icons.mark, height: 45),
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
                hintText: 'Search location...',
                prefixIcon: const Icon(Icons.search, color: Colors.grey),
                suffixIcon: _searchController.text.isNotEmpty
                    ? IconButton(
                  icon: const Icon(Icons.cancel, color: Colors.grey, size: 20),
                  onPressed: () {
                    _searchController.clear();
                    setState(() { _predictions = []; _isLoading = false; });
                  },
                )
                    : (_isLoading ? const Padding(
                  padding: EdgeInsets.all(12.0),
                  child: SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2)),
                ) : null),
                filled: true,
                fillColor: Colors.grey[100],
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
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
                    leading: const Icon(Icons.location_on_outlined, color: AppColors.red500, size: 20),
                    title: Text(_predictions[i].description ?? '', maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 14)),
                    onTap: () => _onPlaceSelected(_predictions[i]),
                  ),
                ),
              )
                  : const SizedBox.shrink(),
            ),
            const SizedBox(height: 20),
            CustomButton(
              text: 'Confirm Location',
              onPressed: _isLoading ? null : _confirmLocation,
            ),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}