import 'package:equatable/equatable.dart';

class LogoutState extends Equatable {
  const LogoutState({
    this.isLoading = false,
    this.errorMessage,
    this.isLoggedOut = false,
  });

  final bool isLoading;
  final String? errorMessage;
  final bool isLoggedOut;

  LogoutState copyWith({
    bool? isLoading,
    String? errorMessage,
    bool? isLoggedOut,
    bool clearError = false,
  }) {
    return LogoutState(
      isLoading: isLoading ?? this.isLoading,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
      isLoggedOut: isLoggedOut ?? this.isLoggedOut,
    );
  }

  @override
  List<Object?> get props => [isLoading, errorMessage, isLoggedOut];
}
