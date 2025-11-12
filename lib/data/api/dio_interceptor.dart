import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:note_app/business_logic/appearance_provider.dart';
import 'package:note_app/business_logic/auth_provider.dart';
import 'package:note_app/data/api/dio_exception.dart';
import 'package:note_app/ui/shared/widgets/alert_dialog.dart';
import 'package:note_app/utils/constants/colors_constants.dart';
import 'package:note_app/utils/routes/router.dart';
import 'package:note_app/utils/themes/text_theme.dart';
import 'package:provider/provider.dart';


class DioInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    print("onRequest dio interceptor");

    AppRouter.navigatorKey.currentContext!
        .read<AppearanceProvider>()
        .loader(true);
    super.onRequest(options, handler);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    print("onResponse dio interceptor");

    AppRouter.navigatorKey.currentContext!
        .read<AppearanceProvider>()
        .loader(false);
    ScaffoldMessenger.of(AppRouter.navigatorKey.currentContext!)
        .showSnackBar(SnackBar(
            backgroundColor: ColorsConst.blue,
            content: Text(
              response.data['message'],
              style: FontStyles.textButtonStyle,
            )));

    super.onResponse(response, handler);
  }

  @override
  void onError(DioError dioError, ErrorInterceptorHandler handler) {
    print("onError dio interceptor");

    AppRouter.navigatorKey.currentContext!
        .read<AppearanceProvider>()
        .loader(false);
    final errorMessage = DioExceptions.fromDioError(dioError).toString();
    if (errorMessage.contains("401")) {
      AppRouter.navigatorKey.currentContext!
          .read<AuthProvider>()
          .refreshToken();
    }
    print(errorMessage);
    showDialog(
      context: AppRouter.navigatorKey.currentContext!,
      builder: (BuildContext context) => AlertDialogCustom(
          icon: Icons.error_outlined, errorMessage: errorMessage),
    );
  }
}
