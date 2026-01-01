part of 'app_pages.dart';

abstract class Routes {
  Routes._();
  static const SPLASH = _Paths.SPLASH;
  static const LOGIN = _Paths.LOGIN;
  static const REGISTER = _Paths.REGISTER;
  static const HOME = _Paths.HOME;
  static const PRODUCT_DETAIL = _Paths.PRODUCT_DETAIL;
  static const CART = _Paths.CART;
  static const ORDERS = _Paths.ORDERS;
  static const ADMIN_DASHBOARD = _Paths.ADMIN_DASHBOARD;
  static const ADMIN_PRODUCTS = _Paths.ADMIN_PRODUCTS;
  static const ADMIN_ORDERS = _Paths.ADMIN_ORDERS;
}

abstract class _Paths {
  _Paths._();
  static const SPLASH = '/splash';
  static const LOGIN = '/login';
  static const REGISTER = '/register';
  static const HOME = '/home';
  static const PRODUCT_DETAIL = '/product-detail';
  static const CART = '/cart';
  static const ORDERS = '/orders';
  static const ADMIN_DASHBOARD = '/admin-dashboard';
  static const ADMIN_PRODUCTS = '/admin-products';
  static const ADMIN_ORDERS = '/admin-orders';
}