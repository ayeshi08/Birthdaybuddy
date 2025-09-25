// gift_data.dart

class GiftSuggestion {
  final String title;
  final String imageUrl;
  final String description;
  final String gender; // 'male', 'female', 'all'

  GiftSuggestion({
    required this.title,
    required this.imageUrl,
    required this.description,
    required this.gender,
  });
}
// gift_data.dart


final List<GiftSuggestion> localGiftSuggestions = [
  // Personalized Mug
  GiftSuggestion(
    title: 'Personalized Mug',
    imageUrl:'assets/gift_images/personalized_mug.jpg',
    description: 'Custom mugs with name or quote – a cozy gift for anyone.',
    gender: 'all',
  ),

  // Customized Keychain
  GiftSuggestion(
    title: 'Customized Keychain',
    imageUrl:'assets/gift_images/customize_keychain.jpg',
    description: 'Engrave initials or date on a stylish keychain.',
    gender: 'all',
  ),

  // Succulent Plant Pot
  GiftSuggestion(
    title: 'Succulent Plant Pot',
    imageUrl: 'assets/gift_images/succulentplant.jpg',
    description: 'Cute mini plant that brings life to desks or shelves.',
    gender: 'all',
  ),

  // Bluetooth Speaker
  GiftSuggestion(
    title: 'Bluetooth Speaker',
    imageUrl: 'assets/gift_images/bluetooth_speaker.jpg',
    description: 'Portable speaker for music lovers.',
    gender: 'all',
  ),

  // Art Print Poster
  GiftSuggestion(
    title: 'Art Print Poster',
    imageUrl: 'assets/gift_images/art_print.jpg',
    description: 'Stylish wall art for room décor.',
    gender: 'all',
  ),

  // Leather Wallet
  GiftSuggestion(
    title: 'Leather Wallet',
    imageUrl: 'assets/gift_images/leather_wallet.jpg',
    description: 'Sleek and durable wallet with multiple slots.',
    gender: 'male',
  ),

  // Shaving Kit
  GiftSuggestion(
    title: 'Shaving Kit',
    imageUrl: 'assets/gift_images/shaving_kit.jpg',
    description: 'Complete grooming set for a clean shave.',
    gender: 'male',
  ),

  // Sports Cap
  GiftSuggestion(
    title: 'Sports Cap',
    imageUrl: 'assets/gift_images/sports_cap.jpg',
    description: 'Comfortable cap for casual wear or workouts.',
    gender: 'male',
  ),

  // Whiskey Glasses
  GiftSuggestion(
    title: 'Juice Glasses',
    imageUrl: 'assets/gift_images/juice_glass.jpg',
    description: 'Premium set for classy toasts.',
    gender: 'male',
  ),

  // Travel Duffle Bag
  GiftSuggestion(
    title: 'Travel Duffle Bag',
    imageUrl: 'assets/gift_images/travel_duffle_bag.jpg',
    description: 'Spacious and durable travel companion.',
    gender: 'male',
  ),

  // Gaming Mouse
  GiftSuggestion(
    title: 'Gaming Mouse',
    imageUrl: 'assets/gift_images/gaming_mouse.jpg',
    description: 'High-precision mouse for gamers.',
    gender: 'male',
  ),

  // Phone Stand Dock
  GiftSuggestion(
    title: 'Phone Stand Dock',
    imageUrl: 'assets/gift_images/phone_stand.jpg',
    description: 'Keep your device upright and charged.',
    gender: 'male',
  ),

  // Jewelry Organizer
  GiftSuggestion(
    title: 'Jewelry Organizer',
    imageUrl: 'assets/gift_images/jewelry_box.jpg',
    description: 'Neat storage for rings, necklaces, and more.',
    gender: 'female',
  ),

  // Spa Gift Basket
  GiftSuggestion(
    title: 'Spa Gift Basket',
    imageUrl: 'assets/gift_images/spa_gift_basket.jpg',
    description: 'Relaxing goodies for self-care.',
    gender: 'female',
  ),

  // Tote Bag
  GiftSuggestion(
    title: 'Tote Bag',
    imageUrl: 'assets/gift_images/tote_bag.jpg',
    description: 'Stylish and roomy for everyday use.',
    gender: 'female',
  ),

  // Skincare Kit
  GiftSuggestion(
    title: 'Skincare Kit',
    imageUrl: 'assets/gift_images/skincare_kit.jpg',
    description: 'Gentle skincare essentials in one set.',
    gender: 'female',
  ),

  // Silk Scarf
  GiftSuggestion(
    title: 'Silk Scarf',
    imageUrl: 'assets/gift_images/silk_scarf.jpg',
    description: 'Elegant accessory for any outfit.',
    gender: 'female',
  ),



  // Cooking Apron
  GiftSuggestion(
    title: 'Cooking Apron',
    imageUrl: 'assets/gift_images/cooking_apron.jpeg',
    description: 'Cute and functional for home chefs.',
    gender: 'female',
  ),

  // DIY Craft Box
  GiftSuggestion(
    title: 'DIY Craft Box',
    imageUrl: 'assets/gift_images/diy_craft_box.jpg',
    description: 'Creative and relaxing hobby kit.',
    gender: 'female',
  ),
];