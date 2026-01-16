import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';
import '../data/models/listing_model.dart';
import '../data/repositories/listing_repository.dart';

final listingRepositoryProvider = Provider((ref) => ListingRepository());

final currentLocationProvider = FutureProvider<Position?>((ref) async {
  try {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return null;
    }

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return null;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      return null;
    }

    return await Geolocator.getCurrentPosition();
  } catch (e) {
    return null;
  }
});

final selectedCategoryProvider = StateProvider<String?>((ref) => null);
final searchRadiusProvider = StateProvider<double>((ref) => 50.0);

final listingsProvider = FutureProvider<List<ListingModel>>((ref) async {
  final location = await ref.watch(currentLocationProvider.future);
  final category = ref.watch(selectedCategoryProvider);
  final radius = ref.watch(searchRadiusProvider);

  if (location == null) {
    return [];
  }

  final repository = ref.watch(listingRepositoryProvider);
  return await repository.searchListings(
    latitude: location.latitude,
    longitude: location.longitude,
    radiusKm: radius,
    category: category,
  );
});

final myListingsProvider = FutureProvider<List<ListingModel>>((ref) async {
  final repository = ref.watch(listingRepositoryProvider);
  return await repository.getMyListings();
});
