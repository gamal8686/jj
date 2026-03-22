import 'abstrac_single.dart';

abstract class HomeSingle {
  Singleton instance = Singleton();

  void getError();
}

class HomePage implements HomeSingle {
  Singleton instance = Singleton();

  @override
  getError() {
    instance.addError(' home page error');

    print(instance.errorList);
  }
}

class LoginPage implements HomeSingle {
  Singleton instance = Singleton();

  @override
  getError() {
    print(instance.errorList);
    instance.addError(' loginPage error');


  }
}

class RegisterPage implements HomeSingle {
  Singleton instance = Singleton();

  @override
  getError() {
    print(instance.errorList);
    instance.addError('pageRegisterPage error');


  }
}
