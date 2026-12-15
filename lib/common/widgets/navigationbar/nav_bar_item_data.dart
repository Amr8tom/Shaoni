/// One tab of the bottom navigation bar.
/// [iconPath] is null for the profile tab (it shows the user photo instead).
class NavBarItemData {
  const NavBarItemData({
    required this.index,
    required this.label,
    this.iconPath,
    this.badgeCount = 0,
  });

  /// Position in [NavigationState.screens] (stays the same when a tab is hidden)
  final int index;
  final String label;
  final String? iconPath;
  final int badgeCount;
}
