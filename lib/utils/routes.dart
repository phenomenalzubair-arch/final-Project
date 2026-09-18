import 'package:finalproject/Screen/Account/aboutapp.dart';
import 'package:finalproject/Screen/Account/addcard.dart';
import 'package:finalproject/Screen/AUTHENTICATION/createnewpassword.dart';
import 'package:finalproject/Screen/AUTHENTICATION/forgotpassword.dart';
import 'package:finalproject/Screen/AUTHENTICATION/register.dart';
import 'package:finalproject/Screen/AUTHENTICATION/verificationcode.dart';
import 'package:finalproject/Screen/AUTHENTICATION/welcomeback.dart';
import 'package:finalproject/Models/news_model.dart';
import 'package:finalproject/Models/property_model.dart';

import 'package:finalproject/Screen/Account/accountsecurity.dart';
import 'package:finalproject/Screen/Account/helpcenter.dart';
import 'package:finalproject/Screen/Account/languages.dart' as language_screen;
import 'package:finalproject/Screen/Account/myaccount.dart';
import 'package:finalproject/Screen/Account/notifications.dart';
import 'package:finalproject/Screen/Account/paymentaccount.dart';
import 'package:finalproject/Screen/Account/personaldata.dart';
import 'package:finalproject/Screen/Account/privacyandpolicy.dart';
import 'package:finalproject/Screen/Account/termsandcondition.dart';
import 'package:finalproject/Screen/HOMEPAGE/dashboard_screens.dart';
import 'package:finalproject/Screen/HOMEPAGE/Add_property.dart';
import 'package:finalproject/Screen/HOMEPAGE/My_property.dart';
import 'package:finalproject/Screen/HOMEPAGE/homev1.dart';
import 'package:finalproject/Screen/HOMEPAGE/property_details.dart';
import 'package:finalproject/Screen/Explore/explore_screen.dart';
import 'package:finalproject/Screen/ONBORADING/home.dart';
import 'package:finalproject/Screen/ONBORADING/login.dart';
import 'package:finalproject/Screen/ONBORADING/splash.dart';
import 'package:finalproject/Screen/SetupAccount/selectlanguge.dart';
import 'package:finalproject/Screen/SetupAccount/setlocation.dart'
    as set_location;
import 'package:finalproject/Screen/SetupAccount/setprofile.dart'
    as set_profile;
import 'package:finalproject/Screen/SetupAccount/setupcompleted.dart';
import 'package:finalproject/networks/apiservices.dart';
import 'package:flutter/material.dart';

class RouteGenerator {
  static const splash = '/splash';
  static const onboarding = '/onboarding';
  static const login = '/login';
  static const signIn = '/sign-in';
  static const register = '/register';
  static const forgotPassword = '/forgot-password';
  static const verification = '/verification';
  static const createPassword = '/create-password';
  static const home = '/home';
  static const account = '/account';
  static const personalData = '/account/personal-data';
  static const paymentAccount = '/account/payment';
  static const accountSecurity = '/account/security';
  static const languages = '/account/languages';
  static const notifications = '/account/notifications';
  static const helpCenter = '/account/help';
  static const privacyPolicy = '/account/privacy';
  static const aboutApp = '/account/about';
  static const terms = '/account/terms';
  static const selectLanguage = '/setup/language';
  static const location = '/setup/location';
  static const profile = '/setup/profile';
  static const completeSetup = '/setup/complete';
  static const dashboard = '/dashboard';
  static const recommendation = '/recommendation';
  static const featured = '/featured';
  static const news = '/news';
  static const notificationsList = '/notifications';
  static const explore = '/explore';
  static const propertyDetails = '/property-details';
  static const newsDetails = '/news-details';
  static const addCard = '/account/payment/add-card';
  static const addProperty = '/properties/add';
  static const myProperties = '/properties/mine';

  RouteGenerator._();

  static Future<dynamic> goToSplash(BuildContext context) =>
      Navigator.of(context).pushReplacementNamed(splash);

  static Future<dynamic> goToOnboarding(BuildContext context) =>
      Navigator.of(context).pushReplacementNamed(onboarding);

  static Future<dynamic> goBack(BuildContext context) =>
      Navigator.of(context).maybePop();

  static void pop<T>(BuildContext context, [T? result]) {
    Navigator.of(context).pop<T>(result);
  }

