import 'package:protein_structure/features/protein/domain/protein_method.dart';

final class ProteinModel {
  const ProteinModel({
    required this.id,
    required this.shortName,
    required this.title,
    this.organism,
    this.classification,
    required this.method,
    this.resolution,
    this.polymerComposition,
    this.monomerCount,
    this.molecularWeightKDa,
    this.releaseDate,
    required this.authors,
    this.citationTitle,
    this.relatedIds = const [],
  });

  final String id;
  final String shortName;
  final String title;
  final String? organism;
  final String? classification;
  final ProteinMethod method;
  final double? resolution;
  final String? polymerComposition;
  final int? monomerCount;
  final double? molecularWeightKDa;
  final String? releaseDate;
  final List<String> authors;
  final String? citationTitle;
  final List<String> relatedIds;
}
