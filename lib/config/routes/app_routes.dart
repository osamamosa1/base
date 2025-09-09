import 'package:almottaheda/features/payment/presentation/screens/my_cart_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../features/home/presentation/screens/home_screen.dart';
import '/core/params/auth_params.dart';
import '/features/auth/domain/entities/ads_entity.dart';
import '/features/auth/presentation/cubit/ads_cubit/ads_cubit.dart';
import '/features/auth/presentation/cubit/login/login_cubit.dart';
import '/features/auth/presentation/cubit/user_register_cubit/user_register_cubit.dart';
import '/features/auth/presentation/cubit/verify_otp/verify_otp_cubit.dart';
import '/features/auth/presentation/screen/on_boarding_screen.dart';
import '/features/auth/presentation/screen/otp_screen.dart';
import '/features/auth/presentation/screen/success_change_pass_screen.dart';
import '/features/notifications/presentation/cubits/notifications_cubit/notifications_cubit.dart';
import '/features/notifications/presentation/screens/notification_screen.dart';
import '/features/profile/presentation/cubit/edit_profile_cubit/edit_profile_cubit.dart';
import '/features/profile/presentation/screens/more_screen.dart';
import '/features/profile/presentation/screens/profile_screen.dart';
import '/features/settings/domain/entity/sales_recipe_entity.dart';
import '/features/settings/presentaion/screens/contactus_first_screen.dart';
import '/features/settings/presentaion/screens/my_profile_screen.dart';
import '/features/settings/presentaion/screens/recipe_details.dart';
import '/features/vendor_sales_returns/presentaion/cubit/vendor_returns_cubit/vendor_returns_cubit.dart';
import '/features/vendor_sales_returns/presentaion/cubit/vendor_returns_details_cubit/vendor_returns_details_cubit.dart';
import '/features/vendor_sales_returns/presentaion/cubit/vendor_sales_cubit/vendor_sales_cubit.dart';
import '/features/vendor_sales_returns/presentaion/cubit/vendor_sales_details_cubit/vendor_sales_details_cubit.dart';
import '/features/vendor_sales_returns/presentaion/screens/vendor_return_detail_screen.dart';
import '/features/vendor_sales_returns/presentaion/screens/vendor_return_screen.dart';
import '/features/vendor_sales_returns/presentaion/screens/vendor_sales_details_screen.dart';
import '/features/vendor_sales_returns/presentaion/screens/vendor_sales_screen.dart';
import '../../core/utils/app_strings.dart';
import '../../core/widgets/slider_photo.dart';
import '../../features/auth/presentation/screen/confirm_reset_password_screen.dart';
import '../../features/auth/presentation/screen/failed_otp_screen.dart';
import '../../features/auth/presentation/screen/forget_password_screen.dart';
import '../../features/auth/presentation/screen/login_screen.dart';
import '../../features/auth/presentation/screen/register_screen.dart';
import '../../features/auth/presentation/screen/splash_screen.dart';
import '../../features/auth/presentation/screen/success_otp_screen.dart';
import '../../features/auth/presentation/screen/tearms_condations_screen.dart';
import '../../features/auth/presentation/screen/verification_reset_password_screen.dart';
import '../../features/profile/presentation/screens/about_app_screen.dart';
import '../../features/profile/presentation/screens/privacy_policy_screen.dart';
import '../../features/settings/presentaion/screens/change_password_screen.dart';
import '../../features/settings/presentaion/screens/contact_us_screen.dart';
import '../../features/tabbar/presentation/screens/main_page.dart';
import '../../injection_container.dart';

class Routes {
  static const String initialRoute = '/';
  static const String landingPageRoute = '/LandingPage';
  static const String loginScreenRoute = '/LoginScreen';
  static const String onBoardingRoute = '/onBoardingScreen';
  static const String emailLoginScreenRoute = '/EmailLoginScreen';
  static const String registerScreenRoute = '/RegisterScreen';
  static const String acceptTermeRegisterRoute = '/AcceptTermeRegisterScreen';
  static const String verificationMobileScreenRoute =
      '/VerificationMobileScreen';
  static const String verificationEmailScreenRoute = '/VerificationEmailScreen';
  static const String verificationResetPasswordScreenRoute =
      '/VerificationResetPasswordScreen';
  static const String confirmResetPasswordScreenRoute =
      '/ConfirmResetPasswordScreen';
  static const String flowScreenRoute = '/FlowScreen';
  static const String reviewMyDataScreenRoute = '/ReviewMyDataScreen';
  static const String editMyDataScreenRoute = '/EditMyDataScreen';
  static const String mainPageRoute = '/MainPage';
  static const String changeLanguageRoute = '/ChangeLanguage';
  static const String saveClinicRoute = '/SaveClinicScreen';
  static const String clinicsRoute = '/ClinicsScreen';
  static const String clinicDetailsRoute = '/ClinicDetailsScreen';
  static const String bioScreenRoute = '/BioScreen';
  static const String editBioScreenRoute = '/EditBioScreen';
  static const String doctorTitleScreenRoute = '/DoctorTitleScreen';
  static const String editDoctorTitleScreenRoute = '/EditDoctorTitleScreen';
  static const String callsRoute = '/CallsScreen';
  static const String saveCallsRoute = '/SaveCallsScreen';

