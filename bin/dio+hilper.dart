abstract class UserType {
  gerUserType();
}

class AdminUser implements UserType {
  @override
  gerUserType() {
    return "Admin";
  }
}

class NormalUser implements UserType {
  @override
  gerUserType() {
    return "Normal";
  }
}

class Driver implements UserType {
  @override
  gerUserType() {
    return "Driver";
  }

}
