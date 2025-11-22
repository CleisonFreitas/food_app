import 'package:food_app/enums/state_enum.dart';

class PratosState {
  final String? searchedText;
  final StateEnum? status;
  final String? errorMessage;
  final String? termoDePesquisa;

  const PratosState({
    this.searchedText,
    this.status,
    this.errorMessage,
    this.termoDePesquisa,
  });

  PratosState copyWith({
    StateEnum? status,
    String? errorMessage,
    String? termoDePesquisa,
  }) {
    return PratosState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
      termoDePesquisa: termoDePesquisa ?? this.termoDePesquisa,
    );
  }

  bool get initial => status == StateEnum.initial;
  bool get loading => status == StateEnum.loading;
  bool get error => status == StateEnum.error;
  bool get success => status == StateEnum.success;
}
