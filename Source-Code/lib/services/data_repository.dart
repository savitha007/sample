import '../models/support_listing.dart';

/// Abstraction layer prepared for future Firebase (Firestore) integration.
///
/// No credentials are included and no live backend is assumed.
/// Until Firebase is configured, [LocalDemoDataRepository] keeps all
/// demo data working locally.
abstract class DataRepository {
  bool get isLiveBackendConfigured;
  String get backendLabel;

  Future<List<SupportListing>> fetchListings();
  Future<void> saveListing(SupportListing listing);
  Future<void> deleteListing(String id);
}

class LocalDemoDataRepository implements DataRepository {
  LocalDemoDataRepository({List<SupportListing>? initialListings})
      : _listings = List<SupportListing>.from(
          initialListings ?? _defaultListings,
        );

  final List<SupportListing> _listings;

  static const List<SupportListing> _defaultListings = [
    SupportListing(
      id: 'adm1',
      name: 'BrightSteps Therapy Centre',
      category: 'Therapy Centres',
      description: 'Speech, occupational, and sensory integration therapy.',
      address: '214 Maple Street, Downtown',
      distance: '1.2 km away',
      hours: 'Mon–Sat · 8:30 AM – 6:00 PM',
      phone: '+1 (555) 201-4430',
      rating: '4.8',
      highlights: ['Speech Therapy', 'Occupational Therapy'],
    ),
    SupportListing(
      id: 'adm2',
      name: 'Horizon Inclusive Academy',
      category: 'Special Schools',
      description: 'Small-class inclusive school with IEP support.',
      address: '450 Cedar Park Road',
      distance: '2.5 km away',
      hours: 'Mon–Fri · 8:00 AM – 3:00 PM',
      phone: '+1 (555) 488-7701',
      rating: '4.7',
      highlights: ['IEP Support', 'Small Classes'],
    ),
    SupportListing(
      id: 'adm3',
      name: 'Helping Hands Parent Circle',
      category: 'Support Groups',
      description: 'Weekly meetups for parents and caregivers.',
      address: 'Community Library · Room B',
      distance: '0.9 km away',
      hours: 'Every Wednesday · 6:00 PM – 7:30 PM',
      phone: '+1 (555) 703-9940',
      rating: '4.9',
      highlights: ['Weekly Meetups', 'Free to Join'],
    ),
  ];

  @override
  bool get isLiveBackendConfigured => false;

  @override
  String get backendLabel => 'Local Demo Mode (Firebase ready)';

  @override
  Future<List<SupportListing>> fetchListings() async =>
      List.unmodifiable(_listings);

  @override
  Future<void> saveListing(SupportListing listing) async {
    final index = _listings.indexWhere((item) => item.id == listing.id);
    if (index == -1) {
      _listings.insert(0, listing);
    } else {
      _listings[index] = listing;
    }
  }

  @override
  Future<void> deleteListing(String id) async {
    _listings.removeWhere((item) => item.id == id);
  }
}
