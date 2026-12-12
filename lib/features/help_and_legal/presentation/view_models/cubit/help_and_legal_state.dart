part of 'help_and_legal_cubit.dart';

abstract class HelpAndLegalState {}

class HelpAndLegalInitial extends HelpAndLegalState {}

class HelpAndLegalLoading extends HelpAndLegalState {}

class HelpAndLegalLoaded extends HelpAndLegalState {
  final List<Map<String, String>> faqs;
  final String termsContent;
  final String privacyPolicyContent;

  HelpAndLegalLoaded({
    required this.faqs,
    required this.termsContent,
    required this.privacyPolicyContent,
  });
}

class HelpAndLegalError extends HelpAndLegalState {
  final String message;
  HelpAndLegalError(this.message);
}
