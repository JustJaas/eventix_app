import 'package:eventix/presentation/helpers/auth_validators.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('email rechaza vacío y formato inválido', () {
    expect(AuthValidators.email(''), isNotNull);
    expect(AuthValidators.email('abc'), isNotNull);
    expect(AuthValidators.email('a@b.com'), isNull);
  });

  test('newPassword exige longitud mínima', () {
    expect(AuthValidators.newPassword('12345'), isNotNull);
    expect(AuthValidators.newPassword('123456'), isNull);
  });

  test('password de login solo exige no estar vacía', () {
    expect(AuthValidators.password(''), isNotNull);
    expect(AuthValidators.password('x'), isNull);
  });

  test('name exige al menos dos caracteres', () {
    expect(AuthValidators.name(' a '), isNotNull);
    expect(AuthValidators.name('Ana'), isNull);
  });
}
