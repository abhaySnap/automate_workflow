import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// Enum representing every icon in the Julius Baer Mobile design system
/// (Figma frame: Icons, node 1165:37837).
enum AppIconType {
  icoSearch,
  ico247,
  icoNotification,
  icoNoNotification,
  icoArrowDown,
  icoEye,
  icoEyeField,
  icoDotMenu,
  icoTrend,
  icoErrorFilled,
  icoDownArrow,
  icoUpArrow,
  icoClock,
  icoSave,
  icoPlus,
  icoMinus,
  icoEdit,
  icoFilters,
  icoReload,
  icoIpo,
  icoIntraday,
  icoDelete,
  icoCandlestick,
  icoMovingAverages,
  icoTrending,
  icoLocation,
  icoFutures,
  icoOptions,
  icoOptionsScreeners,
  icoFutureHeatMap,
  icoFutureScreeners,
  icoRecent,
  icoBookmark,
  icoSaveSelected,
  icoDrag,
  icoShareHoldings,
  icoFinancials,
  icoPersonaliseDashboard,
  icoCall,
  icoMail,
  icoError,
  icoDoc,
  icoBlock,
  iconCandleSmall,
  icoFaq,
  icons66,
  icoPortalDownload,
  icoTransactionsHistory,
  icoBankBook,
  icoDebtAging,
  icoRealizedGL,
  icoIncomeStatement,
  icoHelpSupport,
  icoAppTour,
  icoPersonalize,
  icoExit,
  icoAccountDetails,
  icoBankDetails,
  icoSecuritySettings,
  icoFaceId,
  icoFingerprint,
  icoArrowDown2,
  icoArrowUp,
  icoSip,
  icoPms,
  icoAif,
  icoSifs,
  icoArrowRight,
  icoLeftArrow,
  icoCross,
  icoEquityMF,
  icoDebtMF,
  icoHybridMF,
  icoSolutionOrientedMF,
  icoIndexFunds,
  icoInternationalFunds,
  icoNfo,
  icoCompareFunds,
  icoSipCalculator,
  icoAddWatchlist,
  icoRearrange,
  icoContactRegister,
}

/// A 24×24 icon widget built from SVG assets extracted from the Julius Baer
/// Figma design system.
///
/// Usage:
/// ```dart
/// AppIcon(type: AppIconType.icoSearch)
/// AppIcon(type: AppIconType.icoNotification, size: 32)
/// ```
class AppIcon extends StatelessWidget {
  const AppIcon({
    super.key,
    required this.type,
    this.size = 24.0,
    this.color,
  });

  final AppIconType type;
  final double size;

  /// Optional tint color applied via [ColorFilter]. When null the SVG's own
  /// colours are used.
  final Color? color;

  static const String _base = 'assets/icons';

