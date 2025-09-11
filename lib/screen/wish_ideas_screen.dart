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
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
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
                    label: Text(category, style: TextStyle(color: HeadColor.text(context))),
                    selected: isSelected,
                    onSelected: (_) {
                      setState(() {
                        selectedCategory = category;
                      });
                    },
                    selectedColor: Colors.red.shade900,
                  );
                },
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: wishesAsync.when(
                data: (wishes) {
                  if (wishes.isEmpty) {
                    return const Center(child: Text('No wishes available.'));
                  }
                  return ListView.separated(
                    itemCount: wishes.length,
                    separatorBuilder: (_, __) => const Divider(),
                    itemBuilder: (context, index) {
                      final wish = wishes[index];
                      return ListTile(
                        title: Text(wish),
                        trailing: IconButton(
                          icon: const Icon(Icons.copy),
                          onPressed: () {
                            Clipboard.setData(ClipboardData(text: wish));
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Wish copied!')),
                            );
                          },
                        ),
                      );
                    },
                  );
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
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 10),
                        Expanded(
                          child: ListView.separated(
                            itemCount: fallback.length,
                            separatorBuilder: (_, __) => const Divider(),
                            itemBuilder: (context, index) {
                              final wish = fallback[index];
                              return ListTile(
                                title: Text(wish),
                                trailing: IconButton(
                                  icon: const Icon(Icons.copy),
                                  onPressed: () {
                                    Clipboard.setData(ClipboardData(text: wish));

                                      ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(
                                          content: Text('Wish copied!'),
                                          backgroundColor: Colors.green.shade700, // or any color
                                          behavior: SnackBarBehavior.floating,
                                          duration: Duration(seconds: 2),
                                        ),
                                      );
                                  },
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                    );
                  }
                  return const Center(child: Text('Failed to load wishes.'));
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
