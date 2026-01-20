import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';
import '../data/models/listing_model.dart';
import '../data/models/category_model.dart';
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

// Category providers
final categoriesProvider = FutureProvider<List<CategoryModel>>((ref) async {
  final repository = ref.watch(listingRepositoryProvider);
  return await repository.getCategories();
});

final selectedCategoryProvider = StateProvider<String?>((ref) => null);
final selectedCategoryIdProvider = StateProvider<String?>((ref) => null);
final searchRadiusProvider = StateProvider<double>((ref) => 50.0);

// Fetch listings by category ID
final categoryListingsProvider =
    FutureProvider.family<List<ListingModel>, String>((ref, categoryId) async {
      final repository = ref.watch(listingRepositoryProvider);
      return await repository.getListingsByCategory(categoryId);
    });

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

// Hot Deals Pagination
final hotDealsPageProvider = StateProvider<int>((ref) => 0);
final hotDealsLimitProvider = StateProvider<int>((ref) => 10);

final hotDealsProvider = FutureProvider<List<ListingModel>>((ref) async {
  final repository = ref.watch(listingRepositoryProvider);
  final categoryId = ref.watch(selectedCategoryIdProvider);
  final categorySlug = ref.watch(selectedCategoryProvider);
  final page = ref.watch(hotDealsPageProvider);
  final limit = ref.watch(hotDealsLimitProvider);

  // If a category ID is selected, use getListingsByCategory
  if (categoryId != null) {
    return await repository.getListingsByCategory(
      categoryId,
      limit: limit,
      offset: page * limit,
    );
  }

  // Otherwise, get all listings (for "All" category)
  return await repository.getAllListings(
    category: categorySlug,
    limit: limit,
    offset: page * limit,
  );
});

// Search providers
final searchQueryProvider = StateProvider<String>((ref) => '');

final searchResultsProvider = FutureProvider<List<ListingModel>>((ref) async {
  final query = ref.watch(searchQueryProvider);

  // If no search query, return empty list
  if (query.trim().isEmpty) {
    return [];
  }

  final location = await ref.watch(currentLocationProvider.future);
  if (location == null) {
    return [];
  }

  final repository = ref.watch(listingRepositoryProvider);
  final categorySlug = ref.watch(selectedCategoryProvider);
  final radius = ref.watch(searchRadiusProvider);

  // Use searchListings with location for search results
  return await repository.searchListings(
    latitude: location.latitude,
    longitude: location.longitude,
    radiusKm: radius,
    category: categorySlug,
    search: query, // Pass the search text to API
  );
});
