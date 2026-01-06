import 'package:freezed_annotation/freezed_annotation.dart';

part 'preferences_state.freezed.dart';

// Enum untuk gaya asisten AI
enum AiPersona {
  standard, // Default (Gratis)
  friendly, // Santai (Premium)
  strict,   // Galak (Premium)
  funny,    // Lucu (Premium)
}

@freezed
class PreferencesState with _$PreferencesState {
  const factory PreferencesState({
    @Default(AiPersona.standard) AiPersona selectedPersona,
    @Default(false) bool isProUser, // Status Premium User
    @Default(false) bool isLoading,
  }) = _PreferencesState;
}

