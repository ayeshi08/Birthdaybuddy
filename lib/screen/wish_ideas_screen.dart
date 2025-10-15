import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../Theme/head_color.dart';
import '../data/wish_local_data.dart';
import '../provider/wish_provider.dart';
import '../widget/custom_appbar.dart';

class WishIdeasScreen extends ConsumerStatefulWidget {
  const WishIdeasScreen({Key? key}) : super(key: key);

  @override
  ConsumerState<WishIdeasScreen> createState() => _WishIdeasScreenState();
}

class _WishIdeasScreenState extends ConsumerState<WishIdeasScreen> {
  String selectedCategory = 'Funny';

  final List<String> categories = [
    'Funny',
    'Heartfelt',
    'Friendship',
    'Romantic',
    'Family',
    'Inspirational',
  ];

  @override
  Widget build(BuildContext context) {
    final wishesAsync = ref.watch(wishProvider(selectedCategory));

    return Scaffold(
      appBar: const CustomAppBar(
        title: 'Wish Ideas',
        backgroundColor: HeadColor.secondary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Choose a Category:',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700, // Bold
                fontFamily: 'Poppins',
              ),
            ),
            const SizedBox(height: 12),

            /// Category Chips
            SizedBox(
              height: 45,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: categories.length,
                separatorBuilder: (_, __) => const SizedBox(width: 10),
                itemBuilder: (context, index) {
                  final category = categories[index];
                  final isSelected = selectedCategory == category;

                  return ChoiceChip(
                    label: Text(
                      category,
                      style: TextStyle(
                        color: isSelected
                            ? Colors.white
                            : HeadColor.text(context),
                        fontWeight: FontWeight.w500,
                        fontFamily: 'Poppins',
                      ),
                    ),
                    selected: isSelected,
                    onSelected: (_) {
                      setState(() => selectedCategory = category);
                    },
                    selectedColor: HeadColor.secondary,
                    backgroundColor: Colors.grey[200],
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    elevation: 2,
                  );
                },
              ),
            ),

            const SizedBox(height: 20),

            /// Wishes List
            Expanded(
              child: wishesAsync.when(
                data: (wishes) {
                  if (wishes.isEmpty) {
                    return const Center(
                      child: Text(
                        'No wishes available.',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    );
                  }
                  return _buildWishList(wishes, isOffline: false);
                },
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (error, stack) {
                  final fallback = WishLocalData.getWishes(selectedCategory);
                  if (fallback.isNotEmpty) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Offline wishes loaded.',
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            fontFamily: 'Poppins',
                          ),
                        ),
                        const SizedBox(height: 10),
                        Expanded(
                          child: _buildWishList(fallback, isOffline: true),
                        ),
                      ],
                    );
                  }
                  return const Center(
                    child: Text(
                      'Failed to load wishes.',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// 🔁 Reusable method for building wish list
  Widget _buildWishList(List<String> wishes, {required bool isOffline}) {
    return ListView.separated(
      itemCount: wishes.length,
      separatorBuilder: (_, __) => const Divider(),
      itemBuilder: (context, index) {
        final wish = wishes[index];
        return ListTile(
          title: Text(
            wish,
            style: const TextStyle(
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w400,
            ),
          ),
          trailing: IconButton(
            icon: const Icon(Icons.copy),
            onPressed: () {
              Clipboard.setData(ClipboardData(text: wish));
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: const Text(
                    'Wish copied!',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  backgroundColor: isOffline ? Colors.green.shade700 : Colors.blue,
                  behavior: SnackBarBehavior.floating,
                  duration: const Duration(seconds: 2),
                ),
              );
            },
          ),
        );
      },
    );
  }
}
