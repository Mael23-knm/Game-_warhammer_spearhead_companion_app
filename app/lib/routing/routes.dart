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

  static const String ingame = '/ingame';
  static const String gameLobby = '/gamelobby/:gameId';
  static String gameLobbyPath(String gameId) => '/gamelobby/$gameId';
  static const String whoBegins = '/whobegins/:gameId';
  static String whoBeginsPath(String gameId) => '/whobegins/$gameId';
  static const String phaseScreen = '/phasescreen/:gameId';
  static String phaseScreenPath(String gameId) => '/phasescreen/$gameId';
  static const String ingameFaction = '/ingamefaction/local/:gameId';
  static String ingameFactionPath(String gameId) =>
      '/ingamefaction/local/$gameId';
  static const String ingameFactionOpponent = '/ingamefaction/opponent:gameId';
  static String ingameFactionOpponentPath(String gameId) =>
      '/ingamefaction/opponent/$gameId';

  // Product details route is nested under products
  //static const String productDetails = '/:id'; // works with /:id and with :id

  // Helper method for product details path
  //static String productDetailsPath(int id) => '/products/$id';
}
