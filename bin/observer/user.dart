import 'product.dart';
import 'offer.dart';

class User{
  final String _name;
  final bool _isSubscribeProduct;
  final bool _isSubscribeOffer;

  String get name => _name;

  bool get isSubscribeProduct => _isSubscribeProduct;

  bool get isSubscribeOffer => _isSubscribeOffer;

  User(this._name, this._isSubscribeProduct, this._isSubscribeOffer);
  void notify(Product product) {
    print(
      'Notifying ${name} about new product: ${product.name} at price ${product.price}',
    );
  }
  void notifyOffer(Offer offer) {
    print(
      'Notifying ${name} about new offer: ${offer.message}',
    );
  }
}