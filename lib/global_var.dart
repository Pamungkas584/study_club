// import 'dart:convert';
// import 'dart:io';
// import 'package:path_provider/path_provider.dart';

// String
// name = "";
// String
// phone = "";

// // Ambil path penyimpanan lokal
// Future<
//   String
// >
// _getFilePath() async {
//   final directory = await getApplicationDocumentsDirectory();
//   return "${directory.path}/user_data.json";
// }

// // Baca data dari JSON
// Future<
//   void
// >
// loadUserData() async {
//   try {
//     final path = await _getFilePath();
//     final file = File(
//       path,
//     );

//     if (await file.exists()) {
//       final data = jsonDecode(
//         await file.readAsString(),
//       );
//       name =
//           data["name"] ??
//           "";
//       phone =
//           data["phone"] ??
//           "";
//     }
//   } catch (
//     e
//   ) {}
// }

// // Simpan data ke JSON
// Future<
//   void
// >
// saveUserData() async {
//   try {
//     final path = await _getFilePath();
//     final file = File(
//       path,
//     );
//     final data = {
//       "name": name,
//       "phone": phone,
//     };
//     await file.writeAsString(
//       jsonEncode(
//         data,
//       ),
//     );
//   } catch (
//     e
//   ) {}
// }

String
name = "Diky Bintang";

String
phone = "082289798926";
