import 'package:encrypt/encrypt.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SharedPref {
  static final FlutterSecureStorage _storage = FlutterSecureStorage();

  final _aesKey = Key.fromUtf8('12345678901234567890123456789012');
  final _iv = IV.fromLength(16);

  Future<void> saveData(String key, String value) async {
    final encrypted = _encryptData(value);
    await _storage.write(key: key, value: encrypted);
  }

  Future<String?> getData(String key) async {
    final encrypted = await _storage.read(key: key);
    return encrypted != null ? _decryptData(encrypted) : null;
  }

  String _encryptData(String data) {
    final encrypter = Encrypter(AES(_aesKey));
    return encrypter.encrypt(data, iv: _iv).base64;
  }

  String _decryptData(String encryptedData) {
    final encrypter = Encrypter(AES(_aesKey));
    return encrypter.decrypt64(encryptedData, iv: _iv);
  }

  Future<String?> getToken() async {
    final encrypted = await _storage.read(key: 'token');
    return encrypted != null ? _decryptData(encrypted) : null;
  }

  Future<void> saveToken(String token) async {
    final encrypted = _encryptData(token);
    await _storage.write(key: 'token', value: encrypted);
  }
}
