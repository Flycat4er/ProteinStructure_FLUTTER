import 'package:protein_structure/features/protein/domain/protein_model.dart';

final class ProteinPageModel {
  const ProteinPageModel({
    required this.items,
    required this.fromCache,
  });

  final List<ProteinModel> items;
  final bool fromCache;
}
