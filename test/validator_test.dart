import 'package:flutter_test/flutter_test.dart';
import 'package:unit_testing/utils/validator.dart'; 

void main() {
  group('Email Validation', () {
    test('Email valid harus true', () {
      expect(isValidEmail('contoh@email.com'), true); 
    });

    test('Email invalid harus false', () {
      expect(isValidEmail('salah@'), false); 
    });

    test('Email kosong harus false', () {
      expect(isValidEmail(''), false); 
    });
  });
}