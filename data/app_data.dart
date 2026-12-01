import '../utils/app_media.dart';

class AppData {
  static const List<Map<String, dynamic>> flights = [
    {
      'from': 'KUL',
      'to': 'SIN',
      'fromCity': 'Kuala Lumpur',
      'toCity': 'Singapore',
      'date': '24 Nov 2026',
      'time': '09:40',
      'arrival': '10:45',
      'duration': '1h 05m',
      'price': 189,
      'flight': 'AK 703',
      'gate': 'A12',
      'seat': '14B',
    },
    {
      'from': 'KUL',
      'to': 'BKK',
      'fromCity': 'Kuala Lumpur',
      'toCity': 'Bangkok',
      'date': '28 Nov 2026',
      'time': '13:20',
      'arrival': '14:35',
      'duration': '1h 15m',
      'price': 245,
      'flight': 'OD 520',
      'gate': 'B06',
      'seat': '18A',
    },
  ];

  static final List<Map<String, dynamic>> hotels = [
    {
      'name': 'The Grand Resort',
      'location': 'Langkawi, Malaysia',
      'price': 420,
      'rating': 4.9,
      'image': AppMedia.hotel1,
      'description': 'A relaxing resort with a beautiful pool.',
    },
    {
      'name': 'Azure City Hotel',
      'location': 'Kuala Lumpur, Malaysia',
      'price': 280,
      'rating': 4.7,
      'image': AppMedia.hotel2,
      'description': 'A comfortable city hotel.',
    },
  ];
}