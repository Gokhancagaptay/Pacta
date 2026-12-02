import 'package:flutter_native_contact_picker/flutter_native_contact_picker.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// Rehberden kişi seçimi: telefonun kendi kişi seçicisi açılır (Android'de
// ACTION_PICK). Uygulama rehbere okuma izni istemez ve rehberin tamamını
// görmez; yalnızca kullanıcının seçtiği kişinin adı gelir. Telefon
// numarası kullanılmaz ve saklanmaz.

/// Seçilen kişinin adı; seçim yapılmadıysa ya da adı yoksa null.
typedef ContactNamePicker = Future<String?> Function();

/// Testlerde değiştirilir.
final contactNamePickerProvider = Provider<ContactNamePicker>(
  (ref) => () async {
    final contact = await FlutterNativeContactPicker().selectContact();
    return cleanContactName(contact?.fullName);
  },
);

/// Rehberdeki adı defter adına uygun hâle getirir: boşluklar sadeleşir,
/// en fazla 80 karakter (özel defter adı sınırı); boşsa null.
String? cleanContactName(String? raw) {
  final name = (raw ?? '').replaceAll(RegExp(r'\s+'), ' ').trim();
  if (name.isEmpty) return null;
  return name.length > 80 ? name.substring(0, 80).trimRight() : name;
}
