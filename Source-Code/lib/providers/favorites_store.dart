import 'dart:convert';

import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/support_listing.dart';

/// Shared favourites store synchronized across the app via SharedPreferences.
class FavoritesStore extends ChangeNotifier {
  FavoritesStore._();

  static final FavoritesStore instance = FavoritesStore._();
  static const String _storageKey = 'specialpro_saved_places';

  final Map<String, SupportListing> _items = {};
  bool _initialized = false;

  List<SupportListing> get items => List.unmodifiable(_items.values);
  int get count => _items.length;

  bool isFavorite(String id) => _items.containsKey(id);

  Future<void> load() async {
    if (_initialized) return;
    _initialized = true;

    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_storageKey);
    if (raw == null) return;

    try {
      final decoded = jsonDecode(raw) as List<dynamic>;
      _items.clear();
      for (final entry in decoded) {
        final map = entry as Map<String, dynamic>;
        final listing = SupportListing(
          id: map['id'] as String,
          name: map['name'] as String,
          category: map['category'] as String,
          description: map['description'] as String,
          address: map['address'] as String,
          distance: map['distance'] as String,
          hours: map['hours'] as String,
          phone: map['phone'] as String,
          email: map['email'] as String?,
          website: map['website'] as String?,
          rating: map['rating'] as String,
          highlights: List<String>.from(map['highlights'] ?? const []),
          facilities: List<String>.from(map['facilities'] ?? const []),
        );
        _items[listing.id] = listing;
      }
      notifyListeners();
    } catch (_) {
      // Ignore malformed stored entries.
    }
  }

  Future<void> toggle(SupportListing listing) async {
    if (_items.containsKey(listing.id)) {
      _items.remove(listing.id);
    } else {
      _items[listing.id] = listing;
    }
    notifyListeners();
    await _persist();
  }

  Future<void> remove(String id) async {
    if (!_items.containsKey(id)) return;
    _items.remove(id);
    notifyListeners();
    await _persist();
  }

  Future<void> _persist() async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = jsonEncode([
      for (final item in _items.values)
        {
          'id': item.id,
          'name': item.name,
          'category': item.category,
          'description': item.description,
          'address': item.address,
          'distance': item.distance,
          'hours': item.hours,
          'phone': item.phone,
          'email': item.email,
          'website': item.website,
          'rating': item.rating,
          'highlights': item.highlights,
          'facilities': item.facilities,
        },
    ]);
    await prefs.setString(_storageKey, encoded);
  }
}
