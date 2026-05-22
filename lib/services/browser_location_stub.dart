class BrowserPosition {
  const BrowserPosition({required this.latitude, required this.longitude});

  final double latitude;
  final double longitude;
}

Future<BrowserPosition?> getBrowserPosition() async => null;
