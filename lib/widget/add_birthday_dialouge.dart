// import 'dart:io';
//
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:hive/hive.dart';
// import 'package:intl/intl.dart';
//
// import '../Theme/head_color.dart';
// import '../model/birthday.dart';
// import '../model/reminder.dart';
// import '../utils/image_picker.dart';
// import '../utils/notificationScheduling_service.dart';
//
// Future<void> showAddBirthdayDialog(BuildContext context, Box<Birthday> birthdayBox) async {
//   final _formKey = GlobalKey<FormState>();
//   String name = '';
//   DateTime? birthDate;
//   bool isYearKnown = false;
//   TimeOfDay notifyTime = TimeOfDay(hour: 9, minute: 0);
//   NotifyOption _selectedOption = NotifyOption.oneHourBefore;
//   String? imagePath;
//   List<Reminder> customReminders = [];
//
//   await showDialog(
//     context: context,
//     builder: (ctx) {
//       return StatefulBuilder(
//         builder: (ctx, setState) {
//           return AlertDialog(
//             title: Text('Add Birthday', style: TextStyle(color: HeadColor.text, fontSize: 20.sp)),
//             backgroundColor: HeadColor.background,
//             content: Form(
//               key: _formKey,
//               child: SingleChildScrollView(
//                 child: Column(
//                   mainAxisSize: MainAxisSize.min,
//                   children: [
//                     if (imagePath != null)
//                       CircleAvatar(
//                         radius: 40.r,
//                         backgroundImage: FileImage(File(imagePath!)),
//                       )
//                     else
//                       CircleAvatar(
//                         radius: 40.r,
//                         backgroundColor: HeadColor.secondary,
//                         child: Icon(Icons.person, size: 40.sp, color: Colors.white),
//                       ),
//                     SizedBox(height: 10.h),
//                     TextButton.icon(
//                       icon: Icon(Icons.image, size: 20.sp),
//                       label: Text('Pick Image', style: TextStyle(fontSize: 16.sp)),
//                       onPressed: () async {
//                         final pickedPath = await pickAndSaveImage();
//                         if (pickedPath != null) {
//                           setState(() => imagePath = pickedPath);
//                         }
//                       },
//                     ),
//                     TextFormField(
//                       decoration: InputDecoration(
//                         labelText: 'Name',
//                         labelStyle: TextStyle(color: HeadColor.text, fontSize: 16.sp),
//                         enabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: HeadColor.text)),
//                       ),
//                       style: TextStyle(color: HeadColor.text, fontSize: 16.sp),
//                       validator: (val) => val == null || val.isEmpty ? 'Enter name' : null,
//                       onChanged: (val) => name = val,
//                     ),
//                     SizedBox(height: 10.h),
//                     Row(
//                       children: [
//                         Checkbox(
//                           value: isYearKnown,
//                           onChanged: (val) {
//                             setState(() => isYearKnown = val ?? true);
//                           },
//                         ),
//                         Text('Year Known', style: TextStyle(color: HeadColor.text, fontSize: 16.sp)),
//                       ],
//                     ),
//                     ElevatedButton(
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: HeadColor.secondary,
//                         foregroundColor: HeadColor.text,
//                       ),
//                       onPressed: () async {
//                         final now = DateTime.now();
//                         final pickedDate = await showDatePicker(
//                           context: context,
//                           initialDate: birthDate ?? now,
//                           firstDate: DateTime(1900),
//                           lastDate: DateTime(now.year + 10),
//                         );
//                         if (pickedDate != null) {
//                           setState(() => birthDate = pickedDate);
//                         }
//                       },
//                       child: Text(
//                         birthDate == null
//                             ? 'Select Birth Date'
//                             : isYearKnown
//                             ? 'Birth Date: ${DateFormat.yMMMd().format(birthDate!)}'
//                             : 'Birth Date: ${DateFormat.MMMd().format(birthDate!)}',
//                         style: TextStyle(fontSize: 15.sp),
//                       ),
//                     ),
//                     SizedBox(height: 15.h),
//                     Text('Notify me:', style: TextStyle(color: HeadColor.text, fontSize: 16.sp)),
//                     RadioListTile<NotifyOption>(
//                       activeColor: HeadColor.secondary,
//                       title: Text('Before 1 hour', style: TextStyle(color: HeadColor.text, fontSize: 15.sp)),
//                       value: NotifyOption.oneHourBefore,
//                       groupValue: _selectedOption,
//                       onChanged: (val) => setState(() => _selectedOption = val!),
//                     ),
//                     RadioListTile<NotifyOption>(
//                       activeColor: HeadColor.secondary,
//                       title: Text('Before 1 day', style: TextStyle(color: HeadColor.text, fontSize: 15.sp)),
//                       value: NotifyOption.oneDayBefore,
//                       groupValue: _selectedOption,
//                       onChanged: (val) => setState(() => _selectedOption = val!),
//                     ),
//                     RadioListTile<NotifyOption>(
//                       activeColor: HeadColor.secondary,
//                       title: Text('Custom', style: TextStyle(color: HeadColor.text, fontSize: 15.sp)),
//                       value: NotifyOption.custom,
//                       groupValue: _selectedOption,
//                       onChanged: (val) => setState(() => _selectedOption = val!),
//                     ),
//                     if (_selectedOption == NotifyOption.custom) ...[
//                       Column(
//                         children: customReminders.map((r) {
//                           return ListTile(
//                             title: Text(
//                               '${DateFormat('MMM dd').format(r.date)} at ${r.hour.toString().padLeft(2, '0')}:${r.minute.toString().padLeft(2, '0')}',
//                               style: TextStyle(color: HeadColor.text),
//                             ),
//                             trailing: IconButton(
//                               icon: Icon(Icons.delete, color: Colors.redAccent),
//                               onPressed: () {
//                                 setState(() => customReminders.remove(r));
//                               },
//                             ),
//                           );
//                         }).toList(),
//                       ),
//
//                       TextButton.icon(
//                         onPressed: () async {
//                           final pickedDate = await showDatePicker(
//                             context: context,
//                             initialDate: DateTime.now(),
//                             firstDate: DateTime(2000),
//                             lastDate: DateTime(2100),
//                           );
//                           if (pickedDate != null) {
//                             final pickedTime = await showTimePicker(
//                               context: context,
//                               initialTime: TimeOfDay.now(),
//                             );
//                             if (pickedTime != null) {
//                               setState(() {
//                                 customReminders.add(Reminder(
//                                   date: pickedDate,
//                                   hour: pickedTime.hour,
//                                   minute: pickedTime.minute,
//                                 ));
//                               });
//                             }
//                           }
//                         },
//                         icon: Icon(Icons.add, color: HeadColor.secondary,size: 22.sp,),
//                         label: Text("Add Custom Reminder", style: TextStyle(color: HeadColor.secondary,fontWeight: FontWeight.w900)),
//                       ),
//                     ],
//                   ],
//                 ),
//               ),
//             ),
//             actions: [
//               TextButton(
//                 onPressed: () => Navigator.of(ctx).pop(),
//                 child: Text('Cancel', style: TextStyle(color: HeadColor.text)),
//               ),
//               ElevatedButton(
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: HeadColor.secondary,
//                   foregroundColor: HeadColor.text,
//                 ),
//                 onPressed: () async {
//                   if (_formKey.currentState!.validate()) {
//                     if (birthDate == null) {
//                       ScaffoldMessenger.of(context).showSnackBar(
//                         const SnackBar(content: Text('Please select birth date')),
//                       );
//                       return;
//                     }
//
//                     final birthTime = DateTime(
//                       birthDate!.year,
//                       birthDate!.month,
//                       birthDate!.day,
//                       0,
//                       0,
//                     );
//
//                     final List<int> selectedOptions = [];
//
//                     if (_selectedOption == NotifyOption.multiple) {
//                       // Let user define multiple options — implement later if UI supports it
//                       selectedOptions.addAll([
//                         NotifyOption.oneHourBefore.index,
//                         NotifyOption.oneDayBefore.index,
//                       ]);
//                     } else {
//                       selectedOptions.add(_selectedOption.index);
//                     }
//
//                     final birthday = Birthday(
//                       name: name,
//                       birthDate: birthDate!,
//                       birthTime: birthTime,
//                       imagePath: imagePath,
//                       birthYear: isYearKnown ? birthDate!.year : null,
//                       notifyOptionIndexes: selectedOptions,
//                       customReminders: _selectedOption == NotifyOption.custom && customReminders.isNotEmpty
//                           ? customReminders
//                           : null,
//                     );
//
//
//                     await birthdayBox.add(birthday);
//                     await NotificationService.scheduleReminder(birthday);
//                     Navigator.of(ctx).pop();
//                   }
//                 },
//                 child: Text('Add', style: TextStyle(fontSize: 16.sp)),
//               ),
//             ],
//           );
//         },
//       );
//     },
//   );
// }
//
// enum NotifyOption { oneHourBefore, oneDayBefore, custom, multiple }
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:intl/intl.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../theme/head_color.dart';
import '../model/birthday.dart';
import '../model/reminder.dart';
import '../utils/image_picker.dart';
import '../utils/notificationScheduling_service.dart';

