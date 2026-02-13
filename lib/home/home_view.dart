part of 'home_controller.dart';

class _HomeView extends GetView<HomeController> {
  const _HomeView();

  // ===== PALETTE =====
  static const Color lemon = Color(0xFFFFEBAE);
  static const Color periwinkle = Color(0xFFA7A5FE);
  static const Color darkPurple = Color(0xFF2E2B63);
  static const Color deepPeriwinkle = Color(0xFF5E5ACF);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      appBar: _buildAppBar(isDark),
      body: Obx(
        () => IndexedStack(
          index: controller.currentIndex.value,
          children: controller.pages,
        ),
      ),
      bottomNavigationBar: Obx(
        () => _buildBottomNavBar(theme, isDark),
      ),
    );
  }

  // ================= APP BAR =================

  PreferredSizeWidget _buildAppBar(bool isDark) {
    return AppBar(
      title: Obx(() => Text(_getTitle())),
      centerTitle: true,
      elevation: 0,
      backgroundColor: Colors.transparent,
      flexibleSpace: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: isDark
                ? [darkPurple, deepPeriwinkle]
                : [lemon, periwinkle],
          ),
        ),
      ),
      foregroundColor: isDark ? Colors.white : const Color(0xFF4B4B4B),
    );
  }

  String _getTitle() {
    switch (controller.currentIndex.value) {
      case 0:
        return 'My Agenda';
      case 1:
        return 'AI Summary';
      case 2:
        return 'Profile';
      default:
        return 'Schedule App';
    }
  }

  // ================= BOTTOM NAV =================

  Widget _buildBottomNavBar(ThemeData theme, bool isDark) {
    final selectedColor =
        isDark ? const Color(0xFFB3B1FF) : const Color(0xFF7C7AF8);

    return Container(
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: periwinkle.withValues(alpha: 0.15),
            blurRadius: 20,
            offset: const Offset(0, -5),
          )
        ],
      ),
      child: ClipRRect(
        borderRadius:
            const BorderRadius.vertical(top: Radius.circular(24)),
        child: BottomNavigationBar(
          currentIndex: controller.currentIndex.value,
          onTap: controller.changeTab,
          type: BottomNavigationBarType.fixed,
          backgroundColor:
              isDark ? const Color(0xFF1F1D3A) : const Color(0xFFFFF9E6),
          selectedItemColor: selectedColor,
          unselectedItemColor:
              theme.colorScheme.onSurface.withValues(alpha: 0.4),
          selectedLabelStyle: const TextStyle(
              fontWeight: FontWeight.w600, fontSize: 12),
          unselectedLabelStyle: const TextStyle(
              fontWeight: FontWeight.normal, fontSize: 12),
          elevation: 0,
          items: [
            BottomNavigationBarItem(
              icon: _buildNavIcon(Icons.event_note_outlined, 0),
              activeIcon: _buildNavIcon(
                  Icons.event_note_rounded, 0,
                  isActive: true),
              label: 'Agenda',
            ),
            BottomNavigationBarItem(
              icon: _buildNavIcon(Icons.auto_awesome_outlined, 1),
              activeIcon: _buildNavIcon(
                  Icons.auto_awesome_rounded, 1,
                  isActive: true),
              label: 'Summary',
            ),
            BottomNavigationBarItem(
              icon:
                  _buildNavIcon(Icons.person_outline_rounded, 2),
              activeIcon:
                  _buildNavIcon(Icons.person_rounded, 2,
                      isActive: true),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }

  // ================= NAV ICON =================

  Widget _buildNavIcon(IconData icon, int index,
      {bool isActive = false}) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeOut,
      padding: EdgeInsets.all(isActive ? 10 : 8),
      decoration: BoxDecoration(
        color: isActive
            ? periwinkle.withValues(alpha: 0.18)
            : Colors.transparent,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Icon(
        icon,
        size: isActive ? 26 : 24,
      ),
    );
  }
}
