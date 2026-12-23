import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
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

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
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
    Locale('ar'),
    Locale('en'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In ar, this message translates to:
  /// **'عقار رود'**
  String get appTitle;

  /// No description provided for @welcomeBack.
  ///
  /// In ar, this message translates to:
  /// **'مرحباً بعودتك 👋'**
  String get welcomeBack;

  /// No description provided for @login.
  ///
  /// In ar, this message translates to:
  /// **'تسجيل الدخول'**
  String get login;

  /// No description provided for @logout.
  ///
  /// In ar, this message translates to:
  /// **'تسجيل الخروج'**
  String get logout;

  /// No description provided for @createAccount.
  ///
  /// In ar, this message translates to:
  /// **'إنشاء حساب'**
  String get createAccount;

  /// No description provided for @createYourAccount.
  ///
  /// In ar, this message translates to:
  /// **'أنشئ حسابك'**
  String get createYourAccount;

  /// No description provided for @signUp.
  ///
  /// In ar, this message translates to:
  /// **'إنشاء حساب جديد'**
  String get signUp;

  /// No description provided for @signIn.
  ///
  /// In ar, this message translates to:
  /// **'تسجيل الدخول'**
  String get signIn;

  /// No description provided for @userJourney.
  ///
  /// In ar, this message translates to:
  /// **'مسار المستخدم'**
  String get userJourney;

  /// No description provided for @smartRealEstateSolutions.
  ///
  /// In ar, this message translates to:
  /// **'حلول ذكية لكل احتياتاجتك العقاريه'**
  String get smartRealEstateSolutions;

  /// No description provided for @guestBrowse.
  ///
  /// In ar, this message translates to:
  /// **'تصفح كزائر'**
  String get guestBrowse;

  /// No description provided for @forgotPassword.
  ///
  /// In ar, this message translates to:
  /// **'هل نسيت كلمة المرور؟'**
  String get forgotPassword;

  /// No description provided for @resetPassword.
  ///
  /// In ar, this message translates to:
  /// **'إعادة تعيين كلمة المرور'**
  String get resetPassword;

  /// No description provided for @resetPasswordByPhone.
  ///
  /// In ar, this message translates to:
  /// **'إعادة التعيين باستخدام رقم الهاتف'**
  String get resetPasswordByPhone;

  /// No description provided for @resetPasswordByEmail.
  ///
  /// In ar, this message translates to:
  /// **'إعادة التعيين باستخدام البريد الإلكتروني'**
  String get resetPasswordByEmail;

  /// No description provided for @backToLogin.
  ///
  /// In ar, this message translates to:
  /// **'الرجوع إلى تسجيل الدخول'**
  String get backToLogin;

  /// No description provided for @alreadyHaveAccount.
  ///
  /// In ar, this message translates to:
  /// **'لديك حساب بالفعل؟'**
  String get alreadyHaveAccount;

  /// No description provided for @dontHaveAccount.
  ///
  /// In ar, this message translates to:
  /// **'ليس لديك حساب؟'**
  String get dontHaveAccount;

  /// No description provided for @startYourRealEstateJourney.
  ///
  /// In ar, this message translates to:
  /// **'ابدأ رحلتك العقارية'**
  String get startYourRealEstateJourney;

  /// No description provided for @loginIntro.
  ///
  /// In ar, this message translates to:
  /// **'سجّل دخولك للوصول إلى آلاف العقارات والمشاريع المختارة، وتابع طلباتك ومواعيدك بكل سهولة.'**
  String get loginIntro;

  /// No description provided for @username.
  ///
  /// In ar, this message translates to:
  /// **'اسم المستخدم'**
  String get username;

  /// No description provided for @enterUsername.
  ///
  /// In ar, this message translates to:
  /// **'أدخل اسم المستخدم'**
  String get enterUsername;

  /// No description provided for @phoneNumber.
  ///
  /// In ar, this message translates to:
  /// **'رقم الهاتف'**
  String get phoneNumber;

  /// No description provided for @nationalId.
  ///
  /// In ar, this message translates to:
  /// **'الرقم القومي'**
  String get nationalId;

  /// No description provided for @asShownOnId.
  ///
  /// In ar, this message translates to:
  /// **'كما هو موضح بالبطاقة'**
  String get asShownOnId;

  /// No description provided for @email.
  ///
  /// In ar, this message translates to:
  /// **'البريد الإلكتروني'**
  String get email;

  /// No description provided for @enterEmail.
  ///
  /// In ar, this message translates to:
  /// **'أدخل بريدك الإلكتروني'**
  String get enterEmail;

  /// No description provided for @password.
  ///
  /// In ar, this message translates to:
  /// **'كلمة المرور'**
  String get password;

  /// No description provided for @newPassword.
  ///
  /// In ar, this message translates to:
  /// **'كلمة المرور الجديدة'**
  String get newPassword;

  /// No description provided for @confirmPassword.
  ///
  /// In ar, this message translates to:
  /// **'تأكيد كلمة المرور'**
  String get confirmPassword;

  /// No description provided for @confirmNewPassword.
  ///
  /// In ar, this message translates to:
  /// **'تأكيد كلمة المرور الجديدة'**
  String get confirmNewPassword;

  /// No description provided for @enterPassword.
  ///
  /// In ar, this message translates to:
  /// **'أدخل كلمة المرور'**
  String get enterPassword;

  /// No description provided for @passwordStrength.
  ///
  /// In ar, this message translates to:
  /// **'قوة كلمة المرور'**
  String get passwordStrength;

  /// No description provided for @changePassword.
  ///
  /// In ar, this message translates to:
  /// **'تغيير كلمة المرور'**
  String get changePassword;

  /// No description provided for @passwordChangedSuccessfully.
  ///
  /// In ar, this message translates to:
  /// **'تم تغيير كلمة المرور بنجاح'**
  String get passwordChangedSuccessfully;

  /// No description provided for @passwordRequirements.
  ///
  /// In ar, this message translates to:
  /// **'يجب أن تحتوي كلمة المرور على:'**
  String get passwordRequirements;

  /// No description provided for @passwordMinLength.
  ///
  /// In ar, this message translates to:
  /// **'8 أحرف على الأقل'**
  String get passwordMinLength;

  /// No description provided for @passwordUpperLower.
  ///
  /// In ar, this message translates to:
  /// **'حرف كبير وحرف صغير'**
  String get passwordUpperLower;

  /// No description provided for @passwordOneNumber.
  ///
  /// In ar, this message translates to:
  /// **'رقم واحد على الأقل'**
  String get passwordOneNumber;

  /// No description provided for @passwordSpecialCharacter.
  ///
  /// In ar, this message translates to:
  /// **'رمز خاص مثل (*@\$&)'**
  String get passwordSpecialCharacter;

  /// No description provided for @verify.
  ///
  /// In ar, this message translates to:
  /// **'تحقق'**
  String get verify;

  /// No description provided for @verificationCode.
  ///
  /// In ar, this message translates to:
  /// **'رمز التحقق'**
  String get verificationCode;

  /// No description provided for @enterVerificationCode.
  ///
  /// In ar, this message translates to:
  /// **'أدخل رمز التحقق'**
  String get enterVerificationCode;

  /// No description provided for @sendVerificationCode.
  ///
  /// In ar, this message translates to:
  /// **'إرسال رمز التحقق'**
  String get sendVerificationCode;

  /// No description provided for @resendCode.
  ///
  /// In ar, this message translates to:
  /// **'إعادة إرسال الرمز'**
  String get resendCode;

  /// No description provided for @resendLink.
  ///
  /// In ar, this message translates to:
  /// **'إعادة إرسال الرابط'**
  String get resendLink;

  /// No description provided for @changeEmail.
  ///
  /// In ar, this message translates to:
  /// **'تغيير البريد الإلكتروني'**
  String get changeEmail;

  /// No description provided for @checkYourEmail.
  ///
  /// In ar, this message translates to:
  /// **'تحقق من بريدك الإلكتروني'**
  String get checkYourEmail;

  /// No description provided for @emailResetLinkSent.
  ///
  /// In ar, this message translates to:
  /// **'لقد أرسلنا إليك رابط إعادة تعيين كلمة المرور إلى بريدك الإلكتروني.'**
  String get emailResetLinkSent;

  /// No description provided for @emailVerificationSent.
  ///
  /// In ar, this message translates to:
  /// **'أرسلنا رمز التحقق إلى بريدك الإلكتروني.'**
  String get emailVerificationSent;

  /// No description provided for @phoneVerificationSent.
  ///
  /// In ar, this message translates to:
  /// **'سيتم إرسال رمز تحقق إلى رقم هاتفك. يُرجى إدخاله لمتابعة العملية.'**
  String get phoneVerificationSent;

  /// No description provided for @enterPhoneForReset.
  ///
  /// In ar, this message translates to:
  /// **'أدخل رقم هاتفك، وسنرسل إليك رمز تحقق لإعادة تعيين كلمة المرور.'**
  String get enterPhoneForReset;

  /// No description provided for @enterEmailOrPhoneForReset.
  ///
  /// In ar, this message translates to:
  /// **'أدخل بريدك الإلكتروني أو رقم هاتفك، وسنرسل إليك رابطًا لإعادة تعيين كلمة المرور.'**
  String get enterEmailOrPhoneForReset;

  /// No description provided for @checkSpamFolder.
  ///
  /// In ar, this message translates to:
  /// **'تحقق من مجلد البريد العشوائي أو العروض الترويجية، وتأكد من صحة البريد الإلكتروني المُدخل.'**
  String get checkSpamFolder;

  /// No description provided for @checkLinkedEmail.
  ///
  /// In ar, this message translates to:
  /// **'تأكد من إدخال البريد الإلكتروني المرتبط بحسابك في منصة عقار رود.'**
  String get checkLinkedEmail;

  /// No description provided for @checkLinkedPhone.
  ///
  /// In ar, this message translates to:
  /// **'تأكد من إدخال رقم الهاتف المرتبط بحسابك في منصة عقار رود.'**
  String get checkLinkedPhone;

  /// No description provided for @codeNotReceived.
  ///
  /// In ar, this message translates to:
  /// **'لم يصلك الرمز؟'**
  String get codeNotReceived;

  /// No description provided for @resendAvailableIn.
  ///
  /// In ar, this message translates to:
  /// **'يمكنك طلب إرسال رمز جديد خلال {time}.'**
  String resendAvailableIn(Object time);

  /// No description provided for @resendLinkAvailableIn.
  ///
  /// In ar, this message translates to:
  /// **'يمكنك طلب إرسال رابط جديد خلال {time}.'**
  String resendLinkAvailableIn(Object time);

  /// No description provided for @resendCodeIn.
  ///
  /// In ar, this message translates to:
  /// **'إعادة إرسال الرمز خلال {time}'**
  String resendCodeIn(Object time);

  /// No description provided for @agreeToInformation.
  ///
  /// In ar, this message translates to:
  /// **'أوافق على البيانات المذكورة أعلاه'**
  String get agreeToInformation;

  /// No description provided for @nationalIdHint.
  ///
  /// In ar, this message translates to:
  /// **'كما هو موضح بالبطاقة'**
  String get nationalIdHint;

  /// No description provided for @requiredField.
  ///
  /// In ar, this message translates to:
  /// **'هذا الحقل مطلوب'**
  String get requiredField;

  /// No description provided for @invalidPhoneNumber.
  ///
  /// In ar, this message translates to:
  /// **'يرجى إدخال رقم هاتف صحيح'**
  String get invalidPhoneNumber;

  /// No description provided for @invalidEmail.
  ///
  /// In ar, this message translates to:
  /// **'يرجى إدخال بريد إلكتروني صحيح'**
  String get invalidEmail;

  /// No description provided for @invalidNationalId.
  ///
  /// In ar, this message translates to:
  /// **'الرقم القومي يجب أن يتكون من 14 رقمًا'**
  String get invalidNationalId;

  /// No description provided for @passwordRequirementsNotMet.
  ///
  /// In ar, this message translates to:
  /// **'كلمة المرور لا تستوفي الشروط المطلوبة'**
  String get passwordRequirementsNotMet;

  /// No description provided for @passwordsDoNotMatch.
  ///
  /// In ar, this message translates to:
  /// **'كلمتا المرور غير متطابقتين'**
  String get passwordsDoNotMatch;

  /// No description provided for @mustConfirmInformation.
  ///
  /// In ar, this message translates to:
  /// **'يجب الموافقة على البيانات للمتابعة'**
  String get mustConfirmInformation;

  /// No description provided for @accountCreatedSuccessfully.
  ///
  /// In ar, this message translates to:
  /// **'تم إنشاء حسابك بنجاح'**
  String get accountCreatedSuccessfully;

  /// No description provided for @firstName.
  ///
  /// In ar, this message translates to:
  /// **'الاسم الأول'**
  String get firstName;

  /// No description provided for @enterFirstName.
  ///
  /// In ar, this message translates to:
  /// **'أدخل الاسم الأول'**
  String get enterFirstName;

  /// No description provided for @lastName.
  ///
  /// In ar, this message translates to:
  /// **'اسم العائلة'**
  String get lastName;

  /// No description provided for @enterLastName.
  ///
  /// In ar, this message translates to:
  /// **'أدخل اسم العائلة'**
  String get enterLastName;

  /// No description provided for @accountType.
  ///
  /// In ar, this message translates to:
  /// **'نوع الحساب'**
  String get accountType;

  /// No description provided for @selectAccountType.
  ///
  /// In ar, this message translates to:
  /// **'اختر نوع الحساب'**
  String get selectAccountType;

  /// No description provided for @roleBuyer.
  ///
  /// In ar, this message translates to:
  /// **'مشتري'**
  String get roleBuyer;

  /// No description provided for @roleOwner.
  ///
  /// In ar, this message translates to:
  /// **'صاحب عقار'**
  String get roleOwner;

  /// No description provided for @invalidOrExpiredCode.
  ///
  /// In ar, this message translates to:
  /// **'رمز التحقق غير صحيح أو منتهي الصلاحية'**
  String get invalidOrExpiredCode;

  /// No description provided for @verificationCodeResent.
  ///
  /// In ar, this message translates to:
  /// **'تم إرسال رمز تحقق جديد إلى بريدك الإلكتروني'**
  String get verificationCodeResent;

  /// No description provided for @registrationFailed.
  ///
  /// In ar, this message translates to:
  /// **'تعذر إنشاء الحساب'**
  String get registrationFailed;

  /// No description provided for @noInternetConnection.
  ///
  /// In ar, this message translates to:
  /// **'لا يوجد اتصال بالإنترنت، يرجى التحقق من الاتصال والمحاولة مرة أخرى'**
  String get noInternetConnection;

  /// No description provided for @tooManyRequests.
  ///
  /// In ar, this message translates to:
  /// **'محاولات كثيرة، يرجى الانتظار قليلًا ثم المحاولة مرة أخرى'**
  String get tooManyRequests;

  /// No description provided for @roleNotAllowed.
  ///
  /// In ar, this message translates to:
  /// **'نوع الحساب المحدد غير متاح للتسجيل'**
  String get roleNotAllowed;

  /// No description provided for @ok.
  ///
  /// In ar, this message translates to:
  /// **'حسنًا'**
  String get ok;

  /// No description provided for @support.
  ///
  /// In ar, this message translates to:
  /// **'الدعم'**
  String get support;

  /// No description provided for @or.
  ///
  /// In ar, this message translates to:
  /// **'أو'**
  String get or;

  /// No description provided for @home.
  ///
  /// In ar, this message translates to:
  /// **'الرئيسية'**
  String get home;

  /// No description provided for @favorites.
  ///
  /// In ar, this message translates to:
  /// **'المفضلة'**
  String get favorites;

  /// No description provided for @myAccount.
  ///
  /// In ar, this message translates to:
  /// **'حسابي'**
  String get myAccount;

  /// No description provided for @account.
  ///
  /// In ar, this message translates to:
  /// **'الحساب'**
  String get account;

  /// No description provided for @profile.
  ///
  /// In ar, this message translates to:
  /// **'الملف الشخصي'**
  String get profile;

  /// No description provided for @editPersonalInfo.
  ///
  /// In ar, this message translates to:
  /// **'تعديل البيانات الشخصية'**
  String get editPersonalInfo;

  /// No description provided for @editData.
  ///
  /// In ar, this message translates to:
  /// **'تعديل البيانات'**
  String get editData;

  /// No description provided for @personalInformation.
  ///
  /// In ar, this message translates to:
  /// **'البيانات الشخصية'**
  String get personalInformation;

  /// No description provided for @changePhoto.
  ///
  /// In ar, this message translates to:
  /// **'تغيير الصورة'**
  String get changePhoto;

  /// No description provided for @saveChanges.
  ///
  /// In ar, this message translates to:
  /// **'حفظ التغييرات'**
  String get saveChanges;

  /// No description provided for @notifications.
  ///
  /// In ar, this message translates to:
  /// **'الإشعارات'**
  String get notifications;

  /// No description provided for @today.
  ///
  /// In ar, this message translates to:
  /// **'اليوم'**
  String get today;

  /// No description provided for @yesterday.
  ///
  /// In ar, this message translates to:
  /// **'الأمس'**
  String get yesterday;

  /// No description provided for @twoHoursAgo.
  ///
  /// In ar, this message translates to:
  /// **'منذ ساعتين'**
  String get twoHoursAgo;

  /// No description provided for @fiveHoursAgo.
  ///
  /// In ar, this message translates to:
  /// **'منذ 5 ساعات'**
  String get fiveHoursAgo;

  /// No description provided for @newPropertyMatchesSearch.
  ///
  /// In ar, this message translates to:
  /// **'عقار جديد يطابق بحثك'**
  String get newPropertyMatchesSearch;

  /// No description provided for @newPropertyNotification.
  ///
  /// In ar, this message translates to:
  /// **'تمت إضافة شقة من 3 غرف نوم في المارينا بسعر مناسب لك.'**
  String get newPropertyNotification;

  /// No description provided for @priceDrop.
  ///
  /// In ar, this message translates to:
  /// **'انخفاض في السعر'**
  String get priceDrop;

  /// No description provided for @priceDropNotification.
  ///
  /// In ar, this message translates to:
  /// **'انخفض سعر الفيلا التي حفظتها في المرابع العربية بنسبة 5٪.'**
  String get priceDropNotification;

  /// No description provided for @newMessageFromAgent.
  ///
  /// In ar, this message translates to:
  /// **'رسالة جديدة من الوكيل'**
  String get newMessageFromAgent;

  /// No description provided for @messageFromAgent.
  ///
  /// In ar, this message translates to:
  /// **'أحمد أرسل لك رسالة بخصوص موعد المعاينة غدًا.'**
  String get messageFromAgent;

  /// No description provided for @appUpdate.
  ///
  /// In ar, this message translates to:
  /// **'تحديث التطبيق'**
  String get appUpdate;

  /// No description provided for @appUpdateDescription.
  ///
  /// In ar, this message translates to:
  /// **'تم تحديث التطبيق بميزات جديدة لتسهيل البحث عن عقارك.'**
  String get appUpdateDescription;

  /// No description provided for @all.
  ///
  /// In ar, this message translates to:
  /// **'الكل'**
  String get all;

  /// No description provided for @unread.
  ///
  /// In ar, this message translates to:
  /// **'غير مقروءة'**
  String get unread;

  /// No description provided for @read.
  ///
  /// In ar, this message translates to:
  /// **'المقروءة'**
  String get read;

  /// No description provided for @viewAll.
  ///
  /// In ar, this message translates to:
  /// **'عرض الكل'**
  String get viewAll;

  /// No description provided for @search.
  ///
  /// In ar, this message translates to:
  /// **'بحث'**
  String get search;

  /// No description provided for @searchFavorites.
  ///
  /// In ar, this message translates to:
  /// **'ابحث في المفضلة...'**
  String get searchFavorites;

  /// No description provided for @searchMessages.
  ///
  /// In ar, this message translates to:
  /// **'ابحث في الرسائل...'**
  String get searchMessages;

  /// No description provided for @searchPropertyHint.
  ///
  /// In ar, this message translates to:
  /// **'ابحث عن موقع أو حي أو مشروع أو رمز عقاري'**
  String get searchPropertyHint;

  /// No description provided for @discoverYourNextHome.
  ///
  /// In ar, this message translates to:
  /// **'اكتشف منزلك القادم في قلب الجمهورية'**
  String get discoverYourNextHome;

  /// No description provided for @integratedPropertySearch.
  ///
  /// In ar, this message translates to:
  /// **'نقدم لك تجربة بحث عقارية\n متكاملة\n\n لمساعدتك في العثور على\n المكان المثالي.'**
  String get integratedPropertySearch;

  /// No description provided for @luxuryStartsHere.
  ///
  /// In ar, this message translates to:
  /// **'حياة راقية تبدأ من هنا'**
  String get luxuryStartsHere;

  /// No description provided for @searchPropertyEasily.
  ///
  /// In ar, this message translates to:
  /// **'ابحث عن عقارك بكل سهولة'**
  String get searchPropertyEasily;

  /// No description provided for @investWithConfidence.
  ///
  /// In ar, this message translates to:
  /// **'استثمر بثقة مع عقار رود'**
  String get investWithConfidence;

  /// No description provided for @selectedProperties.
  ///
  /// In ar, this message translates to:
  /// **'مجموعة مختارة من أفضل العقارات في مواقع مميزة.'**
  String get selectedProperties;

  /// No description provided for @trustedOpportunities.
  ///
  /// In ar, this message translates to:
  /// **'فرص عقارية موثوقة بين يديك أينما كنت.'**
  String get trustedOpportunities;

  /// No description provided for @contactBestAgents.
  ///
  /// In ar, this message translates to:
  /// **'تواصل مع أفضل الوكلاء العقاريين بضغطة واحدة.'**
  String get contactBestAgents;

  /// No description provided for @apartments.
  ///
  /// In ar, this message translates to:
  /// **'شقق'**
  String get apartments;

  /// No description provided for @villas.
  ///
  /// In ar, this message translates to:
  /// **'فلل'**
  String get villas;

  /// No description provided for @lands.
  ///
  /// In ar, this message translates to:
  /// **'أراضٍ'**
  String get lands;

  /// No description provided for @allProperties.
  ///
  /// In ar, this message translates to:
  /// **'كل العقارات'**
  String get allProperties;

  /// No description provided for @featuredProperties.
  ///
  /// In ar, this message translates to:
  /// **'عقارات مميزة'**
  String get featuredProperties;

  /// No description provided for @featured.
  ///
  /// In ar, this message translates to:
  /// **'مميز'**
  String get featured;

  /// No description provided for @verified.
  ///
  /// In ar, this message translates to:
  /// **'موثوق'**
  String get verified;

  /// No description provided for @propertyDetails.
  ///
  /// In ar, this message translates to:
  /// **'تفاصيل العقار'**
  String get propertyDetails;

  /// No description provided for @propertyDescription.
  ///
  /// In ar, this message translates to:
  /// **'وصف العقار'**
  String get propertyDescription;

  /// No description provided for @propertyType.
  ///
  /// In ar, this message translates to:
  /// **'نوع العقار'**
  String get propertyType;

  /// No description provided for @price.
  ///
  /// In ar, this message translates to:
  /// **'السعر'**
  String get price;

  /// No description provided for @totalPrice.
  ///
  /// In ar, this message translates to:
  /// **'السعر الإجمالي'**
  String get totalPrice;

  /// No description provided for @area.
  ///
  /// In ar, this message translates to:
  /// **'المساحة'**
  String get area;

  /// No description provided for @bedrooms.
  ///
  /// In ar, this message translates to:
  /// **'غرف النوم'**
  String get bedrooms;

  /// No description provided for @bedroom.
  ///
  /// In ar, this message translates to:
  /// **'غرفة نوم'**
  String get bedroom;

  /// No description provided for @bathrooms.
  ///
  /// In ar, this message translates to:
  /// **'الحمامات'**
  String get bathrooms;

  /// No description provided for @bathroom.
  ///
  /// In ar, this message translates to:
  /// **'حمام'**
  String get bathroom;

  /// No description provided for @garage.
  ///
  /// In ar, this message translates to:
  /// **'جراج'**
  String get garage;

  /// No description provided for @floor.
  ///
  /// In ar, this message translates to:
  /// **'الطابق'**
  String get floor;

  /// No description provided for @location.
  ///
  /// In ar, this message translates to:
  /// **'الموقع'**
  String get location;

  /// No description provided for @city.
  ///
  /// In ar, this message translates to:
  /// **'المدينة'**
  String get city;

  /// No description provided for @areaDistrict.
  ///
  /// In ar, this message translates to:
  /// **'الحي / المنطقة'**
  String get areaDistrict;

  /// No description provided for @newCairo.
  ///
  /// In ar, this message translates to:
  /// **'القاهرة الجديدة'**
  String get newCairo;

  /// No description provided for @fifthSettlement.
  ///
  /// In ar, this message translates to:
  /// **'التجمع الخامس'**
  String get fifthSettlement;

  /// No description provided for @sheikhZayed.
  ///
  /// In ar, this message translates to:
  /// **'الشيخ زايد'**
  String get sheikhZayed;

  /// No description provided for @nasrCity.
  ///
  /// In ar, this message translates to:
  /// **'مدينة نصر'**
  String get nasrCity;

  /// No description provided for @maadi.
  ///
  /// In ar, this message translates to:
  /// **'المعادي'**
  String get maadi;

  /// No description provided for @october.
  ///
  /// In ar, this message translates to:
  /// **'6 أكتوبر'**
  String get october;

  /// No description provided for @northExtensions.
  ///
  /// In ar, this message translates to:
  /// **'التوسعات الشمالية'**
  String get northExtensions;

  /// No description provided for @lotusCompound.
  ///
  /// In ar, this message translates to:
  /// **'كمبوند اللوتس'**
  String get lotusCompound;

  /// No description provided for @badiaCompound.
  ///
  /// In ar, this message translates to:
  /// **'كمبوند بادية'**
  String get badiaCompound;

  /// No description provided for @chooseCity.
  ///
  /// In ar, this message translates to:
  /// **'اختر المدينة'**
  String get chooseCity;

  /// No description provided for @allCities.
  ///
  /// In ar, this message translates to:
  /// **'كل المدن'**
  String get allCities;

  /// No description provided for @projectStatus.
  ///
  /// In ar, this message translates to:
  /// **'حالة المشروع'**
  String get projectStatus;

  /// No description provided for @allDevelopers.
  ///
  /// In ar, this message translates to:
  /// **'كل المطورين'**
  String get allDevelopers;

  /// No description provided for @realEstateDeveloper.
  ///
  /// In ar, this message translates to:
  /// **'المطور العقاري'**
  String get realEstateDeveloper;

  /// No description provided for @budget.
  ///
  /// In ar, this message translates to:
  /// **'الميزانية'**
  String get budget;

  /// No description provided for @priceRange.
  ///
  /// In ar, this message translates to:
  /// **'نطاق السعر'**
  String get priceRange;

  /// No description provided for @anyPrice.
  ///
  /// In ar, this message translates to:
  /// **'أي سعر'**
  String get anyPrice;

  /// No description provided for @showResults.
  ///
  /// In ar, this message translates to:
  /// **'عرض النتائج'**
  String get showResults;

  /// No description provided for @forSale.
  ///
  /// In ar, this message translates to:
  /// **'للبيع'**
  String get forSale;

  /// No description provided for @forRent.
  ///
  /// In ar, this message translates to:
  /// **'للإيجار'**
  String get forRent;

  /// No description provided for @dailyRent.
  ///
  /// In ar, this message translates to:
  /// **'للإيجار اليومي'**
  String get dailyRent;

  /// No description provided for @propertyPurpose.
  ///
  /// In ar, this message translates to:
  /// **'الغرض'**
  String get propertyPurpose;

  /// No description provided for @propertyFeatures.
  ///
  /// In ar, this message translates to:
  /// **'مميزات العقار'**
  String get propertyFeatures;

  /// No description provided for @negotiable.
  ///
  /// In ar, this message translates to:
  /// **'قابل للتفاوض البسيط عند الجدية'**
  String get negotiable;

  /// No description provided for @propertyAddress.
  ///
  /// In ar, this message translates to:
  /// **'القاهرة الجديدة - التجمع الخامس - حي اللوتس'**
  String get propertyAddress;

  /// No description provided for @propertyExampleDescription.
  ///
  /// In ar, this message translates to:
  /// **'شقة فاخرة سوبر لوكس بموقع مميز في القاهرة الجديدة. تقع في الدور الثالث، وقريبة من جميع الخدمات. تقع في كمبوند اللوتس وبها جراج خاص.'**
  String get propertyExampleDescription;

  /// No description provided for @maintenanceAndGarageIncluded.
  ///
  /// In ar, this message translates to:
  /// **'السعر شامل وديعة الصيانة ورسوم الجراج'**
  String get maintenanceAndGarageIncluded;

  /// No description provided for @viewOnMap.
  ///
  /// In ar, this message translates to:
  /// **'عرض على الخريطة'**
  String get viewOnMap;

  /// No description provided for @exploreMap.
  ///
  /// In ar, this message translates to:
  /// **'استكشاف الخريطة'**
  String get exploreMap;

  /// No description provided for @chooseLocationOnMap.
  ///
  /// In ar, this message translates to:
  /// **'حدد موقعك على الخريطة'**
  String get chooseLocationOnMap;

  /// No description provided for @findNearbyProperties.
  ///
  /// In ar, this message translates to:
  /// **'وابحث عن أفضل العقارات القريبة منك'**
  String get findNearbyProperties;

  /// No description provided for @browseProperties.
  ///
  /// In ar, this message translates to:
  /// **'تصفح العقارات'**
  String get browseProperties;

  /// No description provided for @savedProperties.
  ///
  /// In ar, this message translates to:
  /// **'العقارات المفضلة'**
  String get savedProperties;

  /// No description provided for @noSavedProperties.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد عقارات محفوظة'**
  String get noSavedProperties;

  /// No description provided for @addFavoritesHint.
  ///
  /// In ar, this message translates to:
  /// **'ابدأ بإضافة العقارات إلى المفضلة'**
  String get addFavoritesHint;

  /// No description provided for @findLaterHint.
  ///
  /// In ar, this message translates to:
  /// **'لتتمكن من العثور عليها بسهولة لاحقًا'**
  String get findLaterHint;

  /// No description provided for @savedSearches.
  ///
  /// In ar, this message translates to:
  /// **'عمليات البحث المحفوظة'**
  String get savedSearches;

  /// No description provided for @savedAgo.
  ///
  /// In ar, this message translates to:
  /// **'تم الحفظ منذ {days} أيام'**
  String savedAgo(Object days);

  /// No description provided for @propertyCode.
  ///
  /// In ar, this message translates to:
  /// **'الرمز العقاري'**
  String get propertyCode;

  /// No description provided for @propertyTitle.
  ///
  /// In ar, this message translates to:
  /// **'عنوان الإعلان'**
  String get propertyTitle;

  /// No description provided for @enterPropertyTitle.
  ///
  /// In ar, this message translates to:
  /// **'مثال: شقة فاخرة من 3 غرف في مدينة نصر'**
  String get enterPropertyTitle;

  /// No description provided for @uploadPropertyPhotos.
  ///
  /// In ar, this message translates to:
  /// **'إضافة صور العقار'**
  String get uploadPropertyPhotos;

  /// No description provided for @photosQualityHint.
  ///
  /// In ar, this message translates to:
  /// **'أضف من 5 إلى 20 صورة عالية الجودة. الصور الجيدة تزيد فرص البيع بنسبة 80٪.'**
  String get photosQualityHint;

  /// No description provided for @dragPhotosHere.
  ///
  /// In ar, this message translates to:
  /// **'اسحب الصور هنا أو اضغط للرفع'**
  String get dragPhotosHere;

  /// No description provided for @chooseFromDevice.
  ///
  /// In ar, this message translates to:
  /// **'اختر من جهازك'**
  String get chooseFromDevice;

  /// No description provided for @uploadedPhotos.
  ///
  /// In ar, this message translates to:
  /// **'الصور المرفوعة ({count}/{max})'**
  String uploadedPhotos(Object count, Object max);

  /// No description provided for @imageFormatsHint.
  ///
  /// In ar, this message translates to:
  /// **'PNG أو JPG أو WEBP — الحد الأقصى 10 ميجابايت للصورة'**
  String get imageFormatsHint;

  /// No description provided for @delete.
  ///
  /// In ar, this message translates to:
  /// **'حذف'**
  String get delete;

  /// No description provided for @edit.
  ///
  /// In ar, this message translates to:
  /// **'تعديل'**
  String get edit;

  /// No description provided for @deleteSuccessfully.
  ///
  /// In ar, this message translates to:
  /// **'تم الحذف بنجاح'**
  String get deleteSuccessfully;

  /// No description provided for @propertyReviewPending.
  ///
  /// In ar, this message translates to:
  /// **'سنراجع تفاصيل عقارك وننشره قريبًا.'**
  String get propertyReviewPending;

  /// No description provided for @propertyAddedSuccessfully.
  ///
  /// In ar, this message translates to:
  /// **'تمت إضافة العقار بنجاح'**
  String get propertyAddedSuccessfully;

  /// No description provided for @backToDashboard.
  ///
  /// In ar, this message translates to:
  /// **'العودة إلى لوحة التحكم'**
  String get backToDashboard;

  /// No description provided for @viewProperty.
  ///
  /// In ar, this message translates to:
  /// **'عرض العقار'**
  String get viewProperty;

  /// No description provided for @millionEgpWords.
  ///
  /// In ar, this message translates to:
  /// **'مليونان وخمسمائة ألف جنيه مصري فقط لا غير'**
  String get millionEgpWords;

  /// No description provided for @installmentOptions.
  ///
  /// In ar, this message translates to:
  /// **'خيارات السداد (اختياري)'**
  String get installmentOptions;

  /// No description provided for @cash.
  ///
  /// In ar, this message translates to:
  /// **'كاش'**
  String get cash;

  /// No description provided for @installment.
  ///
  /// In ar, this message translates to:
  /// **'تقسيط'**
  String get installment;

  /// No description provided for @bankFinance.
  ///
  /// In ar, this message translates to:
  /// **'تمويل بنكي'**
  String get bankFinance;

  /// No description provided for @finishing.
  ///
  /// In ar, this message translates to:
  /// **'التشطيب'**
  String get finishing;

  /// No description provided for @fullyFinished.
  ///
  /// In ar, this message translates to:
  /// **'تشطيب كامل'**
  String get fullyFinished;

  /// No description provided for @unfinished.
  ///
  /// In ar, this message translates to:
  /// **'بدون تشطيب'**
  String get unfinished;

  /// No description provided for @hotelFinishing.
  ///
  /// In ar, this message translates to:
  /// **'تشطيب فندقي'**
  String get hotelFinishing;

  /// No description provided for @superLux.
  ///
  /// In ar, this message translates to:
  /// **'سوبر لوكس'**
  String get superLux;

  /// No description provided for @totalPriceEgp.
  ///
  /// In ar, this message translates to:
  /// **'السعر الإجمالي (ج.م)'**
  String get totalPriceEgp;

  /// No description provided for @currencyEgp.
  ///
  /// In ar, this message translates to:
  /// **'جنيه مصري'**
  String get currencyEgp;

  /// No description provided for @exampleNeighborhood.
  ///
  /// In ar, this message translates to:
  /// **'مثال: القطامية'**
  String get exampleNeighborhood;

  /// No description provided for @chooseDistrict.
  ///
  /// In ar, this message translates to:
  /// **'اختر الحي'**
  String get chooseDistrict;

  /// No description provided for @propertyDescriptionHint.
  ///
  /// In ar, this message translates to:
  /// **'اكتب وصفًا تفصيليًا للعقار يساعد المشتري على معرفة مميزاته.'**
  String get propertyDescriptionHint;

  /// No description provided for @videoLinkOptional.
  ///
  /// In ar, this message translates to:
  /// **'رابط فيديو (اختياري)'**
  String get videoLinkOptional;

  /// No description provided for @additionalNotes.
  ///
  /// In ar, this message translates to:
  /// **'ملاحظات إضافية'**
  String get additionalNotes;

  /// No description provided for @additionalNotesHint.
  ///
  /// In ar, this message translates to:
  /// **'أدخل أي ملاحظات خاصة هنا...'**
  String get additionalNotesHint;

  /// No description provided for @previous.
  ///
  /// In ar, this message translates to:
  /// **'السابق'**
  String get previous;

  /// No description provided for @next.
  ///
  /// In ar, this message translates to:
  /// **'التالي'**
  String get next;

  /// No description provided for @publishListing.
  ///
  /// In ar, this message translates to:
  /// **'نشر الإعلان'**
  String get publishListing;

  /// No description provided for @propertyAdded.
  ///
  /// In ar, this message translates to:
  /// **'تمت إضافة العقار بنجاح'**
  String get propertyAdded;

  /// No description provided for @appointmentCalendar.
  ///
  /// In ar, this message translates to:
  /// **'التقويم'**
  String get appointmentCalendar;

  /// No description provided for @addNewAppointment.
  ///
  /// In ar, this message translates to:
  /// **'إضافة موعد جديد'**
  String get addNewAppointment;

  /// No description provided for @newAppointment.
  ///
  /// In ar, this message translates to:
  /// **'موعد جديد'**
  String get newAppointment;

  /// No description provided for @appointmentDetails.
  ///
  /// In ar, this message translates to:
  /// **'تفاصيل الموعد'**
  String get appointmentDetails;

  /// No description provided for @relatedProperty.
  ///
  /// In ar, this message translates to:
  /// **'العقار المرتبط'**
  String get relatedProperty;

  /// No description provided for @chooseProperty.
  ///
  /// In ar, this message translates to:
  /// **'اختر العقار...'**
  String get chooseProperty;

  /// No description provided for @appointmentType.
  ///
  /// In ar, this message translates to:
  /// **'نوع الموعد'**
  String get appointmentType;

  /// No description provided for @inspection.
  ///
  /// In ar, this message translates to:
  /// **'معاينة'**
  String get inspection;

  /// No description provided for @meeting.
  ///
  /// In ar, this message translates to:
  /// **'اجتماع'**
  String get meeting;

  /// No description provided for @handover.
  ///
  /// In ar, this message translates to:
  /// **'تسليم'**
  String get handover;

  /// No description provided for @other.
  ///
  /// In ar, this message translates to:
  /// **'أخرى'**
  String get other;

  /// No description provided for @appointmentConfirmed.
  ///
  /// In ar, this message translates to:
  /// **'مؤكد'**
  String get appointmentConfirmed;

  /// No description provided for @pendingConfirmation.
  ///
  /// In ar, this message translates to:
  /// **'بانتظار التأكيد'**
  String get pendingConfirmation;

  /// No description provided for @completed.
  ///
  /// In ar, this message translates to:
  /// **'منتهية'**
  String get completed;

  /// No description provided for @expiredAppointments.
  ///
  /// In ar, this message translates to:
  /// **'المواعيد المنتهية'**
  String get expiredAppointments;

  /// No description provided for @confirmedAppointments.
  ///
  /// In ar, this message translates to:
  /// **'المواعيد المؤكدة'**
  String get confirmedAppointments;

  /// No description provided for @thisMonth.
  ///
  /// In ar, this message translates to:
  /// **'هذا الشهر'**
  String get thisMonth;

  /// No description provided for @chooseDateToViewAppointments.
  ///
  /// In ar, this message translates to:
  /// **'اختر التاريخ لعرض المواعيد المتاحة'**
  String get chooseDateToViewAppointments;

  /// No description provided for @selectDate.
  ///
  /// In ar, this message translates to:
  /// **'حدد التاريخ'**
  String get selectDate;

  /// No description provided for @selectTime.
  ///
  /// In ar, this message translates to:
  /// **'حدد الوقت'**
  String get selectTime;

  /// No description provided for @appointmentTime.
  ///
  /// In ar, this message translates to:
  /// **'موعد المعاينة'**
  String get appointmentTime;

  /// No description provided for @confirmAppointment.
  ///
  /// In ar, this message translates to:
  /// **'تأكيد الموعد'**
  String get confirmAppointment;

  /// No description provided for @appointmentExample.
  ///
  /// In ar, this message translates to:
  /// **'معاينة شقة مدينة نصر'**
  String get appointmentExample;

  /// No description provided for @agentMeeting.
  ///
  /// In ar, this message translates to:
  /// **'اجتماع مع وكيل عقارات'**
  String get agentMeeting;

  /// No description provided for @villaInspection.
  ///
  /// In ar, this message translates to:
  /// **'معاينة فيلا الشيخ زايد'**
  String get villaInspection;

  /// No description provided for @maadiInspection.
  ///
  /// In ar, this message translates to:
  /// **'معاينة شقة المعادي'**
  String get maadiInspection;

  /// No description provided for @appointmentTomorrow.
  ///
  /// In ar, this message translates to:
  /// **'موعد المعاينة غدًا الساعة 10 صباحًا'**
  String get appointmentTomorrow;

  /// No description provided for @appointmentBookingTitle.
  ///
  /// In ar, this message translates to:
  /// **'حجز موعد للمعاينة'**
  String get appointmentBookingTitle;

  /// No description provided for @scheduleInspection.
  ///
  /// In ar, this message translates to:
  /// **'جدولة مواعيد معاينة العقار على الطبيعة والتواصل المباشر مع المالك لإتمام الاتفاق.'**
  String get scheduleInspection;

  /// No description provided for @directCommunication.
  ///
  /// In ar, this message translates to:
  /// **'المعاينة والتواصل المباشر'**
  String get directCommunication;

  /// No description provided for @directCommunicationDescription.
  ///
  /// In ar, this message translates to:
  /// **'احجز موعد المعاينة وتواصل مباشرة مع المالك أو الوسيط لمعرفة التفاصيل.'**
  String get directCommunicationDescription;

  /// No description provided for @legalReview.
  ///
  /// In ar, this message translates to:
  /// **'مراجعة الأوراق وتوقيع العقود'**
  String get legalReview;

  /// No description provided for @legalReviewDescription.
  ///
  /// In ar, this message translates to:
  /// **'فحص قانوني شامل للمستندات والوثائق الرسمية لضمان سلامة عملية الشراء.'**
  String get legalReviewDescription;

  /// No description provided for @secureTransaction.
  ///
  /// In ar, this message translates to:
  /// **'إتمام الصفقة بأمان'**
  String get secureTransaction;

  /// No description provided for @secureTransactionDescription.
  ///
  /// In ar, this message translates to:
  /// **'راجع المستندات وتأكد من التفاصيل قبل إتمام الشراء أو توقيع العقد.'**
  String get secureTransactionDescription;

  /// No description provided for @chooseRightProperty.
  ///
  /// In ar, this message translates to:
  /// **'اختيار العقار المناسب'**
  String get chooseRightProperty;

  /// No description provided for @chooseRightPropertyDescription.
  ///
  /// In ar, this message translates to:
  /// **'تصفح أفضل الخيارات وصفِّها للعثور على العقار الذي يلبي احتياجاتك بدقة.'**
  String get chooseRightPropertyDescription;

  /// No description provided for @contactUs.
  ///
  /// In ar, this message translates to:
  /// **'تواصل معنا'**
  String get contactUs;

  /// No description provided for @whatsapp.
  ///
  /// In ar, this message translates to:
  /// **'واتساب'**
  String get whatsapp;

  /// No description provided for @chat.
  ///
  /// In ar, this message translates to:
  /// **'دردشة'**
  String get chat;

  /// No description provided for @call.
  ///
  /// In ar, this message translates to:
  /// **'اتصال'**
  String get call;

  /// No description provided for @phoneCall.
  ///
  /// In ar, this message translates to:
  /// **'اتصال هاتفي'**
  String get phoneCall;

  /// No description provided for @helpAndSupport.
  ///
  /// In ar, this message translates to:
  /// **'المساعدة والدعم'**
  String get helpAndSupport;

  /// No description provided for @settingsAndHelp.
  ///
  /// In ar, this message translates to:
  /// **'الإعدادات والمساعدة'**
  String get settingsAndHelp;

  /// No description provided for @termsAndConditions.
  ///
  /// In ar, this message translates to:
  /// **'الشروط والأحكام'**
  String get termsAndConditions;

  /// No description provided for @privacyPolicy.
  ///
  /// In ar, this message translates to:
  /// **'سياسة الخصوصية'**
  String get privacyPolicy;

  /// No description provided for @faq.
  ///
  /// In ar, this message translates to:
  /// **'الأسئلة الشائعة'**
  String get faq;

  /// No description provided for @deleteAccount.
  ///
  /// In ar, this message translates to:
  /// **'حذف الحساب'**
  String get deleteAccount;

  /// No description provided for @faqAddPropertyQuestion.
  ///
  /// In ar, this message translates to:
  /// **'كيف يمكنني إضافة عقار جديد؟'**
  String get faqAddPropertyQuestion;

  /// No description provided for @faqEditAccountQuestion.
  ///
  /// In ar, this message translates to:
  /// **'كيف أقوم بتعديل بيانات حسابي؟'**
  String get faqEditAccountQuestion;

  /// No description provided for @faqPublishFeesQuestion.
  ///
  /// In ar, this message translates to:
  /// **'ما رسوم نشر إعلان عقاري؟'**
  String get faqPublishFeesQuestion;

  /// No description provided for @termsIntro.
  ///
  /// In ar, this message translates to:
  /// **'مرحبًا بكم في منصتنا العقارية. باستخدام هذا التطبيق، فإنكم توافقون على الالتزام بالشروط والأحكام التالية. يرجى قراءتها بعناية قبل استخدام خدماتنا.'**
  String get termsIntro;

  /// No description provided for @termsUseTitle.
  ///
  /// In ar, this message translates to:
  /// **'1. استخدام الخدمة'**
  String get termsUseTitle;

  /// No description provided for @termsUseBody.
  ///
  /// In ar, this message translates to:
  /// **'يجب أن يكون عمرك 18 عامًا أو أكثر لاستخدام هذه الخدمة. أنت مسؤول عن الحفاظ على سرية معلومات حسابك.'**
  String get termsUseBody;

  /// No description provided for @termsContentTitle.
  ///
  /// In ar, this message translates to:
  /// **'2. المحتوى'**
  String get termsContentTitle;

  /// No description provided for @termsContentBody.
  ///
  /// In ar, this message translates to:
  /// **'يجب أن تكون جميع المعلومات المقدمة في القوائم العقارية دقيقة ومحدثة. نحتفظ بالحق في إزالة أي محتوى ينتهك سياساتنا.'**
  String get termsContentBody;

  /// No description provided for @termsLiabilityTitle.
  ///
  /// In ar, this message translates to:
  /// **'3. تحديد المسؤولية'**
  String get termsLiabilityTitle;

  /// No description provided for @termsLiabilityBody.
  ///
  /// In ar, this message translates to:
  /// **'لا نتحمل المسؤولية عن أي أضرار مباشرة أو غير مباشرة تنشأ عن استخدامك للمنصة أو عدم قدرتك على استخدامها.'**
  String get termsLiabilityBody;

  /// No description provided for @privacyIntro.
  ///
  /// In ar, this message translates to:
  /// **'نحن نقدر خصوصيتك ونلتزم بحماية بياناتك الشخصية. توضح هذه السياسة كيفية جمع معلوماتك واستخدامها ومشاركتها.'**
  String get privacyIntro;

  /// No description provided for @privacyCollectionTitle.
  ///
  /// In ar, this message translates to:
  /// **'1. جمع المعلومات'**
  String get privacyCollectionTitle;

  /// No description provided for @privacyCollectionBody.
  ///
  /// In ar, this message translates to:
  /// **'نقوم بجمع المعلومات التي تقدمها لنا مباشرة عند إنشاء حساب، مثل الاسم وعنوان البريد الإلكتروني ورقم الهاتف.'**
  String get privacyCollectionBody;

  /// No description provided for @privacyUsageTitle.
  ///
  /// In ar, this message translates to:
  /// **'2. استخدام المعلومات'**
  String get privacyUsageTitle;

  /// No description provided for @privacyUsageBody.
  ///
  /// In ar, this message translates to:
  /// **'نستخدم معلوماتك لتقديم خدماتنا وتحسينها، والتواصل معك بشأن تحديثات الحساب أو العروض الترويجية.'**
  String get privacyUsageBody;

  /// No description provided for @privacySharingTitle.
  ///
  /// In ar, this message translates to:
  /// **'3. مشاركة المعلومات'**
  String get privacySharingTitle;

  /// No description provided for @privacySharingBody.
  ///
  /// In ar, this message translates to:
  /// **'لا نقوم ببيع معلوماتك الشخصية لأطراف ثالثة. قد نشارك معلوماتك مع مزودي الخدمات الذين يساعدوننا في تشغيل المنصة، وذلك بموجب اتفاقيات سرية صارمة.'**
  String get privacySharingBody;

  /// No description provided for @myProperties.
  ///
  /// In ar, this message translates to:
  /// **'عقاراتي'**
  String get myProperties;

  /// No description provided for @manageYourProperties.
  ///
  /// In ar, this message translates to:
  /// **'إدارة عقاراتك المضافة'**
  String get manageYourProperties;

  /// No description provided for @addProperty.
  ///
  /// In ar, this message translates to:
  /// **'أضف عقار'**
  String get addProperty;

  /// No description provided for @addPropertyDetails.
  ///
  /// In ar, this message translates to:
  /// **'أضف تفاصيل عقارك بسهولة'**
  String get addPropertyDetails;

  /// No description provided for @basicInformation.
  ///
  /// In ar, this message translates to:
  /// **'معلومات أساسية'**
  String get basicInformation;

  /// No description provided for @details.
  ///
  /// In ar, this message translates to:
  /// **'التفاصيل'**
  String get details;

  /// No description provided for @priceAndContact.
  ///
  /// In ar, this message translates to:
  /// **'السعر والتواصل'**
  String get priceAndContact;

  /// No description provided for @photosAndMedia.
  ///
  /// In ar, this message translates to:
  /// **'الصور والوسائط'**
  String get photosAndMedia;

  /// No description provided for @propertyOwner.
  ///
  /// In ar, this message translates to:
  /// **'مالك العقار'**
  String get propertyOwner;

  /// No description provided for @memberSince.
  ///
  /// In ar, this message translates to:
  /// **'عضو منذ {date}'**
  String memberSince(Object date);

  /// No description provided for @ownerName.
  ///
  /// In ar, this message translates to:
  /// **'أحمد محمد'**
  String get ownerName;

  /// No description provided for @rating.
  ///
  /// In ar, this message translates to:
  /// **'التقييم'**
  String get rating;

  /// No description provided for @viewPropertyDetails.
  ///
  /// In ar, this message translates to:
  /// **'تفاصيل العقار'**
  String get viewPropertyDetails;

  /// No description provided for @developer.
  ///
  /// In ar, this message translates to:
  /// **'المطور العقاري'**
  String get developer;

  /// No description provided for @searchLocationHint.
  ///
  /// In ar, this message translates to:
  /// **'ابحث عن موقع أو حي أو مشروع أو رمز عقاري'**
  String get searchLocationHint;

  /// No description provided for @chooseLanguage.
  ///
  /// In ar, this message translates to:
  /// **'اختيار اللغة'**
  String get chooseLanguage;

  /// No description provided for @arabic.
  ///
  /// In ar, this message translates to:
  /// **'العربية'**
  String get arabic;

  /// No description provided for @english.
  ///
  /// In ar, this message translates to:
  /// **'الإنجليزية'**
  String get english;

  /// No description provided for @language.
  ///
  /// In ar, this message translates to:
  /// **'اللغة'**
  String get language;

  /// No description provided for @cancel.
  ///
  /// In ar, this message translates to:
  /// **'إلغاء'**
  String get cancel;

  /// No description provided for @confirm.
  ///
  /// In ar, this message translates to:
  /// **'تأكيد'**
  String get confirm;

  /// No description provided for @done.
  ///
  /// In ar, this message translates to:
  /// **'تم'**
  String get done;

  /// No description provided for @loading.
  ///
  /// In ar, this message translates to:
  /// **'جارٍ التحميل...'**
  String get loading;

  /// No description provided for @retry.
  ///
  /// In ar, this message translates to:
  /// **'إعادة المحاولة'**
  String get retry;

  /// No description provided for @noData.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد بيانات'**
  String get noData;

  /// No description provided for @unknownError.
  ///
  /// In ar, this message translates to:
  /// **'حدث خطأ، يرجى المحاولة مرة أخرى'**
  String get unknownError;

  /// No description provided for @minutes.
  ///
  /// In ar, this message translates to:
  /// **'دقائق'**
  String get minutes;

  /// No description provided for @hours.
  ///
  /// In ar, this message translates to:
  /// **'ساعات'**
  String get hours;

  /// No description provided for @days.
  ///
  /// In ar, this message translates to:
  /// **'أيام'**
  String get days;

  /// No description provided for @january.
  ///
  /// In ar, this message translates to:
  /// **'يناير'**
  String get january;

  /// No description provided for @august.
  ///
  /// In ar, this message translates to:
  /// **'أغسطس'**
  String get august;

  /// No description provided for @saturday.
  ///
  /// In ar, this message translates to:
  /// **'السبت'**
  String get saturday;

  /// No description provided for @sunday.
  ///
  /// In ar, this message translates to:
  /// **'الأحد'**
  String get sunday;

  /// No description provided for @monday.
  ///
  /// In ar, this message translates to:
  /// **'الإثنين'**
  String get monday;

  /// No description provided for @tuesday.
  ///
  /// In ar, this message translates to:
  /// **'الثلاثاء'**
  String get tuesday;

  /// No description provided for @wednesday.
  ///
  /// In ar, this message translates to:
  /// **'الأربعاء'**
  String get wednesday;

  /// No description provided for @thursday.
  ///
  /// In ar, this message translates to:
  /// **'الخميس'**
  String get thursday;

  /// No description provided for @friday.
  ///
  /// In ar, this message translates to:
  /// **'الجمعة'**
  String get friday;

  /// No description provided for @passwordResetSuccessMessage.
  ///
  /// In ar, this message translates to:
  /// **'تم استعادة كلمة المرور بنجاح'**
  String get passwordResetSuccessMessage;

  /// No description provided for @currentPassword.
  ///
  /// In ar, this message translates to:
  /// **'كلمة المرور الحالية'**
  String get currentPassword;

  /// No description provided for @enterCurrentPassword.
  ///
  /// In ar, this message translates to:
  /// **'أدخل كلمة المرور الحالية'**
  String get enterCurrentPassword;

  /// No description provided for @allPropertyTypes.
  ///
  /// In ar, this message translates to:
  /// **'كل أنواع العقارات'**
  String get allPropertyTypes;

  /// No description provided for @minimumPrice.
  ///
  /// In ar, this message translates to:
  /// **'الحد الأدنى'**
  String get minimumPrice;

  /// No description provided for @maximumPrice.
  ///
  /// In ar, this message translates to:
  /// **'الحد الأقصى'**
  String get maximumPrice;

  /// No description provided for @leaveBlankForAnyPrice.
  ///
  /// In ar, this message translates to:
  /// **'اترك الحقل فارغًا لاختيار أي سعر'**
  String get leaveBlankForAnyPrice;

  /// No description provided for @invalidMinimumPrice.
  ///
  /// In ar, this message translates to:
  /// **'أدخل قيمة صحيحة للحد الأدنى للسعر'**
  String get invalidMinimumPrice;

  /// No description provided for @invalidMaximumPrice.
  ///
  /// In ar, this message translates to:
  /// **'أدخل قيمة صحيحة للحد الأقصى للسعر'**
  String get invalidMaximumPrice;

  /// No description provided for @minimumPriceExceedsMaximum.
  ///
  /// In ar, this message translates to:
  /// **'الحد الأدنى للسعر لا يمكن أن يكون أكبر من الحد الأقصى'**
  String get minimumPriceExceedsMaximum;

  /// No description provided for @propertyTypesLoadFailed.
  ///
  /// In ar, this message translates to:
  /// **'تعذر تحميل أنواع العقارات'**
  String get propertyTypesLoadFailed;

  /// No description provided for @cityArea.
  ///
  /// In ar, this message translates to:
  /// **'المدينة / المنطقة'**
  String get cityArea;

  /// No description provided for @administrativeCapital.
  ///
  /// In ar, this message translates to:
  /// **'العاصمة الإدارية'**
  String get administrativeCapital;

  /// No description provided for @readyToMoveIn.
  ///
  /// In ar, this message translates to:
  /// **'جاهز للاستلام'**
  String get readyToMoveIn;

  /// No description provided for @underConstruction.
  ///
  /// In ar, this message translates to:
  /// **'تحت الإنشاء'**
  String get underConstruction;

  /// No description provided for @noPermissionForAction.
  ///
  /// In ar, this message translates to:
  /// **'ليس لديك صلاحية لتنفيذ هذا الإجراء'**
  String get noPermissionForAction;

  /// No description provided for @appointmentNotFound.
  ///
  /// In ar, this message translates to:
  /// **'الموعد غير موجود'**
  String get appointmentNotFound;

  /// No description provided for @appointmentStateConflict.
  ///
  /// In ar, this message translates to:
  /// **'لا يمكن تنفيذ هذا الإجراء بسبب حالة الموعد أو توقيته الحالي'**
  String get appointmentStateConflict;

  /// No description provided for @appointmentRescheduledMessage.
  ///
  /// In ar, this message translates to:
  /// **'تم تغيير موعد الحجز بنجاح'**
  String get appointmentRescheduledMessage;

  /// No description provided for @appointmentCancelledMessage.
  ///
  /// In ar, this message translates to:
  /// **'تم إلغاء الموعد'**
  String get appointmentCancelledMessage;

  /// No description provided for @appointmentUpdatedMessage.
  ///
  /// In ar, this message translates to:
  /// **'تم تحديث حالة الموعد'**
  String get appointmentUpdatedMessage;

  /// No description provided for @cancelAppointment.
  ///
  /// In ar, this message translates to:
  /// **'إلغاء الموعد'**
  String get cancelAppointment;

  /// No description provided for @cancelAppointmentQuestion.
  ///
  /// In ar, this message translates to:
  /// **'هل تريد إلغاء هذا الموعد؟'**
  String get cancelAppointmentQuestion;

  /// No description provided for @cancelAppointmentWarning.
  ///
  /// In ar, this message translates to:
  /// **'لا يمكن التراجع عن هذا الإجراء.'**
  String get cancelAppointmentWarning;

  /// No description provided for @keepAppointment.
  ///
  /// In ar, this message translates to:
  /// **'الاحتفاظ بالموعد'**
  String get keepAppointment;

  /// No description provided for @rejectAppointment.
  ///
  /// In ar, this message translates to:
  /// **'رفض الموعد'**
  String get rejectAppointment;

  /// No description provided for @rejectAppointmentQuestion.
  ///
  /// In ar, this message translates to:
  /// **'هل تريد رفض هذا الموعد؟'**
  String get rejectAppointmentQuestion;

  /// No description provided for @markAppointmentCompleted.
  ///
  /// In ar, this message translates to:
  /// **'تحديد الموعد كمكتمل'**
  String get markAppointmentCompleted;

  /// No description provided for @markAppointmentNoShow.
  ///
  /// In ar, this message translates to:
  /// **'تسجيل عدم حضور الزائر'**
  String get markAppointmentNoShow;

  /// No description provided for @markNoShowQuestion.
  ///
  /// In ar, this message translates to:
  /// **'هل تريد تسجيل عدم حضور الزائر؟'**
  String get markNoShowQuestion;

  /// No description provided for @actionFailed.
  ///
  /// In ar, this message translates to:
  /// **'تعذر إتمام الإجراء'**
  String get actionFailed;

  /// No description provided for @rescheduleAppointment.
  ///
  /// In ar, this message translates to:
  /// **'إعادة جدولة الموعد'**
  String get rescheduleAppointment;

  /// No description provided for @chooseNewAppointmentTime.
  ///
  /// In ar, this message translates to:
  /// **'اختر التاريخ والوقت الجديدين'**
  String get chooseNewAppointmentTime;

  /// No description provided for @confirmNewTime.
  ///
  /// In ar, this message translates to:
  /// **'تأكيد الموعد الجديد'**
  String get confirmNewTime;

  /// No description provided for @associatedEstate.
  ///
  /// In ar, this message translates to:
  /// **'العقار المرتبط'**
  String get associatedEstate;

  /// No description provided for @statusCancelled.
  ///
  /// In ar, this message translates to:
  /// **'ملغي'**
  String get statusCancelled;

  /// No description provided for @statusRejected.
  ///
  /// In ar, this message translates to:
  /// **'مرفوض'**
  String get statusRejected;

  /// No description provided for @statusNoShow.
  ///
  /// In ar, this message translates to:
  /// **'لم يحضر'**
  String get statusNoShow;

  /// No description provided for @methodInPerson.
  ///
  /// In ar, this message translates to:
  /// **'مقابلة شخصية'**
  String get methodInPerson;

  /// No description provided for @methodVideoCall.
  ///
  /// In ar, this message translates to:
  /// **'مكالمة فيديو'**
  String get methodVideoCall;

  /// No description provided for @appointmentDateLabel.
  ///
  /// In ar, this message translates to:
  /// **'التاريخ'**
  String get appointmentDateLabel;

  /// No description provided for @appointmentTimeLabel.
  ///
  /// In ar, this message translates to:
  /// **'الوقت'**
  String get appointmentTimeLabel;

  /// No description provided for @appointmentMethodLabel.
  ///
  /// In ar, this message translates to:
  /// **'طريقة الاجتماع'**
  String get appointmentMethodLabel;

  /// No description provided for @searchAndResults.
  ///
  /// In ar, this message translates to:
  /// **'البحث والنتائج'**
  String get searchAndResults;

  /// No description provided for @filtersTitle.
  ///
  /// In ar, this message translates to:
  /// **'الفلاتر'**
  String get filtersTitle;

  /// No description provided for @reset.
  ///
  /// In ar, this message translates to:
  /// **'إعادة ضبط'**
  String get reset;

  /// No description provided for @country.
  ///
  /// In ar, this message translates to:
  /// **'الدولة'**
  String get country;

  /// No description provided for @allCountries.
  ///
  /// In ar, this message translates to:
  /// **'كل الدول'**
  String get allCountries;

  /// No description provided for @stateGovernorate.
  ///
  /// In ar, this message translates to:
  /// **'المحافظة / المنطقة'**
  String get stateGovernorate;

  /// No description provided for @allStates.
  ///
  /// In ar, this message translates to:
  /// **'كل المحافظات'**
  String get allStates;

  /// No description provided for @areaRangeSqm.
  ///
  /// In ar, this message translates to:
  /// **'نطاق المساحة (م²)'**
  String get areaRangeSqm;

  /// No description provided for @invalidMinimumArea.
  ///
  /// In ar, this message translates to:
  /// **'أدخل قيمة صحيحة للحد الأدنى للمساحة'**
  String get invalidMinimumArea;

  /// No description provided for @invalidMaximumArea.
  ///
  /// In ar, this message translates to:
  /// **'أدخل قيمة صحيحة للحد الأقصى للمساحة'**
  String get invalidMaximumArea;

  /// No description provided for @minimumAreaExceedsMaximum.
  ///
  /// In ar, this message translates to:
  /// **'الحد الأدنى للمساحة لا يمكن أن يكون أكبر من الحد الأقصى'**
  String get minimumAreaExceedsMaximum;

  /// No description provided for @propertyTypesSignInRequired.
  ///
  /// In ar, this message translates to:
  /// **'سجل الدخول للتصفية حسب نوع العقار'**
  String get propertyTypesSignInRequired;

  /// No description provided for @sortResultsBy.
  ///
  /// In ar, this message translates to:
  /// **'ترتيب النتائج حسب'**
  String get sortResultsBy;

  /// No description provided for @sortNewest.
  ///
  /// In ar, this message translates to:
  /// **'الأحدث إضافة'**
  String get sortNewest;

  /// No description provided for @sortOldest.
  ///
  /// In ar, this message translates to:
  /// **'الأقدم إضافة'**
  String get sortOldest;

  /// No description provided for @sortPriceLowToHigh.
  ///
  /// In ar, this message translates to:
  /// **'السعر: من الأقل إلى الأعلى'**
  String get sortPriceLowToHigh;

  /// No description provided for @sortPriceHighToLow.
  ///
  /// In ar, this message translates to:
  /// **'السعر: من الأعلى إلى الأقل'**
  String get sortPriceHighToLow;

  /// No description provided for @sortAreaSmallToLarge.
  ///
  /// In ar, this message translates to:
  /// **'المساحة: من الأصغر إلى الأكبر'**
  String get sortAreaSmallToLarge;

  /// No description provided for @sortAreaLargeToSmall.
  ///
  /// In ar, this message translates to:
  /// **'المساحة: من الأكبر إلى الأصغر'**
  String get sortAreaLargeToSmall;

  /// No description provided for @availableResultsCount.
  ///
  /// In ar, this message translates to:
  /// **'النتائج المتاحة ({count})'**
  String availableResultsCount(Object count);

  /// No description provided for @noMatchingProperties.
  ///
  /// In ar, this message translates to:
  /// **'لا يوجد عقارات مطابقة'**
  String get noMatchingProperties;

  /// No description provided for @tryAdjustingFilters.
  ///
  /// In ar, this message translates to:
  /// **'جرب تعديل الفلاتر أو كلمة البحث'**
  String get tryAdjustingFilters;

  /// No description provided for @searchErrorFallback.
  ///
  /// In ar, this message translates to:
  /// **'حدث خطأ أثناء البحث'**
  String get searchErrorFallback;

  /// No description provided for @cityCairo.
  ///
  /// In ar, this message translates to:
  /// **'القاهرة'**
  String get cityCairo;

  /// No description provided for @cityZamalek.
  ///
  /// In ar, this message translates to:
  /// **'الزمالك'**
  String get cityZamalek;

  /// No description provided for @citySahel.
  ///
  /// In ar, this message translates to:
  /// **'الساحل'**
  String get citySahel;

  /// No description provided for @cityRiyadh.
  ///
  /// In ar, this message translates to:
  /// **'الرياض'**
  String get cityRiyadh;

  /// No description provided for @stateGiza.
  ///
  /// In ar, this message translates to:
  /// **'الجيزة'**
  String get stateGiza;

  /// No description provided for @countryEgypt.
  ///
  /// In ar, this message translates to:
  /// **'مصر'**
  String get countryEgypt;

  /// No description provided for @countrySaudiArabia.
  ///
  /// In ar, this message translates to:
  /// **'السعودية'**
  String get countrySaudiArabia;
  /// No description provided for @february.
  ///
  /// In ar, this message translates to:
  /// **'فبراير'**
  String get february;

  /// No description provided for @march.
  ///
  /// In ar, this message translates to:
  /// **'مارس'**
  String get march;

  /// No description provided for @april.
  ///
  /// In ar, this message translates to:
  /// **'أبريل'**
  String get april;

  /// No description provided for @may.
  ///
  /// In ar, this message translates to:
  /// **'مايو'**
  String get may;

  /// No description provided for @june.
  ///
  /// In ar, this message translates to:
  /// **'يونيو'**
  String get june;

  /// No description provided for @july.
  ///
  /// In ar, this message translates to:
  /// **'يوليو'**
  String get july;

  /// No description provided for @september.
  ///
  /// In ar, this message translates to:
  /// **'سبتمبر'**
  String get september;

  /// No description provided for @octoberMonth.
  ///
  /// In ar, this message translates to:
  /// **'أكتوبر'**
  String get octoberMonth;

  /// No description provided for @november.
  ///
  /// In ar, this message translates to:
  /// **'نوفمبر'**
  String get november;

  /// No description provided for @december.
  ///
  /// In ar, this message translates to:
  /// **'ديسمبر'**
  String get december;

  /// No description provided for @sundayShort.
  ///
  /// In ar, this message translates to:
  /// **'أحد'**
  String get sundayShort;

  /// No description provided for @mondayShort.
  ///
  /// In ar, this message translates to:
  /// **'إثن'**
  String get mondayShort;

  /// No description provided for @tuesdayShort.
  ///
  /// In ar, this message translates to:
  /// **'ثلاث'**
  String get tuesdayShort;

  /// No description provided for @wednesdayShort.
  ///
  /// In ar, this message translates to:
  /// **'أرب'**
  String get wednesdayShort;

  /// No description provided for @thursdayShort.
  ///
  /// In ar, this message translates to:
  /// **'خمس'**
  String get thursdayShort;

  /// No description provided for @fridayShort.
  ///
  /// In ar, this message translates to:
  /// **'جمع'**
  String get fridayShort;

  /// No description provided for @saturdayShort.
  ///
  /// In ar, this message translates to:
  /// **'سبت'**
  String get saturdayShort;

  /// No description provided for @appointmentsCountLabel.
  ///
  /// In ar, this message translates to:
  /// **'مواعيد'**
  String get appointmentsCountLabel;

  /// No description provided for @confirmedCountLabel.
  ///
  /// In ar, this message translates to:
  /// **'مؤكدة'**
  String get confirmedCountLabel;

  /// No description provided for @finishedCountLabel.
  ///
  /// In ar, this message translates to:
  /// **'منتهية'**
  String get finishedCountLabel;

  /// No description provided for @noAppointments.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد مواعيد'**
  String get noAppointments;

  /// No description provided for @noActiveAppointments.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد مواعيد نشطة'**
  String get noActiveAppointments;

  /// No description provided for @showAll.
  ///
  /// In ar, this message translates to:
  /// **'عرض الكل'**
  String get showAll;

  /// No description provided for @egyptianPound.
  ///
  /// In ar, this message translates to:
  /// **'ج.م'**
  String get egyptianPound;

  /// No description provided for @daily.
  ///
  /// In ar, this message translates to:
  /// **'يومياً'**
  String get daily;

  /// No description provided for @monthly.
  ///
  /// In ar, this message translates to:
  /// **'شهرياً'**
  String get monthly;

  /// No description provided for @yearly.
  ///
  /// In ar, this message translates to:
  /// **'سنوياً'**
  String get yearly;

  /// No description provided for @showOnMap.
  ///
  /// In ar, this message translates to:
  /// **'عرض على الخريطة'**
  String get showOnMap;

  /// No description provided for @bookViewingAppointment.
  ///
  /// In ar, this message translates to:
  /// **'حجز موعد للمعاينة'**
  String get bookViewingAppointment;

  /// No description provided for @loginToManageFavorites.
  ///
  /// In ar, this message translates to:
  /// **'من فضلك سجل الدخول لإدارة العقارات المفضلة'**
  String get loginToManageFavorites;

  /// No description provided for @apartment.
  ///
  /// In ar, this message translates to:
  /// **'شقة'**
  String get apartment;

  /// No description provided for @ownerPropertiesTitle.
  ///
  /// In ar, this message translates to:
  /// **'عقاراتي'**
  String get ownerPropertiesTitle;

  /// No description provided for @deletePropertyTitle.
  ///
  /// In ar, this message translates to:
  /// **'حذف العقار'**
  String get deletePropertyTitle;

  /// No description provided for @confirmDeleteProperty.
  ///
  /// In ar, this message translates to:
  /// **'هل أنت متأكد من حذف هذا العقار؟'**
  String get confirmDeleteProperty;

  /// No description provided for @deletePropertyAction.
  ///
  /// In ar, this message translates to:
  /// **'حذف'**
  String get deletePropertyAction;

  /// No description provided for @cancelAction.
  ///
  /// In ar, this message translates to:
  /// **'إلغاء'**
  String get cancelAction;

  /// No description provided for @propertyDeletedSuccessfully.
  ///
  /// In ar, this message translates to:
  /// **'تم حذف العقار بنجاح'**
  String get propertyDeletedSuccessfully;

  /// No description provided for @noPropertiesFound.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد عقارات'**
  String get noPropertiesFound;

  /// No description provided for @forSharing.
  ///
  /// In ar, this message translates to:
  /// **'للمشاركة'**
  String get forSharing;

  /// No description provided for @editPropertyAction.
  ///
  /// In ar, this message translates to:
  /// **'تعديل'**
  String get editPropertyAction;

  /// No description provided for @noNotifications.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد إشعارات حالياً'**
  String get noNotifications;

  /// No description provided for @noNotificationsDescription.
  ///
  /// In ar, this message translates to:
  /// **'سنقوم بإشعارك فور توفر تحديثات أو عقارات جديدة'**
  String get noNotificationsDescription;

  /// No description provided for @older.
  ///
  /// In ar, this message translates to:
  /// **'الأقدم'**
  String get older;

  /// No description provided for @noMessages.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد رسائل'**
  String get noMessages;

  /// No description provided for @searchMessagesHint.
  ///
  /// In ar, this message translates to:
  /// **'ابحث داخل الرسائل...'**
  String get searchMessagesHint;

  /// No description provided for @allMessagesFilter.
  ///
  /// In ar, this message translates to:
  /// **'الكل'**
  String get allMessagesFilter;

  /// No description provided for @readMessagesFilter.
  ///
  /// In ar, this message translates to:
  /// **'المقروءة'**
  String get readMessagesFilter;

  /// No description provided for @unreadMessagesFilter.
  ///
  /// In ar, this message translates to:
  /// **'غير مقروءة'**
  String get unreadMessagesFilter;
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
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
