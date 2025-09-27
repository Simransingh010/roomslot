class SubPackageRequestModel {
  final String packageName;
  final double amount;
  final int validationInMonth;
  final String role;
  final int noLedscreen;
  final int noHoarding;
  final int noPackage;
  final int noPremiumSpot;

  SubPackageRequestModel({
    required this.packageName,
    required this.amount,
    required this.validationInMonth,
    required this.role,
    required this.noLedscreen,
    required this.noHoarding,
    required this.noPackage,
    required this.noPremiumSpot,
  });

  @override
  String toString() {
    return 'SubPackageRequestModel(packageName: $packageName, amount: $amount, validationInMonth: $validationInMonth, role: $role, noLedscreen: $noLedscreen, noHoarding: $noHoarding, noPackage: $noPackage, noPremiumSpot: $noPremiumSpot)';
  }
}