class AddBirthdayDialog extends StatefulWidget {
  final Box<Birthday> birthdayBox;

  const AddBirthdayDialog({Key? key, required this.birthdayBox}) : super(key: key);

  static Future<void> showAddBirthdayDialog(BuildContext context, Box<Birthday> birthdayBox) {
    return showDialog(
      context: context,
      builder: (_) => AddBirthdayDialog(birthdayBox: birthdayBox),
    );
  }

  @override
  _AddBirthdayDialogState createState() => _AddBirthdayDialogState();
}

class _AddBirthdayDialogState extends State<AddBirthdayDialog> {
  final _formKey = GlobalKey<FormState>();
  String name = '';
  DateTime? birthDate;
  bool isYearKnown = false;
  String? imagePath;
  Set<NotifyOption> selectedNotifyOptions = {NotifyOption.oneHourBefore};
  List<Reminder> customReminders = [];

  @override
  void initState() {
    super.initState();
    imagePath = null;
  }

  Future<void> _selectImage() async {
    final picked = await pickAndSaveImage();
    if (picked != null) setState(() => imagePath = picked);
  }

  Future<void> _selectBirthDate() async {
    final now = DateTime.now();
    final selected = await showDatePicker(
      context: context,
      initialDate: birthDate ?? now,
      firstDate: DateTime(1900),
      lastDate: DateTime(now.year + 5),
      builder: (ctx, child) => Theme(
        data: Theme.of(context).copyWith(
          colorScheme: ColorScheme.light(
            primary: HeadColor.secondary,
            onPrimary: Colors.white,
            onSurface: Colors.black,
          ),
        ),
        child: child!,
      ),
    );
    if (selected != null) setState(() => birthDate = selected);
  }

