 class Singleton {
  List<String> errorList = [];
  static final Singleton _instance = Singleton._internal();
  factory Singleton() {
    return _instance;
  }
  void addError(String error) {
    errorList.add(error);
  }

  Singleton._internal();
}