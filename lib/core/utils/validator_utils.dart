class ValidatorUtils {
  static String? required(String? value) => value == null || value.isEmpty ? 'Field required' : null;
}
