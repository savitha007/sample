class SupportListing {
  const SupportListing({
    required this.id,
    required this.name,
    required this.category,
    required this.description,
    required this.address,
    required this.distance,
    required this.hours,
    required this.phone,
    required this.rating,
    required this.highlights,
    this.email,
    this.website,
    this.facilities = const [],
  });

  final String id;
  final String name;
  final String category;
  final String description;
  final String address;
  final String distance;
  final String hours;
  final String phone;
  final String? email;
  final String? website;
  final String rating;
  final List<String> highlights;
  final List<String> facilities;
}
