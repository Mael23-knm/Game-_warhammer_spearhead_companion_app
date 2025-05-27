import 'package:warhammer_spearhead_companion_app/domain/gamestate.dart';

abstract class Routes {
  // Base routes
  static const String join = '/join';
  static const String create = '/create';
  static const String wiki = '/wiki';
  static const String factionDetail = '/faction/:factionKey';
  static String factionDetailPath(String factionKey) => '/faction/$factionKey';
  static const String unitDetail = '/unit/:unitKey';
  static String unitDetailPath(String unitKey) => '/unit/$unitKey';
  static const String itemDetail = '/item/:itemKey';
  static String itemDetailPath(String itemKey) => '/item/$itemKey';

  static const String gameLobby = '/:gameState';
  static String gameLobbyPath(GameState gameState) => '/gamelobby/$gameState';
  static const String whoBegins = '/:gameState';
  static String whoBeginsPath(GameState gameState) => '/whobegins/$gameState';
  static const String phaseScreen = '/:gameState';
  static String phaseScreenPath(GameState gameState) =>
      '/phasescreen/$gameState';
  static const String ingameFaction = '/:gameState';
  static String ingameFactionPath(GameState gameState) =>
      '/ingamefaction/$gameState';

  // Product details route is nested under products
  //static const String productDetails = '/:id'; // works with /:id and with :id

  // Helper method for product details path
  //static String productDetailsPath(int id) => '/products/$id';
}
