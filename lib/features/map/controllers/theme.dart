import '../model/theme_res.dart';

import '../services/theme.dart';

class ThemeController {
  final ThemeService themeService;

  ThemeController(this.themeService);

  Future<ThemeListResponse> getThemes() async {
    return await themeService.getThemes();
  }

  Future<void> clickThemePlace(String themeId, String placeId) async {
    await themeService.clickThemePlace(themeId, placeId);
  }
}
