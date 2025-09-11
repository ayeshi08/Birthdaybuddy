// import 'dart:io';
// import 'package:path_provider/path_provider.dart';
// import 'package:path/path.dart' as path;
// import 'package:image_picker/image_picker.dart';
//
// Future<String?> pickAndSaveImage() async {
//   final picker = ImagePicker();
//   final XFile? pickedFile = await picker.pickImage(source: ImageSource.gallery);
//   if (pickedFile == null) return null;
//
//   final appDir = await getApplicationDocumentsDirectory();
//   //final fileName = path.basename(pickedFile.path);
//   final fileName = '${DateTime.now().millisecondsSinceEpoch}_${path.basename(pickedFile.path)}';
//
//   // Copy file to app directory so it persists
//   final savedImage = await File(pickedFile.path).copy('${appDir.path}/$fileName');
//   return savedImage.path;
// }
//
// utils/image_picker.dart

import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;

Future<String?> pickAndSaveImage() async {
  final picker = ImagePicker();
  final pickedFile = await picker.pickImage(source: ImageSource.gallery);

  if (pickedFile == null) return null;

  try {
    final appDir = await getApplicationDocumentsDirectory();
    final fileName = p.basename(pickedFile.path);
    final savedImage = await File(pickedFile.path).copy('${appDir.path}/$fileName');
    return savedImage.path;
  } catch (e) {
    print("Error saving image: $e");
    return null;
  }
}
