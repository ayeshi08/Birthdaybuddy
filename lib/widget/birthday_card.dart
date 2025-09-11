// // lib/widget/birthday_card.dart
// import 'dart:io';
// import 'package:birthbuddy/model/birthday.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import '../theme/head_color.dart';
// import '../utils/getZodaicSign.dart';
//
// class BirthdayCard extends StatelessWidget {
//   final Birthday birthday;
//   final bool isBirthdayToday;
//   final VoidCallback onEdit;
//   final VoidCallback onDelete;
//   final VoidCallback onTap;
//
//   const BirthdayCard({
//     Key? key,
//     required this.birthday,
//     required this.isBirthdayToday,
//     required this.onEdit,
//     required this.onDelete,
//     required this.onTap,
//   }) : super(key: key);
//
//   Widget _buildLeadingWidget() {
//     if (birthday.imagePath != null &&
//         birthday.imagePath!.isNotEmpty &&
//         File(birthday.imagePath!).existsSync()) {
//       return CircleAvatar(
//         radius: 28.r,
//         backgroundImage: FileImage(File(birthday.imagePath!)),
//       );
//     } else {
//       final emoji = getZodiacSign(birthday.birthDate);
//       return CircleAvatar(
//         radius: 28.r,
//         backgroundColor: HeadColor.secondary,
//         child: Text(emoji, style: const TextStyle(fontSize: 28)),
//       );
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Card(
//       margin: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.r)),
//       color: isBirthdayToday ? null : HeadColor.card,
//       child: Stack(
//         children: [
//           if (isBirthdayToday)
//             Positioned.fill(
//               child: Opacity(
//                 opacity: 0.3,
//                 child: Image.asset(
//                   'assets/images/glitter.gif',
//                   fit: BoxFit.cover,
//                 ),
//               ),
//             ),
//           InkWell(
//             onTap: onTap,
//             child: ListTile(
//               contentPadding:
//               EdgeInsets.symmetric(horizontal: 16.w, vertical: 6.h),
//               leading: Stack(
//                 children: [
//                   _buildLeadingWidget(),
//                   if (isBirthdayToday)
//                     Positioned(
//                       right: 0,
//                       bottom: 0,
//                       child: Icon(Icons.cake,
//                           color: Colors.red.shade700, size: 25.sp),
//                     ),
//                 ],
//               ),
//               title: Text(
//                 birthday.name,
//                 style: TextStyle(
//                   color: HeadColor.text,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//               subtitle: Text(
//                 '${birthday.birthDate.day}-${birthday.birthDate.month}${birthday.birthYear != null ? "-${birthday.birthYear}" : ""}',
//                 style: TextStyle(color: HeadColor.text),
//               ),
//               trailing: Row(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   IconButton(
//                     icon: Icon(Icons.edit, color: HeadColor.secondary),
//                     onPressed: onEdit,
//                   ),
//                   IconButton(
//                     icon: Icon(Icons.delete, color: HeadColor.error),
//                     onPressed: onDelete,
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
