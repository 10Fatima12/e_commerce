import 'package:get/get.dart';
import '../../../../../../app/core/theme/data/models/services/firebase_service.dart';
import '../../../../../../app/core/theme/routes/app_pages.dart';

class SplashController extends GetxController {
  final FirebaseService _firebaseService = Get.find();

  @override
  void onInit() {
    super.onInit();
    print("SplashController initialized");
    _navigateToNextScreen();
  }

  void _navigateToNextScreen() async {
    print("Starting 3 sec delay...");
    await Future.delayed(const Duration(seconds: 7));
    print("Delay finished");

    try {
      var currentUser = _firebaseService.currentUser;
      print("Current user: $currentUser");

      if (currentUser != null) {
        print("Fetching user data...");
        var userData = await _firebaseService.getUserData(currentUser.uid);
        print("User data fetched: $userData");

        if (userData?.isAdmin == true) {
          print("Navigating to Admin Dashboard");
          Get.offAllNamed(Routes.ADMIN_DASHBOARD);
        } else {
          print("Navigating to Home Screen");
          Get.offAllNamed(Routes.HOME);
        }
      } else {
        print("No user logged in, navigating to Login");
        Get.offAllNamed(Routes.LOGIN);
      }
    } catch (e) {
      print("Error in SplashController navigation: $e");
      Get.offAllNamed(Routes.LOGIN);
    }
  }
}
