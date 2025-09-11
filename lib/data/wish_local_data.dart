// lib/data/wish_local_data.dart

class WishLocalData {
  static final Map<String, List<String>> _data = {
    'Funny': [
      'Wishing you more cake than regrets today!',
      'You’re not old... you’re just vintage!',
      'Hope your birthday is as awesome as your hair in the 90s.',
    ],
    'Heartfelt': [
      'Wishing you a day filled with love and happiness.',
      'You are truly special and deserve the best birthday ever!',
    ],
    'Friendship': [
      'Thanks for being the friend who listens to all my rants. Happy Birthday!',
      'Here’s to another year of laughs, love, and friendship!',
    ],
    'Romantic': [
      'Every day with you is special, but today is extra special. Happy Birthday, my love.',
      'You are the reason I smile. Wishing you the best birthday ever.',
    ],
    'Family': [
      'To the world’s best sibling — have an amazing birthday!',
      'Family means everything. So grateful to celebrate your birthday today.',
    ],
    'Inspirational': [
      'You’re capable of amazing things. Keep shining!',
      'Another year, another chance to chase your dreams.',
    ],
  };

  static List<String> getWishes(String category) {
    return _data[category] ?? [];
  }
}
