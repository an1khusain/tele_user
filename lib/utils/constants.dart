const String currencySymbol = '\$';
const String imageDirectory = 'UserImages/';
const String telescopeDirectory = 'Telescopes/';

const cities = [
  'Dhaka',
  'Chittagong',
  'Khulna',
  'Barisal',
  'Rangpur',
  'Rajshahi',
  'Sylhet',
  'Mymensingh'
];

abstract class OrderSystem {
  static String pending = 'Pending';
  static String processing = 'Processing';
  static String delivered = 'Delivered';
  static String cancelled = 'Cancelled';
  static String returned = 'Returned';
}

abstract class PaymentSystem {
  static String cod = 'Cash on Delivery';
  static String online = 'Online payment';
}