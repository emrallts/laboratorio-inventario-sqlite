import 'package:flutter_test/flutter_test.dart';
import 'package:inventario_sqlite/models/producto.dart';

void main() {
  test('Producto convierte a Map y recupera sus valores', () {
    const producto = Producto(
      id: 1,
      nombre: 'Cuaderno',
      descripcion: 'Rayado',
      precio: 3.5,
      cantidad: 25,
    );

    final convertido = Producto.fromMap(producto.toMap());

    expect(convertido.id, 1);
    expect(convertido.nombre, 'Cuaderno');
    expect(convertido.descripcion, 'Rayado');
    expect(convertido.precio, 3.5);
    expect(convertido.cantidad, 25);
  });
}
