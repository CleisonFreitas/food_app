class Paginate<T> {
  static const String paginaAtualJsonKey = 'current_page';
  static const String itensJsonKey = 'data';
  static const String ultimaPaginaJsonKey = 'last_page';
  static const String linksJsonKey = 'links';
  static const String limiteJsonKey = 'per_page';
  static const String totalJsonKey = 'total';

  final int paginaAtual;
  final List<T> itens;
  final int ultimaPagina;
  final int limite;
  final int total;

  Paginate({
    required this.paginaAtual,
    required this.itens,
    required this.limite,
    required this.total,
    required this.ultimaPagina,
  });

  factory Paginate.fromJson(
    Map<String, dynamic> json,
    T Function(Map<String, dynamic>) fromJson,
  ) {
    final itens = json[itensJsonKey];
    final lista =
        (itens is List)
            ? itens
                .map((item) => fromJson(item as Map<String, dynamic>))
                .toList()
            : <T>[];
    return Paginate(
      paginaAtual: json[paginaAtualJsonKey],
      itens: lista,
      limite: json[limiteJsonKey],
      total: json[totalJsonKey],
      ultimaPagina: json[ultimaPaginaJsonKey],
    );
  }

  @override
  String toString() => 'Paginate(paginaAtual: $paginaAtual, itens: $itens)';
}
