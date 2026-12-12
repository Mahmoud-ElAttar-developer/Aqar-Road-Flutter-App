enum PasswordStrength {
  none,
  weak,
  fair,
  good,
  strong;

  int get level => index;
}

class PasswordStrengthEvaluator {
  PasswordStrengthEvaluator._();

  static PasswordStrength evaluate(String password) {
    if (password.isEmpty) return PasswordStrength.none;

    int score = 0;

    if (password.length >= 8) score++;

    if (RegExp(r'[A-Z]').hasMatch(password) &&
        RegExp(r'[a-z]').hasMatch(password)) {
      score++;
    }

    if (RegExp(r'[0-9]').hasMatch(password)) score++;

    if (RegExp(r'[^A-Za-z0-9]').hasMatch(password)) score++;

    return PasswordStrength.values[score < 1 ? 1 : score];
  }
}