  Future<void> _onAddPressed() async {
    if (!_formKey.currentState!.validate()) return;
    if (birthDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Please select birth date")),
      );
      return;
    }

    final birthday = Birthday(
      name: name,
      birthDate: DateTime(birthDate!.year, birthDate!.month, birthDate!.day),
      birthYear: isYearKnown ? birthDate!.year : null,
      birthTime: DateTime(
        birthDate!.year,
        birthDate!.month,
        birthDate!.day,
        0,
        0,
      ), // Invisible default time
      imagePath: imagePath,
      notifyOptionIndexes: selectedNotifyOptions.map((e) => e.index).toList(),
      customReminders: customReminders.isNotEmpty ? customReminders : null,
      notificationId: 0,
    );

    await widget.birthdayBox.add(birthday);
    await NotificationService.scheduleReminder(birthday);
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: HeadColor.background(context),
      title: Text(
        'Add Birthday',
        style: TextStyle(color: HeadColor.text(context), fontSize: 20.sp, fontWeight: FontWeight.w600),
      ),
      content: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Avatar
              GestureDetector(
                onTap: _selectImage,
                child: CircleAvatar(
                  radius: 40.r,
                  backgroundImage: imagePath != null ? FileImage(File(imagePath!)) : null,
                  backgroundColor: HeadColor.secondary,
                  child: imagePath == null
                      ? Icon(Icons.person, size: 40.sp, color: Colors.white)
                      : null,
                ),
              ),
              SizedBox(height: 16.h),

