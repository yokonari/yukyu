import 'package:flutter/material.dart';

/// テーマの明度に応じたサーフェス階層を提供する。
extension AppSurfaceColors on ColorScheme {
  /// カードや入力欄など、画面背景より一段上に置くパーツの色。
  Color get raisedSurface =>
      brightness == Brightness.dark ? surfaceContainerHigh : surface;

  /// 画面背景とヘッダーで共有する色。
  Color get backgroundSurface => surfaceContainer;

  /// ドロップダウンなど、一時的に前面へ表示するパーツの色。
  Color get menuSurface =>
      brightness == Brightness.dark ? surfaceContainerHighest : surface;
}

/// アプリ全体で使用する入力値上限の定義
abstract final class AppLimits {
  /// 残日数入力の上限値
  static const int remainingDaysMax = 60;
}

/// アプリ全体で使用する角丸の定義
abstract final class AppRadius {
  /// 小さい角丸（チップ、小さなボタンなど）
  static const double small = 8.0;

  /// 中程度の角丸（アイコンコンテナなど）
  static const double medium = 14.0;

  /// 標準の角丸（入力欄、汎用コンテナなど）
  static const double standard = 16.0;

  /// 標準の角丸（カード、コンテナなど）
  static const double large = 20.0;

  /// 大きい角丸（ボタン、ピルシェイプなど）
  static const double extraLarge = 24.0;

  /// ピル型入力欄などで使う大きめの角丸
  static const double pill = 32.0;

  /// 円形（アバターなど）
  static const double circular = 999.0;

  /// BorderRadius版
  static const BorderRadius smallBorderRadius = BorderRadius.all(
    Radius.circular(small),
  );
  static const BorderRadius mediumBorderRadius = BorderRadius.all(
    Radius.circular(medium),
  );
  static const BorderRadius standardBorderRadius = BorderRadius.all(
    Radius.circular(standard),
  );
  static const BorderRadius largeBorderRadius = BorderRadius.all(
    Radius.circular(large),
  );
  static const BorderRadius extraLargeBorderRadius = BorderRadius.all(
    Radius.circular(extraLarge),
  );
  static const BorderRadius pillBorderRadius = BorderRadius.all(
    Radius.circular(pill),
  );
}

/// アプリ全体で使用するアイコンサイズの定義
abstract final class AppIconSize {
  /// 極小アイコン（インライン表示など）
  static const double extraSmall = 14.0;

  /// 小さいアイコン（リストアイテム内など）
  static const double small = 18.0;

  /// 標準アイコン
  static const double medium = 24.0;

  /// 大きいアイコン
  static const double large = 32.0;

  /// 特大アイコン（ヒーローセクションなど）
  static const double extraLarge = 48.0;
}

/// アプリ全体で使用するスペーシング（余白）の定義
abstract final class AppSpacing {
  /// 極小スペース
  static const double xs = 4.0;

  /// 小さいスペース
  static const double sm = 8.0;

  /// 中程度のスペース
  static const double md = 12.0;

  /// 標準スペース
  static const double lg = 16.0;

  /// 大きいスペース
  static const double xl = 20.0;

  /// 特大スペース
  static const double xxl = 24.0;

  /// 最大スペース
  static const double xxxl = 32.0;
}

/// アニメーション用のデュレーション定義
abstract final class AppDuration {
  /// 素早いアニメーション
  static const Duration fast = Duration(milliseconds: 150);

  /// 標準アニメーション
  static const Duration normal = Duration(milliseconds: 250);

  /// ゆっくりしたアニメーション
  static const Duration slow = Duration(milliseconds: 400);
}
