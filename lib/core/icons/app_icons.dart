import 'package:flutter/widgets.dart';

/// The icons the app uses from the Iconly and Phosphor fonts.
///
/// Both packages extend [IconData], which is a final class in current Flutter,
/// so their Dart code no longer compiles. The fonts still work, and they are all
/// that is needed here.
abstract final class AppIcons {
  static const home = IconData(0xe933,
      fontFamily: 'IconlyLight', fontPackage: 'iconly');
  static const homeBold = IconData(0xe933,
      fontFamily: 'IconlyBold', fontPackage: 'iconly');
  static const settingBold = IconData(0xe94d,
      fontFamily: 'IconlyBold', fontPackage: 'iconly');

  static const books = IconData(0xe758,
      fontFamily: 'PhosphorRegular', fontPackage: 'phosphor_flutter', matchTextDirection: true);
  static const booksBold = IconData(0xe758,
      fontFamily: 'PhosphorBold', fontPackage: 'phosphor_flutter', matchTextDirection: true);
  static const exam = IconData(0xe742,
      fontFamily: 'PhosphorRegular', fontPackage: 'phosphor_flutter', matchTextDirection: true);
  static const examBold = IconData(0xe742,
      fontFamily: 'PhosphorBold', fontPackage: 'phosphor_flutter', matchTextDirection: true);
  static const starFill = IconData(0xe46a,
      fontFamily: 'PhosphorFill', fontPackage: 'phosphor_flutter', matchTextDirection: true);

  static const facebook = IconData(0xe226,
      fontFamily: 'PhosphorRegular', fontPackage: 'phosphor_flutter', matchTextDirection: true);
  static const instagram = IconData(0xe2d0,
      fontFamily: 'PhosphorRegular', fontPackage: 'phosphor_flutter', matchTextDirection: true);
  static const telegram = IconData(0xe5bc,
      fontFamily: 'PhosphorRegular', fontPackage: 'phosphor_flutter', matchTextDirection: true);
  static const linkedin = IconData(0xe2ee,
      fontFamily: 'PhosphorRegular', fontPackage: 'phosphor_flutter', matchTextDirection: true);
}
