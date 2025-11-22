import 'package:food_app/models/base_model.dart';

class Prato extends BaseModel {
  static const String idJsonKey = 'id';
  static const String nomeJsonKey = 'nome';
  static const String valorJsonKey = 'valor';
  static const String categoriaJsonKey = 'categoria';
  static const String estabelecimentoIdJsonKey = 'estabelecimento_id';
  static const String createdAtJsonKey = 'created_at';
  static const String updatedAtJsonKey = 'updated_at';

  final int? id;
  final String nome;
  final double valor;
  final String categoria;
  final String? imagem;
  final int estabelecimentoId;
  final String createdAt;
  final String updatedAt;

  Prato({
    this.imagem,
    required this.nome,
    required this.valor,
    required this.categoria,
    required this.estabelecimentoId,
    required this.createdAt,
    required this.updatedAt,
    this.id,
  });

  Map<String, dynamic> toJson() {
    return {
      ...getJsonRelation('id', id),
      'imagem': imagem,
      'nome': nome,
      'categoria': categoria,
      'estabelecimentoId': estabelecimentoId,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
    };
  }

  factory Prato.fromJson(Map<String, dynamic> json) {
    return Prato(
      nome: json[nomeJsonKey],
      valor: json[valorJsonKey],
      categoria: json[categoriaJsonKey],
      estabelecimentoId: json[estabelecimentoIdJsonKey],
      createdAt: json[createdAtJsonKey],
      updatedAt: json[updatedAtJsonKey],
    );
  }
}