  static Future<dynamic> goToLogin(BuildContext context) =>
      Navigator.of(context).pushReplacementNamed(login);

  static Future<dynamic> goToSignIn(BuildContext context) =>
      Navigator.of(context).pushReplacementNamed(signIn);

  static Future<dynamic> goToRegister(BuildContext context) =>
      Navigator.of(context).pushNamed(register);

  static Future<dynamic> goToForgotPassword(BuildContext context) =>
      Navigator.of(context).pushNamed(forgotPassword);

  static Future<dynamic> goToVerification(
    BuildContext context, {
    required String email,
  }) => Navigator.of(context).pushNamed(verification, arguments: email);

  static Future<dynamic> goToCreatePassword(
    BuildContext context, {
    required String ticket,
  }) => Navigator.of(context).pushNamed(createPassword, arguments: ticket);

  static Future<dynamic> goToHome(BuildContext context) =>
      Navigator.of(context).pushReplacementNamed(home);

  static Future<dynamic> goToAccount(BuildContext context) =>
      Navigator.of(context).pushNamed(account);

  static Future<Map<String, String?>?> goToPersonalData(
    BuildContext context, {
    String? initialImagePath,
    String? initialImageUrl,
  }) => Navigator.of(context).pushNamed<Map<String, String?>?>(
    personalData,
    arguments: {
      'initialImagePath': initialImagePath,
      'initialImageUrl': initialImageUrl,
    },
  );

  static Future<dynamic> goToPaymentAccount(BuildContext context) =>
      Navigator.of(context).pushNamed(paymentAccount);

  static Future<dynamic> goToAddCard(BuildContext context) =>
      Navigator.of(context).pushNamed(addCard);

  static Future<dynamic> goToAddProperty(
    BuildContext context, {
    ApiServices? apiServices,
  }) => Navigator.of(context).pushNamed(
    addProperty,
    arguments: apiServices,
  );

  static Future<dynamic> goToMyProperties(BuildContext context) =>
      Navigator.of(context).pushNamed(myProperties);

  static Future<dynamic> goToAccountSecurity(BuildContext context) =>
      Navigator.of(context).pushNamed(accountSecurity);

  static Future<dynamic> goToLanguages(BuildContext context) =>
      Navigator.of(context).pushNamed(languages);

  static Future<dynamic> goToNotifications(BuildContext context) =>
      Navigator.of(context).pushNamed(notifications);

  static Future<dynamic> goToHelpCenter(BuildContext context) =>
      Navigator.of(context).pushNamed(helpCenter);

  static Future<dynamic> goToPrivacyPolicy(BuildContext context) =>
      Navigator.of(context).pushNamed(privacyPolicy);

  static Future<dynamic> goToAboutApp(BuildContext context) =>
      Navigator.of(context).pushNamed(aboutApp);

  static Future<dynamic> goToTerms(BuildContext context) =>
      Navigator.of(context).pushNamed(terms);

  static Future<dynamic> goToSelectLanguage(BuildContext context) =>
      Navigator.of(context).pushNamed(selectLanguage);

  static Future<dynamic> goToLocation(BuildContext context) =>
      Navigator.of(context).pushNamed(location);

  static Future<dynamic> goToProfile(BuildContext context) =>
      Navigator.of(context).pushNamed(profile);

  static Future<dynamic> goToCompleteSetup(BuildContext context) =>
      Navigator.of(context).pushNamed(completeSetup);

  static Future<dynamic> goToDashboard(BuildContext context) =>
      Navigator.of(context).pushNamed(dashboard);

  static Future<dynamic> goToRecommendation(BuildContext context) =>
      Navigator.of(context).pushNamed(recommendation);

  static Future<dynamic> goToFeatured(BuildContext context) =>
      Navigator.of(context).pushNamed(featured);

  static Future<dynamic> goToNews(BuildContext context) =>
      Navigator.of(context).pushNamed(news);

  static Future<dynamic> goToNotificationsList(BuildContext context) =>
      Navigator.of(context).pushNamed(notificationsList);

  static Future<dynamic> goToExplore(BuildContext context) =>
      Navigator.of(context).pushNamed(explore);

  static Future<dynamic> goToPropertyDetails(
    BuildContext context, {
    required int propertyId,
    PropertyResponse? initialProperty,
  }) => Navigator.of(context).pushNamed(
    propertyDetails,
    arguments: {'propertyId': propertyId, 'initialProperty': initialProperty},
  );

