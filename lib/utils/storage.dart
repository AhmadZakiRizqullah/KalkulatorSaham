import 'package:shared_preferences/shared_preferences.dart';

class Storage {
  static const _modalKey = 'modal';

  static Future<void> saveModal(double modal) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble(_modalKey, modal);
  }

  static Future<double> getModal() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getDouble(_modalKey) ?? 0.0;
  }
}
