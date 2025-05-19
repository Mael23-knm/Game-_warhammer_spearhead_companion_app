abstract class Routes {
  // Base routes
  static const String join = '/join';
  static const String create = '/create';
  static const String wiki = '/wiki';

  // Product details route is nested under products
  //static const String productDetails = '/:id'; // works with /:id and with :id 

  // Helper method for product details path
  //static String productDetailsPath(int id) => '/products/$id';
}