import 'package:flutter_bloc/flutter_bloc.dart';
part 'help_and_legal_state.dart';

class HelpAndLegalCubit extends Cubit<HelpAndLegalState> {
  HelpAndLegalCubit() : super(HelpAndLegalInitial());

  List<Map<String, String>> faqs = [];
  String termsContent = '';
  String privacyPolicyContent = '';

  void loadSupportData() {
    emit(
      HelpAndLegalLoaded(
        faqs: faqs,
        termsContent: termsContent,
        privacyPolicyContent: privacyPolicyContent,
      ),
    );
  }
}
