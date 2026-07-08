class DefaultLists {
  const DefaultLists._();

  static const String defaultList = 'Default';
  static const String personal = 'Personal';
  static const String shopping = 'Shopping';
  static const String wishlist = 'Wishlist';
  static const String work = 'Work';

  static const List<String> names = [
    defaultList,
    personal,
    shopping,
    wishlist,
    work,
  ];

  static bool isDefault(String name) {
    return names.contains(name);
  }
}