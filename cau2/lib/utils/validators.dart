class Validators {
  static String? validateName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Không được để trống";
    }
    return null;
  }
}
