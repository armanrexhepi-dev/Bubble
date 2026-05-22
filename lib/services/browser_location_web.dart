// ignore_for_file: avoid_web_libraries_in_flutter, deprecated_member_use

import 'dart:async';
import 'dart:html' as html;

import 'browser_location_stub.dart';

Future<BrowserPosition?> getBrowserPosition() {
  final completer = Completer<BrowserPosition?>();

  html.window.navigator.geolocation.getCurrentPosition().then(
    (position) {
      completer.complete(
        BrowserPosition(
          latitude: position.coords!.latitude!.toDouble(),
          longitude: position.coords!.longitude!.toDouble(),
        ),
      );
    },
    onError: (_) => completer.complete(null),
  );

  return completer.future;
}
