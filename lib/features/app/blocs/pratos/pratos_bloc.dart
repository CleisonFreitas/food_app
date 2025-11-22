import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_app/enums/state_enum.dart';
import 'package:food_app/features/app/blocs/pratos/pratos_event.dart';
import 'package:food_app/features/app/blocs/pratos/pratos_state.dart';
import 'package:food_app/services/prato/prato_service.dart';

class PratosBloc extends Bloc<PratosEvent, PratosState> {
  final _pratoService = PratoService();
  PratosBloc() : super(const PratosState()) {
    on<BuscarPratosEvent>(_onBuscar);
  }

  Future<void> _onBuscar(
    BuscarPratosEvent event,
    Emitter<PratosState> emit,
  ) async {
    try {
      final Map<String, dynamic> query = {
        'filtros': [],
        'orders': [],
        'pesquisa': event.termoDePesquisa
      };
      await _pratoService.buscar(query);
      emit(state.copyWith(status: StateEnum.success, termoDePesquisa: event.termoDePesquisa));
    } on DioException catch (e) {
      final data = e.response?.data;
      emit(
        state.copyWith(status: StateEnum.error, errorMessage: data.toString()),
      );
    }
  }
}
