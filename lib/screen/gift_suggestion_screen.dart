import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../data/gift_local_data.dart';

class GiftSuggestionsScreen extends StatefulWidget {
  const GiftSuggestionsScreen({Key? key}) : super(key: key);

  @override
  _GiftSuggestionsScreenState createState() => _GiftSuggestionsScreenState();
}

class _GiftSuggestionsScreenState extends State<GiftSuggestionsScreen> {
  String selectedGender = 'all';

  @override
  Widget build(BuildContext context) {
    final List<GiftSuggestion> filteredSuggestions = localGiftSuggestions
        .where((s) => selectedGender == 'all' || s.gender == selectedGender)
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Gift Suggestions',
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 18.sp,
          ),
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(12.w),
            child: DropdownButtonFormField<String>(
              value: selectedGender,
              decoration: InputDecoration(
                labelText: 'Select Gender',
                labelStyle: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 14.sp,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10.r),
                ),
                contentPadding:
                EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
              ),
              items: const [
                DropdownMenuItem(value: 'all', child: Text('All')),
                DropdownMenuItem(value: 'male', child: Text('Male')),
                DropdownMenuItem(value: 'female', child: Text('Female')),
              ],
              onChanged: (value) {
                if (value != null) {
                  setState(() {
                    selectedGender = value;
                  });
                }
              },
            ),
          ),
          SizedBox(height: 10.h),
          Expanded(
            child: ListView.builder(
              itemCount: filteredSuggestions.length,
              itemBuilder: (context, index) {
                final suggestion = filteredSuggestions[index];
                return Card(
                  margin:
                  EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
                  elevation: 3,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                  child: ListTile(
                    contentPadding: EdgeInsets.all(10.w),
                    leading: SizedBox(
                      width: 60.w,
                      height: 60.w,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(8.r),
                        child: Image.asset(
                          suggestion.imageUrl,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return const Icon(Icons.broken_image,
                                size: 40, color: Colors.grey);
                          },
                        ),

                        // Optional: Use CachedNetworkImage if your images are URLs
                        /*
                        child: CachedNetworkImage(
                          imageUrl: suggestion.imageUrl,
                          fit: BoxFit.cover,
                          placeholder: (context, url) => CircularProgressIndicator(),
                          errorWidget: (context, url, error) => Icon(Icons.error),
                        ),
                        */
                      ),
                    ),
                    title: Text(
                      suggestion.title,
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    subtitle: Text(
                      suggestion.description,
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 13.sp,
                        color: Colors.grey[700],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
