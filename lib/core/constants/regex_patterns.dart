class RegexPatterns {
  static const String emailPattern = r'^[^@]+@[^@]+\.[^@]+$';
  static const String passwordPattern = 
      r'^(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]{8,}$';
}
