class AddressEntity {
  final String id;
  final String userId;
  final String title;     
  final String fullAddress;
  final double? lat;
  final double? lng;

  const AddressEntity({
    required this.id,
    required this.userId,
    required this.title,
    required this.fullAddress,
    this.lat,
    this.lng,
  });
}
