import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_vi.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'gen/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('vi'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'QK Uniform'**
  String get appTitle;

  /// No description provided for @navIntro.
  ///
  /// In en, this message translates to:
  /// **'Overview'**
  String get navIntro;

  /// No description provided for @navProducts.
  ///
  /// In en, this message translates to:
  /// **'Services'**
  String get navProducts;

  /// No description provided for @navNews.
  ///
  /// In en, this message translates to:
  /// **'News'**
  String get navNews;

  /// No description provided for @navContact.
  ///
  /// In en, this message translates to:
  /// **'Contact'**
  String get navContact;

  /// No description provided for @policyLabel.
  ///
  /// In en, this message translates to:
  /// **'Policy'**
  String get policyLabel;

  /// No description provided for @heroBadge.
  ///
  /// In en, this message translates to:
  /// **'Premium Uniform Partner'**
  String get heroBadge;

  /// No description provided for @heroTitle.
  ///
  /// In en, this message translates to:
  /// **'High-end uniforms for every team'**
  String get heroTitle;

  /// No description provided for @heroSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Quality • Prestige • Professionalism'**
  String get heroSubtitle;

  /// No description provided for @heroDescription.
  ///
  /// In en, this message translates to:
  /// **'We design, manufacture, and deliver corporate, school, protective, and hospitality uniforms that embody your brand and keep teams comfortable.'**
  String get heroDescription;

  /// No description provided for @heroCta.
  ///
  /// In en, this message translates to:
  /// **'Request a quote'**
  String get heroCta;

  /// No description provided for @missionTitle.
  ///
  /// In en, this message translates to:
  /// **'Mission & Values'**
  String get missionTitle;

  /// No description provided for @missionDescription.
  ///
  /// In en, this message translates to:
  /// **'We combine international sewing standards, carefully selected fabrics, and a passionate design team to bring ideas to life on time and on budget.'**
  String get missionDescription;

  /// No description provided for @statsProjects.
  ///
  /// In en, this message translates to:
  /// **'Projects delivered'**
  String get statsProjects;

  /// No description provided for @statsClients.
  ///
  /// In en, this message translates to:
  /// **'Trusted clients'**
  String get statsClients;

  /// No description provided for @statsSatisfaction.
  ///
  /// In en, this message translates to:
  /// **'Customer satisfaction'**
  String get statsSatisfaction;

  /// No description provided for @servicesTitle.
  ///
  /// In en, this message translates to:
  /// **'Core uniform solutions'**
  String get servicesTitle;

  /// No description provided for @servicesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Tailor-made collections for every industry segment.'**
  String get servicesSubtitle;

  /// No description provided for @serviceCorporateTitle.
  ///
  /// In en, this message translates to:
  /// **'Corporate Uniforms'**
  String get serviceCorporateTitle;

  /// No description provided for @serviceCorporateDescription.
  ///
  /// In en, this message translates to:
  /// **'Modern silhouettes that reinforce brand identity across offices, agencies, and retail networks.'**
  String get serviceCorporateDescription;

  /// No description provided for @serviceSchoolTitle.
  ///
  /// In en, this message translates to:
  /// **'School Uniforms'**
  String get serviceSchoolTitle;

  /// No description provided for @serviceSchoolDescription.
  ///
  /// In en, this message translates to:
  /// **'Breathable, durable outfits aligned with Vietnam\'s education standards.'**
  String get serviceSchoolDescription;

  /// No description provided for @serviceProtectiveTitle.
  ///
  /// In en, this message translates to:
  /// **'Protective Gear'**
  String get serviceProtectiveTitle;

  /// No description provided for @serviceProtectiveDescription.
  ///
  /// In en, this message translates to:
  /// **'Safety-first uniforms with reflective trims, heat resistance, and reinforced stitching.'**
  String get serviceProtectiveDescription;

  /// No description provided for @serviceHospitalityTitle.
  ///
  /// In en, this message translates to:
  /// **'Hospitality & F&B'**
  String get serviceHospitalityTitle;

  /// No description provided for @serviceHospitalityDescription.
  ///
  /// In en, this message translates to:
  /// **'Elegant apparel for hotels, restaurants, and resorts that impress every guest.'**
  String get serviceHospitalityDescription;

  /// No description provided for @productsCta.
  ///
  /// In en, this message translates to:
  /// **'View details'**
  String get productsCta;

  /// No description provided for @newsTitle.
  ///
  /// In en, this message translates to:
  /// **'Company updates'**
  String get newsTitle;

  /// No description provided for @newsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Stories from our factories, client showcases, and textile insights.'**
  String get newsSubtitle;

  /// No description provided for @newsLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading articles…'**
  String get newsLoading;

  /// No description provided for @newsEmpty.
  ///
  /// In en, this message translates to:
  /// **'New stories are being prepared. Please check back soon.'**
  String get newsEmpty;

  /// No description provided for @newsError.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t load the news feed right now.'**
  String get newsError;

  /// No description provided for @newsRetry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get newsRetry;

  /// No description provided for @newsConfigMissing.
  ///
  /// In en, this message translates to:
  /// **'Connect Firebase to surface the latest articles automatically.'**
  String get newsConfigMissing;

  /// No description provided for @contactTitle.
  ///
  /// In en, this message translates to:
  /// **'Connect with Quốc Khánh Uniform'**
  String get contactTitle;

  /// No description provided for @contactSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Reach out for consultations, sampling, and nationwide delivery support.'**
  String get contactSubtitle;

  /// No description provided for @contactHotline.
  ///
  /// In en, this message translates to:
  /// **'Hotline'**
  String get contactHotline;

  /// No description provided for @contactEmail.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get contactEmail;

  /// No description provided for @contactAddress.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get contactAddress;

  /// No description provided for @contactHours.
  ///
  /// In en, this message translates to:
  /// **'Working hours'**
  String get contactHours;

  /// No description provided for @contactHoursValue.
  ///
  /// In en, this message translates to:
  /// **'Mon–Sat · 8:00–18:00'**
  String get contactHoursValue;

  /// No description provided for @contactMapCta.
  ///
  /// In en, this message translates to:
  /// **'Explore our Long Biên showroom on the map.'**
  String get contactMapCta;

  /// No description provided for @contactFormTitle.
  ///
  /// In en, this message translates to:
  /// **'Send us a message'**
  String get contactFormTitle;

  /// No description provided for @contactFormSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Fill out the form below and we\'ll get back to you soon.'**
  String get contactFormSubtitle;

  /// No description provided for @contactFormName.
  ///
  /// In en, this message translates to:
  /// **'Full name'**
  String get contactFormName;

  /// No description provided for @contactFormNameHint.
  ///
  /// In en, this message translates to:
  /// **'Enter your name'**
  String get contactFormNameHint;

  /// No description provided for @contactFormEmail.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get contactFormEmail;

  /// No description provided for @contactFormEmailHint.
  ///
  /// In en, this message translates to:
  /// **'your.email@example.com'**
  String get contactFormEmailHint;

  /// No description provided for @contactFormPhone.
  ///
  /// In en, this message translates to:
  /// **'Phone number'**
  String get contactFormPhone;

  /// No description provided for @contactFormPhoneHint.
  ///
  /// In en, this message translates to:
  /// **'0366 333 168'**
  String get contactFormPhoneHint;

  /// No description provided for @contactFormMessage.
  ///
  /// In en, this message translates to:
  /// **'Message'**
  String get contactFormMessage;

  /// No description provided for @contactFormMessageHint.
  ///
  /// In en, this message translates to:
  /// **'Tell us about your uniform needs...'**
  String get contactFormMessageHint;

  /// No description provided for @contactFormSubmit.
  ///
  /// In en, this message translates to:
  /// **'Send message'**
  String get contactFormSubmit;

  /// No description provided for @contactFormSubmitting.
  ///
  /// In en, this message translates to:
  /// **'Sending...'**
  String get contactFormSubmitting;

  /// No description provided for @contactFormSuccess.
  ///
  /// In en, this message translates to:
  /// **'Thank you! We\'ll contact you soon.'**
  String get contactFormSuccess;

  /// No description provided for @contactFormError.
  ///
  /// In en, this message translates to:
  /// **'Failed to send. Please try again.'**
  String get contactFormError;

  /// No description provided for @contactFormNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Name is required'**
  String get contactFormNameRequired;

  /// No description provided for @contactFormEmailRequired.
  ///
  /// In en, this message translates to:
  /// **'Email is required'**
  String get contactFormEmailRequired;

  /// No description provided for @contactFormEmailInvalid.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid email'**
  String get contactFormEmailInvalid;

  /// No description provided for @contactFormPhoneRequired.
  ///
  /// In en, this message translates to:
  /// **'Phone number is required'**
  String get contactFormPhoneRequired;

  /// No description provided for @contactFormPhoneInvalid.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid phone number'**
  String get contactFormPhoneInvalid;

  /// No description provided for @contactFormMessageRequired.
  ///
  /// In en, this message translates to:
  /// **'Message is required'**
  String get contactFormMessageRequired;

  /// No description provided for @languageEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageEnglish;

  /// No description provided for @languageVietnamese.
  ///
  /// In en, this message translates to:
  /// **'Tiếng Việt'**
  String get languageVietnamese;

  /// No description provided for @policyBanner.
  ///
  /// In en, this message translates to:
  /// **'Open policy page'**
  String get policyBanner;

  /// No description provided for @mapUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Map preview unavailable. Add a valid Google Maps key to enable it.'**
  String get mapUnavailable;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'vi'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'vi':
      return AppLocalizationsVi();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
