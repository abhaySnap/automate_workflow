import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

enum BottomNavigationTab {
  home,
  portfolio,
  invest,
  reports,
  more,
}

class BottomNavigation extends StatelessWidget {
  const BottomNavigation({
    super.key,
    this.activeTab = BottomNavigationTab.home,
    this.onTabChanged,
  });

  final BottomNavigationTab activeTab;
  final ValueChanged<BottomNavigationTab>? onTabChanged;

  // --- Asset paths (hash-named SVGs written by Figma MCP) ---
  static const _icoHome =
      'assets/icons/52d7a20cd19efe545be843493050ae9118b1e2f7.svg';
  static const _icoHomeActive =
      'assets/icons/baba158add6d64d3ce8446e994d65fb054105227.svg';
  static const _icoPortfolio =
      'assets/icons/f55fb3d43b2f036c33213918a6f28e80aedb2eb8.svg';
  static const _icoPortfolioActive =
      'assets/icons/aab57de452856cd6c57f3c9dd05f882df2dcf6ef.svg';
  static const _icoInvest =
      'assets/icons/8af938b2017fa4a26bb7f8ee0a56465222e215b4.svg';
  static const _icoInvestCircle =
      'assets/icons/197abed13fd71186a6991b36fd4fab5cf73b1eec.svg';
  static const _icoInvestActiveArrows =
      'assets/icons/4dcf4a994bdfc706aa6e2b238945efe2573d9161.svg';
  static const _icoReports =
      'assets/icons/59df564297b4466ecbee375493af359ad588909a.svg';
  static const _icoReportsActive =
      'assets/icons/3a361781e2776f9681f7ca77652a7ee214331b59.svg';
  static const _icoMore =
      'assets/icons/909e6a6b281452e04274abbe0d74db86b9e25845.svg';
  static const _icoMoreActive =
      'assets/icons/2201ae3b93497ab3fbd1b5522a5c6e3ce06098a2.svg';

  // --- Design tokens ---
  static const _activeColor = Color(0xFF2A3569);
  static const _inactiveColor = Color(0xFF888FAC);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 72,
      decoration: const BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            offset: Offset(0, -4),
            blurRadius: 34,
            spreadRadius: 0,
            color: Color(0x0F000000), // rgba(0,0,0,0.06)
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          _buildTab(
            BottomNavigationTab.home,
            'Home',
            _icoHome,
            _icoHomeActive,
          ),
          _buildTab(
            BottomNavigationTab.portfolio,
            'Portfolio',
            _icoPortfolio,
            _icoPortfolioActive,
          ),
          _buildInvestTab(),
          _buildTab(
            BottomNavigationTab.reports,
            'Reports',
            _icoReports,
            _icoReportsActive,
          ),
          _buildTab(
            BottomNavigationTab.more,
            'More',
            _icoMore,
            _icoMoreActive,
          ),
        ],
      ),
    );
  }

  Widget _buildTab(
    BottomNavigationTab tab,
    String label,
    String inactiveIcon,
    String activeIcon,
  ) {
    final isActive = activeTab == tab;
    return Expanded(
      child: GestureDetector(
        onTap: () => onTabChanged?.call(tab),
        behavior: HitTestBehavior.opaque,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(17, 10, 17, 10),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SvgPicture.asset(
                isActive ? activeIcon : inactiveIcon,
                width: 20,
                height: 20,
              ),
              const SizedBox(height: 5),
              Text(
                label,
                style: TextStyle(
                  fontFamily: isActive
                      ? 'VerlagSSmforBaer-Bold'
                      : 'VerlagSSmforBaer-Regular',
                  fontSize: 11,
                  height: 14 / 11,
                  color: isActive ? _activeColor : _inactiveColor,
                  fontWeight:
                      isActive ? FontWeight.w700 : FontWeight.w400,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInvestTab() {
    final isActive = activeTab == BottomNavigationTab.invest;
    return Expanded(
      child: GestureDetector(
        onTap: () => onTabChanged?.call(BottomNavigationTab.invest),
        behavior: HitTestBehavior.opaque,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(17, 10, 17, 10),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (isActive) _buildInvestActiveIcon() else _buildInvestInactiveIcon(),
              const SizedBox(height: 5),
              Text(
                'Invest',
                style: TextStyle(
                  fontFamily: isActive
                      ? 'VerlagSSmforBaer-Bold'
                      : 'VerlagSSmforBaer-Regular',
                  fontSize: 11,
                  height: 14 / 11,
                  color: isActive ? _activeColor : _inactiveColor,
                  fontWeight:
                      isActive ? FontWeight.w700 : FontWeight.w400,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInvestInactiveIcon() {
    return SvgPicture.asset(_icoInvest, width: 20, height: 20);
  }

  /// Renders the special floating circle with white arrows for the active Invest tab.
  ///
  /// The Figma design uses a 68×68 SVG circle that intentionally overflows a
  /// 48×48 container: −6 px top, −10 px each side, −14 px bottom.  The white
  /// arrows sit at the circle's horizontal centre, 14 px from the container's
  /// bottom edge.
  Widget _buildInvestActiveIcon() {
    return SizedBox(
      width: 48,
      height: 48,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // Dark-blue circle: overflows the 48×48 box on all sides
          Positioned(
            top: -6,
            left: -10,
            right: -10,
            bottom: -14,
            child: SvgPicture.asset(_icoInvestCircle, fit: BoxFit.fill),
          ),
          // White arrows: centred horizontally, 14 px above container bottom
          Positioned(
            bottom: 14,
            left: 0,
            right: 0,
            child: Center(
              child: SizedBox(
                width: 20,
                height: 20,
                child: SvgPicture.asset(_icoInvestActiveArrows),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