  //Added by Mmoheammed
  static const String qrScannerScreenRoute = '/QRScannerScreen';

  static const String medicalHistoryRoute = '/MyMedicalHistoryScreen';

  static const String saveMedicalHistoryRoute = '/SaveMyMedicalHistoryScreen';
  static const String addFollowUpScreenRoute = '/AddFollowUpScreen';
  static const String medHistoryFilterScreenRoute = '/MedHistoryFiltersScreen';

  static const String storyPreviewRoute = '/StoryPreviewScreen';
  static const String storyVideoRoute = '/StoryVideoScreen';
  static const String fullPhotoRoute = '/FullPhoto';
  static const String gallaryFullPhotoRoute = '/GallaryFullPhoto';
  static const String addGallaryPhotoRoute = '/AddGallaryPhotoRoute';
  static const String photoListRoute = '/PhotoList';
  static const String walletScreenRoute = '/walletScreenRoute';
  static const String walletRequestScreenRoute = '/WalletRequestScreenRoute';
  static const String walletDetailsScreenRoute = '/WalletDetailsScreenRoute';
  static const String walletHistoryScreenRoute = '/walletHistoryScreenRoute';
  static const String bankAccountsScreenRoute = '/BankAccountsScreen';
  static const String addBankAccountScreenRoute = '/AddBankAccountScreen';
  static const String hospitalInvitationsRoute = '/HospitalInvitationsScreen';
  static const String hospitalInvitationDetailsRoute =
      '/HospitalInvitationDetailsScreen';
  static const String otpAuthRoute = '/OtpAuthScreen';
  static const String successChangePassRoute = '/SuccessChangePassScreen';
  static const String notificationsScreenRoute = '/NotificationsScreen';
  static const String cartScreenRoute = '/CartScreen';
  static const String laundryDetailsScreenRoute = '/LaundryDetailsScreen';
  static const String orderingProcessRoute = '/OrderingProcessScreen';
  static const String orderAddressScreenRoute = '/OrderAddressScreen';

  static const String paymentScreenRoute = '/PaymentScreen';
  static const String orderCompletedScreenRoute = '/OrderCompletedScreen';
  static const String onlinePaymentRoute = '/OnlinePaymentScreen';

  static const String messagesRoute = '/MessagesScreen';

  //laundry

  static const String laundryAddServiceScreenRoute =
      '/LaundryAddServiceScreenRoute';
  static const String laundrySelectCatRoute = '/laundrySelectCategoryScreen';
  static const String laundrySelectSubCatRoute =
      '/laundrySelectSubCategoryScreen';
  static const String publucQuationRoute = '/PublucQuationScreen';
  static const String callCenterRoute = '/CallCenterScreen';
  static const String privacyPolicyRoute = '/PrivacyPolicyScreen';
  static const String aboutUsRoute = '/AboutUsScreen';

  static const String registerRoute = '/RegisterScreen';

  static const String newWasherRegisterSecondStepRoute =
      '/NewWasherRegisterSecondStepScreen';
  static const String newWasherRegisterTheardStepRoute =
      '/NewWasherRegisterTheardStepScreen';
  static const String myOrederDetailsRoute = '/MyOrederDetailsScreen';
  static const String orderMapRoute = '/OrderMapScreen';
  static const String newOrderMapRoute = '/NewOrderMapScreen';
  static const String laundryOrderDetailsRoute = '/LaundryOrderDetailsScreen';

  //delivery routes
  static const String deleviryOrderDetails = '/orderDetails';
  static const String viewAllWashersRoutes = '/ViewAllWashersScreen';
  static const String newAddAddressRoute = '/NewAddAddressScreen';
  static const String contactUsRoute = '/ContactUsScreen';
  static const String contactUsFirstScreenRoute = '/ContactUsFirstScreen';

  static const String aboutAppRoute = '/AboutAppScreen';
  static const String newDelegateOrderDetailsRoute =
      '/NewDelegateOrderDetailsScreen';

