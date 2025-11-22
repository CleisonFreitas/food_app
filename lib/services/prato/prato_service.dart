import 'package:food_app/core/http/api_core.dart';
import 'package:food_app/models/food/prato.dart';
import 'package:food_app/models/paginate/paginate.dart';

class PratoService {
  final _api = ApiCore();

  Future<Paginate<Prato>> buscar(Map<String, dynamic> parametros) async {
    final response = await _api.dio.get(
      '/prato',
      queryParameters: parametros,
    );
    return Paginate<Prato>.fromJson(
      response.data,
      (json) => Prato.fromJson(json),
    );
  }
}