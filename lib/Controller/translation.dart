
import 'package:get/route_manager.dart';
import 'package:ouron/Components/HelperForTranslation/ar.dart';
import 'package:ouron/Components/HelperForTranslation/en.dart';

class Translation implements Translations {
  @override
  Map<String, Map<String, String>> get keys => {
    'en': en,
    'ar': ar
  };
}