  static Future<dynamic> goToNewsDetails(
    BuildContext context, {
    required NewsResponse news,
  }) => Navigator.of(context).pushNamed(newsDetails, arguments: news);

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splash:
        return MaterialPageRoute(builder: (_) => const Screen1());
      case onboarding:
        return MaterialPageRoute(builder: (_) => const OnboardingScreen());
      case login:
        return MaterialPageRoute(builder: (_) => const LOGINN());
      case signIn:
        return MaterialPageRoute(builder: (_) => const Loginemptypage());
      case register:
        return MaterialPageRoute(builder: (_) => const Register());
      case forgotPassword:
        return MaterialPageRoute(builder: (_) => const Forgotpassword());
      case verification:
        final email = settings.arguments is String
            ? settings.arguments as String
            : '';
        return MaterialPageRoute(builder: (_) => Verification(email: email));
      case createPassword:
        final ticket = settings.arguments is String
            ? settings.arguments as String
            : '';
        return MaterialPageRoute(
          builder: (_) => CreateNewPassword(ticket: ticket),
        );
      case home:
        return MaterialPageRoute(builder: (_) => const Homev1());
      case dashboard:
        return MaterialPageRoute(builder: (_) => const HomeV2Screen());
      case recommendation:
        return MaterialPageRoute(builder: (_) => const RecommendationScreen());
      case featured:
        return MaterialPageRoute(builder: (_) => const FeaturedScreen());
      case news:
        return MaterialPageRoute(builder: (_) => const NewsScreen());
      case notificationsList:
        return MaterialPageRoute(
          builder: (_) => const NotificationListScreen(),
        );
      case explore:
        return MaterialPageRoute(builder: (_) => const ExploreScreen());
      case account:
        return MaterialPageRoute(builder: (_) => const Myaccount());
      case personalData:
        final arguments = settings.arguments as Map<String, dynamic>? ?? {};
        return MaterialPageRoute(
          builder: (_) => Personaldata(
            initialImagePath: arguments['initialImagePath'] as String?,
            initialImageUrl: arguments['initialImageUrl'] as String?,
          ),
        );
      case paymentAccount:
        return MaterialPageRoute(builder: (_) => const Paymentaccount());
      case addCard:
        return MaterialPageRoute(builder: (_) => const AddCardScreen());
      case addProperty:
        return MaterialPageRoute(
          builder: (_) => AddProperty(
            apiServices: settings.arguments is ApiServices
                ? settings.arguments as ApiServices
                : null,
          ),
        );
      case myProperties:
        return MaterialPageRoute(builder: (_) => const MyPropertity());
      case accountSecurity:
        return MaterialPageRoute(builder: (_) => Accountsecurity());
      case languages:
        return MaterialPageRoute(builder: (_) => language_screen.languages());
      case notifications:
        return MaterialPageRoute(builder: (_) => const Notifications());
      case helpCenter:
        return MaterialPageRoute(builder: (_) => const Helpcenter());
      case privacyPolicy:
        return MaterialPageRoute(builder: (_) => const Privacyandpolicy());
      case aboutApp:
        return MaterialPageRoute(builder: (_) => Aboutapp());
      case terms:
        return MaterialPageRoute(builder: (_) => Termsandcondition());
      case selectLanguage:
        return MaterialPageRoute(builder: (_) => const SelectLanguage());
      case location:
        return MaterialPageRoute(
          builder: (_) => const set_location.LocationPage(),
        );
      case profile:
        return MaterialPageRoute(builder: (_) => set_profile.profile());
      case completeSetup:
        return MaterialPageRoute(builder: (_) => completesetup());
      case propertyDetails:
        final arguments = settings.arguments as Map<String, dynamic>? ?? {};
        return MaterialPageRoute(
          builder: (_) => PropertyDetailScreen(
            propertyId: arguments['propertyId'] as int,
            initialProperty: arguments['initialProperty'] as PropertyResponse?,
          ),
        );
      case newsDetails:
        return MaterialPageRoute(
          builder: (_) =>
              NewsDetailScreen(news: settings.arguments as NewsResponse),
        );
      default:
        return MaterialPageRoute(builder: (_) => const LOGINN());
    }
  }
}
