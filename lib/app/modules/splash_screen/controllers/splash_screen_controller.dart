import 'package:get/get.dart';

import '../../../repo/auth.dart';
import '../../../response/version_checker_response.dart';

class SplashScreenController extends GetxController {

  AuthRepository authRepository = AuthRepository();
  final versionCheckerResponse = Rxn<VersionCheckerResponse>();

  @override
  void onInit() {
    super.onInit();
  }

  versionCheck() async {
    var response = await authRepository.getVersion();
    response.fold(
          (l) {
        print('Failed to fetch version: ${l.message}');
      },
          (r) {
        versionCheckerResponse.value = r;
        print('success: ${r}');
      },
    );
  }


}
