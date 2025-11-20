/// Será utilizado por diversos blocs para indicar estado
/// diferentes estados(SUCCESS, ERROR, LOADING);
enum StateEnum {
  initial, success, error, loading;

  bool get isInitial => this == initial;
  bool get isSuccess => this == success;
  bool get isErro => this == error;
  bool get isLoading => this == loading;
}