              // Name
              TextFormField(
                decoration: InputDecoration(
                  labelText: 'Name',
                  labelStyle: TextStyle(fontSize: 16.sp, color: HeadColor.text(context)),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(8.r)),
                  contentPadding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 12.w),
                ),
                style: TextStyle(color: HeadColor.text(context), fontSize: 16.sp),
                onChanged: (val) => name = val,
                validator: (val) => val == null || val.isEmpty ? 'Enter a name' : null,
              ),
              SizedBox(height: 16.h),

              // Birthdate Button
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: HeadColor.secondary,
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.symmetric(vertical: 14.h, horizontal: 20.w),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.r)),
                ),
                onPressed: _selectBirthDate,
                child: Text(
                  birthDate == null
                      ? 'Select Birth Date'
                      : isYearKnown
                      ? ' ${DateFormat('MMM d, y').format(birthDate!)}'
                      : '${DateFormat('MMM d').format(birthDate!)}',
                  style: TextStyle(fontSize: 16.sp),
                ),
              ),

              SizedBox(height: 12.h),

              // Year Known Toggle
              Row(
                children: [
                  Checkbox(
                    value: isYearKnown,
                    onChanged: (v) => setState(() => isYearKnown = v ?? false),
                    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  SizedBox(width: 8.w),
                  Text(
                    'Year Known',
                    style: TextStyle(color: HeadColor.text(context), fontSize: 16.sp),
                  ),
                ],
              ),
              SizedBox(height: 16.h),

              // Notify Options Label
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Notify Me:',
                  style: TextStyle(color: HeadColor.text(context), fontSize: 16.sp, fontWeight: FontWeight.w600),
                ),
              ),

              // Notify Options Checkboxes
              ...NotifyOption.values.where((o) => o != NotifyOption.multiple).map(
                    (option) => CheckboxListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(
                    option.name,
                    style: TextStyle(color: HeadColor.text(context), fontSize: 15.sp),
                  ),
                  value: selectedNotifyOptions.contains(option),
                  onChanged: (v) {
                    setState(() {
                      if (v == true) {
                        selectedNotifyOptions.add(option);
                      } else {
                        selectedNotifyOptions.remove(option);
                      }
                    });
                  },
                  activeColor: HeadColor.secondary,
                  controlAffinity: ListTileControlAffinity.leading,
                  visualDensity: VisualDensity.compact,
                ),
              ),

              // Custom reminders area
              if (selectedNotifyOptions.contains(NotifyOption.custom))
                Column(
                  children: [
                    ...customReminders.map(
                          (r) => ListTile(
                        contentPadding: EdgeInsets.symmetric(horizontal: 0.w),
                        title: Text(
                          '${DateFormat('MMM d').format(r.date)} at ${r.hour.toString().padLeft(2, '0')}:${r.minute.toString().padLeft(2, '0')}',
                          style: TextStyle(color: HeadColor.text(context), fontSize: 15.sp),
                        ),
                        trailing: IconButton(
                          icon: Icon(Icons.delete, color: Colors.red, size: 24.sp),
                          onPressed: () => setState(() => customReminders.remove(r)),
                          splashRadius: 20.r,
                        ),
                      ),
                    ),
                    TextButton.icon(
                      onPressed: () async {
                        final pickedDate = await showDatePicker(
                          context: context,
                          initialDate: DateTime.now(),
                          firstDate: DateTime(1900),
                          lastDate: DateTime(DateTime.now().year, 12, 31),
                        );
                        if (pickedDate != null) {
                          final pickedTime = await showTimePicker(
                            context: context,
                            initialTime: TimeOfDay.now(),
                          );
                          if (pickedTime != null) {
                            setState(() => customReminders.add(
                              Reminder(
                                date: pickedDate,
                                hour: pickedTime.hour,
                                minute: pickedTime.minute,
                              ),
                            ));
                          }
                        }
                      },
                      icon: Icon(Icons.add, color: HeadColor.secondary, size: 24.sp),
                      label: Text('Add Reminder', style: TextStyle(color: HeadColor.secondary, fontSize: 16.sp)),
                      style: TextButton.styleFrom(padding: EdgeInsets.symmetric(vertical: 8.h)),
                    ),
                  ],
                ),

              SizedBox(height: 16.h),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(
            'Cancel',
            style: TextStyle(
              fontSize: 16.sp,
              color: Colors.red.shade900,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: HeadColor.secondary,
            foregroundColor: Colors.white,
            padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 24.w),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.r)),
          ),
          onPressed: _onAddPressed,
          child: Text(
            'Add',
            style: TextStyle(
              fontSize: 16.sp,
              color: Colors.white,
            ),
          ),
        ),
      ],
    );
  }
}
