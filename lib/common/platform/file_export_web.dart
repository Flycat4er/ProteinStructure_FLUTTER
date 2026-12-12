import 'dart:js_interop';

import 'package:protein_structure/common/platform/export_result.dart';
import 'package:web/web.dart' as web;

Future<ExportResult> exportTextFile(String fileName, String content) async {
  try {
    final blob = web.Blob(
      [content.toJS].toJS,
      web.BlobPropertyBag(type: 'text/csv;charset=utf-8'),
    );
    final url = web.URL.createObjectURL(blob);
    web.HTMLAnchorElement()
      ..href = url
      ..download = fileName
      ..click();
    Future<void>.delayed(
      const Duration(seconds: 1),
      () => web.URL.revokeObjectURL(url),
    );
    return const Downloaded();
  } on Object catch (error) {
    return ExportFailed(error.toString());
  }
}
