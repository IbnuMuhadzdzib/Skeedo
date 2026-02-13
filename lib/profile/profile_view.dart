part of 'profile_controller.dart';

class _ProfileView extends GetView<ProfileController> {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeroSection(theme, isDark),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(20),
                children: [
                  _buildStatsSection(theme),
                  const SizedBox(height: 32),
                  _buildSettingsSection(theme),
                  const SizedBox(height: 32),
                  _buildDataSection(theme),
                  const SizedBox(height: 32),
                  _buildAppInfo(theme),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  // ================= HERO =================

  Widget _buildHeroSection(ThemeData theme, bool isDark) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 32),
      width: double.infinity,
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF111827) : const Color(0xFFF3F4F6),
        borderRadius: const BorderRadius.vertical(
          bottom: Radius.circular(32),
        ),
      ),
      child: Column(
        children: [
          Container(
            width: 90,
            height: 90,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                colors: [
                  theme.colorScheme.primary,
                  theme.colorScheme.primary.withValues(alpha: 0.6),
                ],
              ),
            ),
            child: const Icon(Icons.person, size: 48, color: Colors.white),
          ),
          const SizedBox(height: 16),
          Text(
            "Schedule User",
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            "Productive & Organized",
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
            ),
          ),
        ],
      ),
    );
  }

  // ================= STATS =================

  Widget _buildStatsSection(ThemeData theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Your Activity",
          style: theme.textTheme.titleMedium
              ?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 16),
        Obx(
          () => Row(
            children: [
              Expanded(
                child: _GlassStat(
                  label: "Total",
                  value: controller.totalAgendas.value.toString(),
                  icon: Icons.event_note,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _GlassStat(
                  label: "Upcoming",
                  value: controller.upcomingAgendas.value.toString(),
                  icon: Icons.trending_up,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _GlassStat(
                  label: "Past",
                  value: controller.pastAgendas.value.toString(),
                  icon: Icons.history,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // ================= SETTINGS =================

  Widget _buildSettingsSection(ThemeData theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Appearance",
          style: theme.textTheme.titleMedium
              ?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 16),
        _ModernCard(
          child: Obx(
            () => ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.palette_outlined),
              title: const Text("Theme Mode"),
              subtitle: Text(
                _getThemeModeText(ProfileController.themeMode.value),
              ),
              trailing: const Icon(Icons.keyboard_arrow_down),
              onTap: () => _showThemePicker(theme),
            ),
          ),
        ),
      ],
    );
  }

  // ================= DATA =================

  Widget _buildDataSection(ThemeData theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Data",
          style: theme.textTheme.titleMedium
              ?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 16),
        _ModernCard(
          child: Column(
            children: [
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.storage_outlined),
                title: const Text("Local Storage"),
                subtitle: const Text("All data saved on device"),
              ),
              const Divider(),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading:
                    const Icon(Icons.delete_outline, color: Colors.red),
                title: const Text(
                  "Clear All Data",
                  style: TextStyle(color: Colors.red),
                ),
                subtitle:
                    const Text("Remove everything permanently"),
                onTap: controller.clearAllData,
              ),
            ],
          ),
        ),
      ],
    );
  }

  // ================= APP INFO =================

  Widget _buildAppInfo(ThemeData theme) {
    return Center(
      child: Column(
        children: [
          const SizedBox(height: 20),
          Text(
            "Schedule App",
            style: theme.textTheme.titleMedium
                ?.copyWith(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 4),
          Text(
            "Version 1.0.0",
            style: theme.textTheme.bodySmall?.copyWith(
              color:
                  theme.colorScheme.onSurface.withValues(alpha: 0.5),
            ),
          ),
        ],
      ),
    );
  }

  // ================= THEME PICKER =================

  void _showThemePicker(ThemeData theme) {
    Get.bottomSheet(
      Container(
        decoration: BoxDecoration(
          color: theme.scaffoldBackgroundColor,
          borderRadius: const BorderRadius.vertical(
            top: Radius.circular(24),
          ),
        ),
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: theme.dividerColor,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              "Choose Theme",
              style: theme.textTheme.titleLarge
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),
            _themeOption(theme, "System Default", ThemeMode.system,
                Icons.brightness_auto),
            _themeOption(
                theme, "Light", ThemeMode.light, Icons.light_mode),
            _themeOption(
                theme, "Dark", ThemeMode.dark, Icons.dark_mode),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _themeOption(ThemeData theme, String title,
      ThemeMode mode, IconData icon) {
    final isSelected =
        ProfileController.themeMode.value == mode;

    return ListTile(
      leading: Icon(
        icon,
        color: isSelected ? theme.colorScheme.primary : null,
      ),
      title: Text(
        title,
        style: TextStyle(
          fontWeight:
              isSelected ? FontWeight.w600 : FontWeight.normal,
          color:
              isSelected ? theme.colorScheme.primary : null,
        ),
      ),
      trailing: isSelected
          ? Icon(Icons.check,
              color: theme.colorScheme.primary)
          : null,
      onTap: () {
        controller.setThemeMode(mode);
        Get.back();
      },
    );
  }

  String _getThemeModeText(ThemeMode mode) {
    switch (mode) {
      case ThemeMode.light:
        return "Light";
      case ThemeMode.dark:
        return "Dark";
      default:
        return "System Default";
    }
  }
}

// ================= MODERN CARD =================

class _ModernCard extends StatelessWidget {
  final Widget child;

  const _ModernCard({required this.child});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest
            .withValues(alpha: 0.4),
        borderRadius: BorderRadius.circular(20),
      ),
      child: child,
    );
  }
}

// ================= STAT CARD =================

class _GlassStat extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;

  const _GlassStat({
    required this.label,
    required this.value,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color:
            theme.colorScheme.primary.withValues(alpha: 0.08),
      ),
      child: Column(
        children: [
          Icon(icon, color: theme.colorScheme.primary),
          const SizedBox(height: 10),
          Text(
            value,
            style: theme.textTheme.titleLarge
                ?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          Text(label, style: theme.textTheme.bodySmall),
        ],
      ),
    );
  }
}
