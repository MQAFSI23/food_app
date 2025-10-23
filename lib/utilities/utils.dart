import 'package:flutter/material.dart';

// Ukuran layar saat ini
Size getScreenSize(BuildContext context) {
  return MediaQueryData.fromView(View.of(context)).size;
}

// Warna
const primaryclr = Color(0xFF00C853);
const bgcolor = Colors.black;
const bgcolor2 = Color.fromARGB(255, 64, 64, 64);
const white = Colors.white;

// Breakpoint responsif
const double kMobileBreakpoint = 600.0;

/// Apakah layar saat ini dianggap sebagai 'Mobile'
bool isMobile(BuildContext context) =>
    getScreenSize(context).width < kMobileBreakpoint;

/// Apakah layar saat ini dianggap sebagai 'Tablet/Desktop'
bool isTabletOrDesktop(BuildContext context) =>
    getScreenSize(context).width >= kMobileBreakpoint;