class Common {
  static String? currentAddress;

  static String get displayAddress => currentAddress ?? "Address not available";
}