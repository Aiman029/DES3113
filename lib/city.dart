class City {
  String name;
  String country;
  String imageUrl;
  String description;
  double rating;
  String accentHex; // e.g. '0xFFFF6B6B'

  City(
    this.name,
    this.country,
    this.imageUrl,
    this.description,
    this.rating,
    this.accentHex,
  );

  static List<City> samples = [
    City(
      'Tokyo',
      'Japan',
      'assets/tokyo.jpg',
      'A futuristic metropolis where neon-lit streets meet ancient temples, anime culture, and world-class cuisine.',
      4.9,
      '0xFFFF6B6B',
    ),
    City(
      'Paris',
      'France',
      'assets/paris.jpg',
      'The City of Light enchants with its iron-lace tower, corner bistros, and timeless romantic allure.',
      4.8,
      '0xFFFFA040',
    ),
    City(
      'Seoul',
      'South Korea',
      'assets/seoul.jpg',
      'A dynamic capital pulsing with K-pop energy, rooftop cafés, hanbok palaces, and street food paradise.',
      4.7,
      '0xFF7ED8F7',
    ),
    City(
      'New York',
      'USA',
      'assets/newyork.jpg',
      'The city that never sleeps — towering skylines, Central Park strolls, and a pizza slice on every corner.',
      4.6,
      '0xFF98F5A0',
    ),
  ];
}