  /// Returns the asset path(s) and layout callback for the given [type].
  Widget _buildIcon(BuildContext context) {
    switch (type) {
      // ── Simple single-SVG icons ──────────────────────────────────────────

      case AppIconType.icoSearch:
        return _svg('$_base/ico-search.svg');

      case AppIconType.ico247:
        return _svg('$_base/ico-24-7.svg');

      case AppIconType.icoNotification:
        return _svg('$_base/ico-notification.svg');

      case AppIconType.icoNoNotification:
        return _svg('$_base/ico-no-notification.svg');

      case AppIconType.icoArrowDown:
        return Transform.rotate(
          angle: math.pi,
          child: _svg('$_base/ico-arrow-down-large.svg'),
        );

      case AppIconType.icoEye:
        return _svg('$_base/ico-eye.svg');

      case AppIconType.icoEyeField:
        return _svg('$_base/ico-eye-field.svg');

      case AppIconType.icoDotMenu:
        return _svg('$_base/ico-dot-menu.svg');

      case AppIconType.icoTrend:
        return _svg('$_base/ico-trend.svg');

      // ── Composite: error-filled (background circle + foreground icon) ──
      case AppIconType.icoErrorFilled:
        return Stack(
          alignment: Alignment.center,
          children: [
            SvgPicture.asset(
              '$_base/ico-error-filled-bg.svg',
              width: size * (16 / 24),
              height: size * (16 / 24),
              colorFilter: _colorFilter,
            ),
            SvgPicture.asset(
              '$_base/ico-error-filled-fg.svg',
              width: size,
              height: size,
              colorFilter: _colorFilter,
            ),
          ],
        );

      // ── Composite: down/up arrows (vuesax base + direction overlay) ──────
      case AppIconType.icoDownArrow:
        return Stack(
          alignment: Alignment.center,
          children: [
            _svg('$_base/ico-arrow-up-vuesax.svg'),
            Transform.rotate(
              angle: -math.pi / 2,
              child: _svg('$_base/ico-arrow-down-direction.svg'),
            ),
          ],
        );

      case AppIconType.icoUpArrow:
        return Stack(
          alignment: Alignment.center,
          children: [
            _svg('$_base/ico-arrow-up-vuesax.svg'),
            Transform.rotate(
              angle: math.pi / 2,
              child: _svg('$_base/ico-arrow-up-direction.svg'),
            ),
          ],
        );

      case AppIconType.icoClock:
        return _svg('$_base/ico-clock.svg');

      case AppIconType.icoSave:
        return _svg('$_base/ico-save.svg');

      // ── Plus (horizontal + vertical lines stacked) ───────────────────────
      case AppIconType.icoPlus:
        return Stack(
          alignment: Alignment.center,
          children: [
            SvgPicture.asset(
              '$_base/ico-line-horizontal.svg',
              width: size * (13.5 / 24),
              height: size * (1.5 / 24),
              colorFilter: _colorFilter,
            ),
            SvgPicture.asset(
              '$_base/ico-line-vertical.svg',
              width: size * (1.5 / 24),
              height: size * (13.5 / 24),
              colorFilter: _colorFilter,
            ),
          ],
        );

      case AppIconType.icoMinus:
        return SvgPicture.asset(
          '$_base/ico-line-horizontal.svg',
          width: size * (13.5 / 24),
          height: size * (1.5 / 24),
          colorFilter: _colorFilter,
        );

      case AppIconType.icoEdit:
        return _svg('$_base/ico-edit.svg');

      case AppIconType.icoFilters:
        return _svg('$_base/ico-filters.svg');

      case AppIconType.icoReload:
        return _svg('$_base/ico-reload.svg');

      case AppIconType.icoIpo:
        return _svg('$_base/ico-ipo.svg');

      case AppIconType.icoIntraday:
        return _svg('$_base/ico-intraday.svg');

      case AppIconType.icoDelete:
        return _svg('$_base/ico-delete.svg');

      case AppIconType.icoCandlestick:
        return _svg('$_base/ico-candlestick.svg');

      case AppIconType.icoMovingAverages:
        return _svg('$_base/ico-moving-averages.svg');

      case AppIconType.icoTrending:
        return _svg('$_base/ico-trending.svg');

      case AppIconType.icoLocation:
        return _svg('$_base/ico-location.svg');

      case AppIconType.icoFutures:
        return _svg('$_base/ico-futures.svg');

      case AppIconType.icoOptions:
        return _svg('$_base/ico-options.svg');

      case AppIconType.icoOptionsScreeners:
        return _svg('$_base/ico-screeners-base.svg');

      case AppIconType.icoFutureHeatMap:
        return _svg('$_base/ico-future-heat-map.svg');

      case AppIconType.icoFutureScreeners:
        return _svg('$_base/ico-screeners-base.svg');

      case AppIconType.icoRecent:
        return _svg('$_base/ico-recent.svg');

      case AppIconType.icoBookmark:
        return _svg('$_base/ico-bookmark.svg');

      case AppIconType.icoSaveSelected:
        return _svg('$_base/ico-save-selected.svg');

      case AppIconType.icoDrag:
        return _svg('$_base/ico-drag.svg');

      case AppIconType.icoShareHoldings:
        return _svg('$_base/ico-share-holdings.svg');

      case AppIconType.icoFinancials:
        return _svg('$_base/ico-financials.svg');

      case AppIconType.icoPersonaliseDashboard:
        return _svg('$_base/ico-personalise-dashboard.svg');

      case AppIconType.icoCall:
        return _svg('$_base/ico-call.svg');

      case AppIconType.icoMail:
        return _svg('$_base/ico-mail.svg');

      case AppIconType.icoError:
        return _svg('$_base/ico-error.svg');

      case AppIconType.icoDoc:
        return _svg('$_base/ico-doc.svg');

      case AppIconType.icoBlock:
        return _svg('$_base/ico-block.svg');

      case AppIconType.iconCandleSmall:
        return _svg('$_base/icon-candle-small.svg');

      case AppIconType.icoFaq:
        return _svg('$_base/ico-faq.svg');

      case AppIconType.icons66:
        return _svg('$_base/ico-icons66.svg');

      case AppIconType.icoPortalDownload:
        return _svg('$_base/ico-portal-download.svg');

      case AppIconType.icoTransactionsHistory:
        return _svg('$_base/ico-transactions-history.svg');

      case AppIconType.icoBankBook:
        return _svg('$_base/ico-bank-book.svg');

      case AppIconType.icoDebtAging:
        return _svg('$_base/ico-debt-aging.svg');

      case AppIconType.icoRealizedGL:
        return _svg('$_base/ico-realized-gl.svg');

      case AppIconType.icoIncomeStatement:
        return _svg('$_base/ico-income-statement.svg');

      case AppIconType.icoHelpSupport:
        return _svg('$_base/ico-help-support.svg');

      case AppIconType.icoAppTour:
        return _svg('$_base/ico-app-tour.svg');

      case AppIconType.icoPersonalize:
        return _svg('$_base/ico-personalize.svg');

      case AppIconType.icoExit:
        return _svg('$_base/ico-exit.svg');

      case AppIconType.icoAccountDetails:
        return _svg('$_base/ico-account-details.svg');

      case AppIconType.icoBankDetails:
        return _svg('$_base/ico-bank-details.svg');

      case AppIconType.icoSecuritySettings:
        return _svg('$_base/ico-security-settings.svg');

      case AppIconType.icoFaceId:
        return _svg('$_base/ico-face-id.svg');

      case AppIconType.icoFingerprint:
        return _svg('$_base/ico-fingerprint.svg');

      case AppIconType.icoArrowDown2:
        return Transform.rotate(
          angle: math.pi,
          child: _svg('$_base/ico-arrow-down-small.svg'),
        );

      case AppIconType.icoArrowUp:
        return _svg('$_base/ico-arrow-down-small.svg');

      case AppIconType.icoSip:
        return _svg('$_base/ico-sip.svg');

      case AppIconType.icoPms:
        return _svg('$_base/ico-pms.svg');

      case AppIconType.icoAif:
        return _svg('$_base/ico-aif.svg');

      case AppIconType.icoSifs:
        return _svg('$_base/ico-sifs.svg');

      case AppIconType.icoArrowRight:
        return Transform.rotate(
          angle: math.pi,
          child: _svg('$_base/ico-arrow-left.svg'),
        );

      case AppIconType.icoLeftArrow:
        return _svg('$_base/ico-arrow-left.svg');

      case AppIconType.icoCross:
        return _svg('$_base/ico-cross.svg');

      case AppIconType.icoEquityMF:
        return _svg('$_base/ico-equity-mf-chart.svg');

      case AppIconType.icoDebtMF:
        return _svg('$_base/ico-debt-mf.svg');

      case AppIconType.icoHybridMF:
        return _svg('$_base/ico-hybrid-mf.svg');

      case AppIconType.icoSolutionOrientedMF:
        return _svg('$_base/ico-solution-oriented-mf.svg');

      case AppIconType.icoIndexFunds:
        return _svg('$_base/ico-index-funds.svg');

      case AppIconType.icoInternationalFunds:
        return _svg('$_base/ico-international-funds.svg');

      case AppIconType.icoNfo:
        return _svg('$_base/ico-nfo.svg');

      case AppIconType.icoCompareFunds:
        return _svg('$_base/ico-compare-funds.svg');

      case AppIconType.icoSipCalculator:
        return _svg('$_base/ico-sip-calculator.svg');

      case AppIconType.icoAddWatchlist:
        return _svg('$_base/ico-add-watchlist.svg');

      case AppIconType.icoRearrange:
        return _svg('$_base/ico-rearrange.svg');

      case AppIconType.icoContactRegister:
        return _svg('$_base/ico-contact-register.svg');
    }
  }

  /// Builds an [SvgPicture] constrained to [size]×[size].
  Widget _svg(String assetPath) {
    return SvgPicture.asset(
      assetPath,
      width: size,
      height: size,
      fit: BoxFit.contain,
      colorFilter: _colorFilter,
    );
  }

  ColorFilter? get _colorFilter => color != null
      ? ColorFilter.mode(color!, BlendMode.srcIn)
      : null;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: _buildIcon(context),
    );
  }
}