  static const String carsScreenRoute = '/HomeScreen';
  static const String mapScreenRoute = '/MapScreen';
  static const String sortingSreenRoute = '/SortingSreen';
  static const String carDetailsScreenRoute = '/CarDetailsScreen';
  static const String profileScreenRoute = '/ProfileScreen';
  static const String editProfileScreenRoute = '/EditProfileScreen';
  static const String calnederScreemRoute = '/CalnederScreem';
  static const String newMapScreenRoute = '/NewMapScreen';
  static const String forgetPasswordScreenRoute = '/ForgetPasswordScreen';
  static const String tearmsAndCondationsAuthScreenRoute =
      '/TearmsAndCondationsAuthScreenScreen';
  static const String successOtpScreenRoute = '/SuccessOtpScreenScreen';
  static const String failedOtpScreenRoute = '/FailedOtpScreenScreen';
  static const String changePasswordRoute = '/changePasswordScreen';
  //---------------------added by ali
  static const String communicationItemSliver = '/CommunicationItemDetails';
  static const String friendRequests = '/friendRequests';
  static const String moreScreen = '/MoreScreen';
  static const String salesReceipts = '/SalesReceipts';
  static const String receiptsDetailsScreen = '/SalesReceiptsDetails';
  static const String vendorSalesDetailsRoute = '/VendorSalesDetailsScreen';
  static const String vendorReturnsDetailsRoute = '/VendorReturnsDetailsScreen';
  static const String returnsDetailsRoute = '/ReturnInvoicesListDetailsScreen';

  static const String returnReceiptsScreen = '/returnReceiptsScreen';
  static const String monthPaymentsScreen = '/monthPaymentsScreen';
  static const String termReturnsScreen = '/monthReturnsScreen';

  static const String addSaleProcessRoute = '/addSaleScreen';
  static const String addReturnProcessScreen = '/addReturnProcessScreen';
  static const String salesCartScreen = '/salesCartScreen';
  static const String returnsDetailsScreen = '/returnsDetailsScreen';

  static const String salesProcessDetailsScreen = '/salesCartScreen';
  static const String offlineListRoute = '/SaleRequestsListScreen';
}

final _sl = ServiceLocator.instance;

