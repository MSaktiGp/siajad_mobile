import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:siajad_mobile/features/preferences/presentation/cubit/preferences_state.dart';

class PreferencesCubit extends Cubit<PreferencesState> {
  PreferencesCubit() : super(const PreferencesState());

  // Mengubah gaya asisten AI
  void changePersona(AiPersona persona) {
    // Logika pengamanan: Jika user bukan Pro, paksa ke Standard
    if (!state.isProUser && persona != AiPersona.standard) {
      // Idealnya trigger event error atau dialog di UI, tapi di sini kita revert
      emit(state.copyWith(selectedPersona: AiPersona.standard));
    } else {
      emit(state.copyWith(selectedPersona: persona));
    }
  }

  // Simulasi upgrade ke Premium (untuk testing)
  void upgradeToPro() async {
    emit(state.copyWith(isLoading: true));
    await Future.delayed(const Duration(seconds: 2)); // Simulasi network delay
    emit(state.copyWith(isProUser: true, isLoading: false));
  }
}