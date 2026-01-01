import 'package:get/get.dart';
import '../../../../../../app/core/theme/modules/splash/splash_binding.dart';
import '../../../../../../app/core/theme/modules/splash/splash_view.dart';
import '../../../../../../app/core/theme/modules/splash/auth/auth_binding.dart';
import '../../../../../../app/core/theme/modules/splash/auth/login_view.dart';
import '../../../../../../app/core/theme/modules/splash/auth/register_view.dart';
import '../../../../../../app/core/theme/modules/splash/home/home_binding.dart';
import '../../../../../../app/core/theme/modules/splash/home/home_view.dart';
import '../../../../../../app/core/theme/modules/splash/product/product_detail_binding.dart';
import '../../../../../../app/core/theme/modules/splash/product/product_detail_view.dart' hide ProductDetailBinding;
import '../../../../../../app/core/theme/modules/splash/cart/cart_binding.dart';
import '../../../../../../app/core/theme/modules/splash/cart/cart_view.dart';
import '../../../../../../app/core/theme/modules/splash/orders/orders_binding.dart';
import '../../../../../../app/core/theme/modules/splash/orders/orders_view.dart' hide OrdersBinding;
import '../../../../../../app/core/theme/modules/splash/admin/admin_binding.dart';
import '../../../../../../app/core/theme/modules/splash/admin/admin_dashboard_view.dart';
import '../../../../../../app/core/theme/modules/splash/admin/product_management_view.dart';
import '../../../../../../app/core/theme/modules/splash/admin/order_management_view.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const INITIAL = Routes.SPLASH;

  static final routes = [
    GetPage(
      name: _Paths.SPLASH,
      page: () =>   SplashView(),
      binding: SplashBinding(),
      transition: Transition.fade,
    ),
    GetPage(
      name: _Paths.LOGIN,
      page: () => const LoginView(),
      binding: AuthBinding(),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: _Paths.REGISTER,
      page: () => const RegisterView(),
      binding: AuthBinding(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: _Paths.HOME,
      page: () => const HomeView(),
      binding: HomeBinding(),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: _Paths.PRODUCT_DETAIL,
      page: () => const ProductDetailView(),
      binding: ProductDetailBinding(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: _Paths.CART,
      page: () => const CartView(),
      binding: CartBinding(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: _Paths.ORDERS,
      page: () => const OrdersView(),
      binding: OrdersBinding(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: _Paths.ADMIN_DASHBOARD,
      page: () => const AdminDashboardView(),
      binding: AdminBinding(),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: _Paths.ADMIN_PRODUCTS,
      page: () => const ProductManagementView(),
      binding: AdminBinding(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: _Paths.ADMIN_ORDERS,
      page: () => const OrderManagementView(),
      binding: AdminBinding(),
      transition: Transition.rightToLeft,
    ),
  ];
}