class CampusModel {
  final String id;
  final String name;
  final String shortName;
  final String location;
  final String type; // PTN or PTS
  final String imageUrl;
  final int totalPrograms;
  final int accreditationScore;
  final String accreditation;
  final double rating;
  final int totalStudents;
  final String website;
  final String description;
  final bool isFavorite;

  const CampusModel({
    required this.id,
    required this.name,
    required this.shortName,
    required this.location,
    required this.type,
    required this.imageUrl,
    required this.totalPrograms,
    required this.accreditationScore,
    required this.accreditation,
    required this.rating,
    required this.totalStudents,
    required this.website,
    required this.description,
    this.isFavorite = false,
  });
}
