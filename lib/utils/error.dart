class Error {
  final String code;
  final String message;

  const Error(this.code, this.message);

  static const none = Error("NONE", "");
  static const nullValue = Error("NULL_VALUE", "The value cannot be null");
}
