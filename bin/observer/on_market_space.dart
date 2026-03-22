import 'user.dart';
import 'offer.dart';
import 'product.dart';

class OnMarketSpace{
  final List<User> _users;
  final List<Product> _products;
  final List<Offer> _offers;
  OnMarketSpace({
    List<User>? users,
    List<Product>? products,
    List<Offer>? offers,
  })  : _users = users ?? [],
        _products = products ?? [],
        _offers = offers ?? [];

  List<Offer> get offers => _offers;

  List<Product> get products => _products;

  List<User> get users => _users;
  void addUser(User user) {
    users.add(user);
  }
  void addProduct(Product product) {
    products.add(product);
    notifyProduct(product);
  }
  void notifyProduct(Product product) {
    for (var user in users) {
      if (!user.isSubscribeProduct) {
        continue;
      }
      user.notify(product);
    }
  }
  void addOffer(Offer offer) {
    offers.add(offer);
    notifyOffer(offer);
}
void notifyOffer(Offer offer) {
    for (var user in users) {
      if (!user.isSubscribeOffer) {
        continue;
      }
      user.notifyOffer(offer);
    }
  }
}



