// import 'package:birthbuddy/main.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:hive_flutter/hive_flutter.dart';
// import '../model/birthday.dart';
// import 'package:intl/intl.dart';
//
// import '../widget/add_birthday_dialouge.dart';
// import '../widget/edit_birthday_dialouge.dart';
//
// class HomeScreen extends StatefulWidget {
//   final Box<Birthday> birthdayBox; // ✅ Add this line
//
//   const HomeScreen({super.key, required this.birthdayBox});
//
//   @override
//   State<HomeScreen> createState() => _HomeScreenState();
// }
//
// class _HomeScreenState extends State<HomeScreen> {
//   late Box<Birthday> birthdayBox;
//
//   @override
//   void initState() {
//     super.initState();
//     birthdayBox = widget.birthdayBox;
//   }
//   void _showEditBirthdayDialog(Birthday birthday, int index) {
//     showEditBirthdayDialog(context, birthday, index).then((_) {
//       setState(() {}); // Refresh the list after editing
//     });
//   }
//
//
//   String getZodiacSign(DateTime date) {
//     int day = date.day;
//     int month = date.month;
//
//     if ((month == 3 && day >= 21) || (month == 4 && day <= 19)) return "Aries ♈️";
//     if ((month == 4 && day >= 20) || (month == 5 && day <= 20)) return "Taurus ♉️";
//     if ((month == 5 && day >= 21) || (month == 6 && day <= 20)) return "Gemini ♊️";
//     if ((month == 6 && day >= 21) || (month == 7 && day <= 22)) return "Cancer ♋️";
//     if ((month == 7 && day >= 23) || (month == 8 && day <= 22)) return "Leo ♌️";
//     if ((month == 8 && day >= 23) || (month == 9 && day <= 22)) return "Virgo ♍️";
//     if ((month == 9 && day >= 23) || (month == 10 && day <= 22)) return "Libra ♎️";
//     if ((month == 10 && day >= 23) || (month == 11 && day <= 21)) return "Scorpio ♏️";
//     if ((month == 11 && day >= 22) || (month == 12 && day <= 21)) return "Sagittarius ♐️";
//     if ((month == 12 && day >= 22) || (month == 1 && day <= 19)) return "Capricorn ♑️";
//     if ((month == 1 && day >= 20) || (month == 2 && day <= 18)) return "Aquarius ♒️";
//     if ((month == 2 && day >= 19) || (month == 3 && day <= 20)) return "Pisces ♓️";
//
//     return "Unknown";
//   }
//
//   int calculateAge(DateTime birthDate) {
//     final today = DateTime.now();
//     int age = today.year - birthDate.year;
//     if (today.month < birthDate.month || (today.month == birthDate.month && today.day < birthDate.day)) {
//       age--;
//     }
//     return age;
//   }
//
//   void _showAddBirthdayDialog() {
//     showAddBirthdayDialog(context).then((_) => setState(() {}));
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return
//           Scaffold(
//         appBar: AppBar(title: const Text("Zodiac BirthBuddy")),
//         body:Column(children: [
//           Text('Hello'),
//       //  ],
//        // ),
//         Expanded(
//           child: ValueListenableBuilder(
//             valueListenable: birthdayBox.listenable(),
//             builder: (context, Box<Birthday> box, _) {
//               if (box.isEmpty) {
//                 return const Center(child: Text("No birthdays yet."));
//               }
//
//               return ListView.builder(
//                 itemCount: box.length,
//                 itemBuilder: (context, index) {
//                   final birthday = box.getAt(index);
//                   if (birthday == null) return const SizedBox();
//                   return Card(
//                     margin: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
//                     child: ListTile(
//                       title: Text(birthday.name ?? 'No name'),
//                       subtitle: Text(
//                         birthday.birthDate != null
//                             ? DateFormat.yMMMMd().format(birthday.birthDate!)
//                             : 'No date',
//                       ),
//                       trailing: Row(
//                         mainAxisSize: MainAxisSize.min,
//                         children: [
//                           IconButton(
//                             icon: Icon(Icons.edit, color: Colors.blue),
//                             onPressed: () {
//                               _showEditBirthdayDialog(birthday, index);
//                             },
//                           ),
//                           IconButton(
//                             icon: Icon(Icons.delete, color: Colors.red),
//                             onPressed: () async {
//                               bool? confirm = await showDialog<bool>(
//                                 context: context,
//                                 builder: (ctx) {
//                                   return AlertDialog(
//                                     title: Text('Delete Birthday'),
//                                     content: Text('Are you sure you want to delete ${birthday.name}?'),
//                                     actions: [
//                                       TextButton(
//                                         child: Text('Cancel'),
//                                         onPressed: () => Navigator.of(ctx).pop(false),
//                                       ),
//                                       ElevatedButton(
//                                         style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
//
//                                         child: Text('Delete'),
//                                         onPressed: () => Navigator.of(ctx).pop(true),
//                                       ),
//                                     ],
//                                   );
//                                 },
//                               );
//
//                               if (confirm == true) {
//                                 await birthdayBox.deleteAt(index);
//                                 setState(() {}); // Refresh UI after deletion
//                               }
//                             },
//                           ),
//                         ],
//                       ),
//                     ),
//                   );
//
//                 },
//               );
//             },
//           ),
//         ),]),
//         floatingActionButton: FloatingActionButton(
//           onPressed: _showAddBirthdayDialog,
//           child: const Icon(Icons.add),
//         ),
//       );
//   }
// }