class AppRoutes {
  static Route? onGenerateRoute(RouteSettings routeSettings) {
    switch (routeSettings.name) {
      case Routes.initialRoute:
        return MaterialPageRoute(
          settings: routeSettings,
          builder: (BuildContext context) {
            return BlocProvider(
              create: (context) => _sl<AdsCubit>()..getData(),
              child:  MapCartExample(),
            );
          },
        );

      case Routes.loginScreenRoute:
        return MaterialPageRoute(
          settings: routeSettings,
          builder: (BuildContext context) => BlocProvider(
            create: (context) => _sl<LoginCubit>(),
            child: const LoginScreen(),
          ),
        );
      case Routes.onBoardingRoute:
        final list = routeSettings.arguments as List<AdEntity>;
        return MaterialPageRoute(
          settings: routeSettings,
          builder: (context) => OnBoardingScreen(ads: list),
        );
      case Routes.forgetPasswordScreenRoute:
        return MaterialPageRoute(
          settings: routeSettings,
          builder: (BuildContext context) => const ForgetPasswordScreen(),
        );
      case Routes.successOtpScreenRoute:
        return MaterialPageRoute(
          settings: routeSettings,
          builder: (BuildContext context) => const SuccessOtpScreen(),
        );
      case Routes.failedOtpScreenRoute:
        return MaterialPageRoute(
          settings: routeSettings,
          builder: (BuildContext context) => const FailedOtpScreen(),
        );

      case Routes.changePasswordRoute:
        return MaterialPageRoute(
          settings: routeSettings,
          builder: (BuildContext context) => const ChangePasswordScreen(),
        );
      case Routes.notificationsScreenRoute:
        return MaterialPageRoute(
          settings: routeSettings,
          builder: (BuildContext context) => BlocProvider(
            create: (context) =>
                ServiceLocator.instance<NotificationsCubit>()
                  ..fGetNotifications(),
            child: NotificationScreen(),
          ),
        );
      case Routes.contactUsRoute:
        return MaterialPageRoute(
          settings: routeSettings,
          builder: (BuildContext context) => const ContactUsScreen(),
        );
      case Routes.contactUsFirstScreenRoute:
        return MaterialPageRoute(
          settings: routeSettings,
          builder: (BuildContext context) => const ContactUsFirstScreen(),
        );
      case Routes.tearmsAndCondationsAuthScreenRoute:
        return MaterialPageRoute(
          settings: routeSettings,
          builder: (BuildContext context) => const TearmsCondationsScreen(),
        );

      case Routes.aboutAppRoute:
        return MaterialPageRoute(
          settings: routeSettings,
          builder: (BuildContext context) => const AboutAppScreen(),
        );
      case Routes.privacyPolicyRoute:
        return MaterialPageRoute(
          settings: routeSettings,
          builder: (BuildContext context) => const PrivacyPolicyScreen(),
        );

      case Routes.verificationResetPasswordScreenRoute:
        return MaterialPageRoute(
          settings: routeSettings,
          builder: (BuildContext context) =>
              const VerificationResetPasswordScreen(),
        );

      case Routes.confirmResetPasswordScreenRoute:
        return MaterialPageRoute(
          settings: routeSettings,
          builder: (BuildContext context) => const ConfirmResetPasswordScreen(),
        );
      case Routes.mainPageRoute:
        return MaterialPageRoute(
          settings: routeSettings,
          builder: (context) => const MainPage(),
        );
      //todo

      case Routes.photoListRoute:
        Map<String, dynamic> map =
            routeSettings.arguments as Map<String, dynamic>;
        return MaterialPageRoute(
          settings: routeSettings,
          builder: (context) => SliderPhotoScreen(
            imagesFiles: map['imagesFiles'],
            images: map['images'],
            path: map['path'],
            imageIndex: map['imageIndex'],
          ),
        );

      case Routes.otpAuthRoute:
        AuthParams authParams = routeSettings.arguments as AuthParams;
        return MaterialPageRoute(
          settings: routeSettings,
          builder: (BuildContext context) => BlocProvider(
            create: (context) => ServiceLocator.instance<VerifyOtpCubit>(),
            child: OtpAuthScreen(authParams: authParams),
          ),
        );
      case Routes.successChangePassRoute:
        return MaterialPageRoute(
          settings: routeSettings,
          builder: (BuildContext context) =>
              const SuccessChangePasswordScreen(),
        );

      case Routes.registerRoute:
        return MaterialPageRoute(
          settings: routeSettings,
          builder: (BuildContext context) => BlocProvider(
            create: (context) => _sl<UserRegisterCubit>(),
            child: RegisterScreen(),
          ),
        );

      case Routes.moreScreen:
        return MaterialPageRoute(
          settings: routeSettings,
          builder: (BuildContext context) => MoreScreen(),
        );

      case Routes.profileScreenRoute:
        return MaterialPageRoute(
          settings: routeSettings,
          builder: (BuildContext context) => ProfileScreen(),
        );
      case Routes.editProfileScreenRoute:
        return MaterialPageRoute(
          settings: routeSettings,
          builder: (BuildContext context) => BlocProvider(
            create: (context) => _sl<EditProfileCubit>(),
            child: const EditProfileScreen(),
          ),
        );
      case Routes.salesReceipts:
        return MaterialPageRoute(
          settings: routeSettings,
          builder: (BuildContext context) => BlocProvider(
            create: (context) => _sl<VendorSalesCubit>()..getData(),
            child: VendorSalesScreen(),
          ),
        );
      case Routes.receiptsDetailsScreen:
        final args = routeSettings.arguments as Map<String, dynamic>;

        return MaterialPageRoute(
          settings: routeSettings,
          builder: (BuildContext context) => RecipeDetailsScreen(
            salesRecipeentity: args['salesRecipeentity'] as SalesRecipeEntity,
            screenTitle: args['screenTitle'] as String,
          ),
        );
      case Routes.vendorSalesDetailsRoute:
        final id = routeSettings.arguments as int;

        return MaterialPageRoute(
          settings: routeSettings,
          builder: (BuildContext context) => BlocProvider(
            create: (context) => _sl<VendorSalesDetailsCubit>()..getDetails(id),
            child: VendorSalesDetailsScreen(id: id),
          ),
        );
      case Routes.vendorReturnsDetailsRoute:
        final id = routeSettings.arguments as int;

        return MaterialPageRoute(
          settings: routeSettings,
          builder: (BuildContext context) => BlocProvider(
            create: (context) =>
                _sl<VendorReturnsDetailsCubit>()..getDetails(id),
            child: VendorReturnsDetailsScreen(id: id),
          ),
        );

      case Routes.returnReceiptsScreen:
        return MaterialPageRoute(
          settings: routeSettings,
          builder: (BuildContext context) => BlocProvider(
            create: (context) => _sl<VendorReturnsCubit>()..getData(),
            child: VendorReturnScreen(),
          ),
        );

      default:
        return undefinedRoute();
    }
  }

  static Route<dynamic> undefinedRoute() {
    return MaterialPageRoute(
      builder: (BuildContext context) =>
          const Scaffold(body: Center(child: Text(AppStrings.noRouteFound))),
    );
  }

  static String get currentRoute => routesStack.last;

  static void pushRouteToRoutesStack(String route) {
    routesStack.add(route);
    ServiceLocator.injectRoutesStackSingleton(routesStack);
  }

  static void popRouteFromRoutesStack() {
    routesStack.removeLast();
    ServiceLocator.injectRoutesStackSingleton(routesStack);
  }
}
