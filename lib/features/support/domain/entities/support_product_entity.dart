/// Domain representation of a support in-app purchase tier.
class SupportProductEntity {
  const SupportProductEntity({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
  });

  final String id;
  final String title;
  final String description;
  final String price;
}
