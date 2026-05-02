import 'package:flutter_test/flutter_test.dart';

void main() {
  test('Prueba de lógica de rotación', () {
    const double grados = 90;
    const double expectedRadianes = 1.5707963267948966; // 90° en radianes
    
    final resultado = grados * (3.141592653589793 / 180);
    
    expect(resultado, expectedRadianes);
  });

  test('Prueba de vuelta completa', () {
  const double grados = 360;
  // 360 grados debería ser igual a 0 grados en radianes (una vuelta completa)
  final resultado = (grados % 360) * (3.141592653589793 / 180);
  
  expect(resultado, 0.0);
});
}