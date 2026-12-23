// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'عقار رود';

  @override
  String get welcomeBack => 'مرحباً بعودتك 👋';

  @override
  String get login => 'تسجيل الدخول';

  @override
  String get logout => 'تسجيل الخروج';

  @override
  String get createAccount => 'إنشاء حساب';

  @override
  String get createYourAccount => 'أنشئ حسابك';

  @override
  String get signUp => 'إنشاء حساب جديد';

  @override
  String get signIn => 'تسجيل الدخول';

  @override
  String get userJourney => 'مسار المستخدم';

  @override
  String get smartRealEstateSolutions => 'حلول ذكية لكل احتياتاجتك العقاريه';

  @override
  String get guestBrowse => 'تصفح كزائر';

  @override
  String get forgotPassword => 'هل نسيت كلمة المرور؟';

  @override
  String get resetPassword => 'إعادة تعيين كلمة المرور';

  @override
  String get resetPasswordByPhone => 'إعادة التعيين باستخدام رقم الهاتف';

  @override
  String get resetPasswordByEmail => 'إعادة التعيين باستخدام البريد الإلكتروني';

  @override
  String get backToLogin => 'الرجوع إلى تسجيل الدخول';

  @override
  String get alreadyHaveAccount => 'لديك حساب بالفعل؟';

  @override
  String get dontHaveAccount => 'ليس لديك حساب؟';

  @override
  String get startYourRealEstateJourney => 'ابدأ رحلتك العقارية';

  @override
  String get loginIntro =>
      'سجّل دخولك للوصول إلى آلاف العقارات والمشاريع المختارة، وتابع طلباتك ومواعيدك بكل سهولة.';

  @override
  String get username => 'اسم المستخدم';

  @override
  String get enterUsername => 'أدخل اسم المستخدم';

  @override
  String get phoneNumber => 'رقم الهاتف';

  @override
  String get nationalId => 'الرقم القومي';

  @override
  String get asShownOnId => 'كما هو موضح بالبطاقة';

  @override
  String get email => 'البريد الإلكتروني';

  @override
  String get enterEmail => 'أدخل بريدك الإلكتروني';

  @override
  String get password => 'كلمة المرور';

  @override
  String get newPassword => 'كلمة المرور الجديدة';

  @override
  String get confirmPassword => 'تأكيد كلمة المرور';

  @override
  String get confirmNewPassword => 'تأكيد كلمة المرور الجديدة';

  @override
  String get enterPassword => 'أدخل كلمة المرور';

  @override
  String get passwordStrength => 'قوة كلمة المرور';

  @override
  String get changePassword => 'تغيير كلمة المرور';

  @override
  String get passwordChangedSuccessfully => 'تم تغيير كلمة المرور بنجاح';

  @override
  String get passwordRequirements => 'يجب أن تحتوي كلمة المرور على:';

  @override
  String get passwordMinLength => '8 أحرف على الأقل';

  @override
  String get passwordUpperLower => 'حرف كبير وحرف صغير';

  @override
  String get passwordOneNumber => 'رقم واحد على الأقل';

  @override
  String get passwordSpecialCharacter => 'رمز خاص مثل (*@\$&)';

  @override
  String get verify => 'تحقق';

  @override
  String get verificationCode => 'رمز التحقق';

  @override
  String get enterVerificationCode => 'أدخل رمز التحقق';

  @override
  String get sendVerificationCode => 'إرسال رمز التحقق';

  @override
  String get resendCode => 'إعادة إرسال الرمز';

  @override
  String get resendLink => 'إعادة إرسال الرابط';

  @override
  String get changeEmail => 'تغيير البريد الإلكتروني';

  @override
  String get checkYourEmail => 'تحقق من بريدك الإلكتروني';

  @override
  String get emailResetLinkSent =>
      'لقد أرسلنا إليك رابط إعادة تعيين كلمة المرور إلى بريدك الإلكتروني.';

  @override
  String get emailVerificationSent => 'أرسلنا رمز التحقق إلى بريدك الإلكتروني.';

  @override
  String get phoneVerificationSent =>
      'سيتم إرسال رمز تحقق إلى رقم هاتفك. يُرجى إدخاله لمتابعة العملية.';

  @override
  String get enterPhoneForReset =>
      'أدخل رقم هاتفك، وسنرسل إليك رمز تحقق لإعادة تعيين كلمة المرور.';

  @override
  String get enterEmailOrPhoneForReset =>
      'أدخل بريدك الإلكتروني أو رقم هاتفك، وسنرسل إليك رابطًا لإعادة تعيين كلمة المرور.';

  @override
  String get checkSpamFolder =>
      'تحقق من مجلد البريد العشوائي أو العروض الترويجية، وتأكد من صحة البريد الإلكتروني المُدخل.';

  @override
  String get checkLinkedEmail =>
      'تأكد من إدخال البريد الإلكتروني المرتبط بحسابك في منصة عقار رود.';

  @override
  String get checkLinkedPhone =>
      'تأكد من إدخال رقم الهاتف المرتبط بحسابك في منصة عقار رود.';

  @override
  String get codeNotReceived => 'لم يصلك الرمز؟';

  @override
  String resendAvailableIn(Object time) {
    return 'يمكنك طلب إرسال رمز جديد خلال $time.';
  }

  @override
  String resendLinkAvailableIn(Object time) {
    return 'يمكنك طلب إرسال رابط جديد خلال $time.';
  }

  @override
  String resendCodeIn(Object time) {
    return 'إعادة إرسال الرمز خلال $time';
  }

  @override
  String get agreeToInformation => 'أوافق على البيانات المذكورة أعلاه';

  @override
  String get nationalIdHint => 'كما هو موضح بالبطاقة';

  @override
  String get requiredField => 'هذا الحقل مطلوب';

  @override
  String get invalidPhoneNumber => 'يرجى إدخال رقم هاتف صحيح';

  @override
  String get invalidEmail => 'يرجى إدخال بريد إلكتروني صحيح';

  @override
  String get invalidNationalId => 'الرقم القومي يجب أن يتكون من 14 رقمًا';

  @override
  String get passwordRequirementsNotMet =>
      'كلمة المرور لا تستوفي الشروط المطلوبة';

  @override
  String get passwordsDoNotMatch => 'كلمتا المرور غير متطابقتين';

  @override
  String get mustConfirmInformation => 'يجب الموافقة على البيانات للمتابعة';

  @override
  String get accountCreatedSuccessfully => 'تم إنشاء حسابك بنجاح';

  @override
  String get firstName => 'الاسم الأول';

  @override
  String get enterFirstName => 'أدخل الاسم الأول';

  @override
  String get lastName => 'اسم العائلة';

  @override
  String get enterLastName => 'أدخل اسم العائلة';

  @override
  String get accountType => 'نوع الحساب';

  @override
  String get selectAccountType => 'اختر نوع الحساب';

  @override
  String get roleBuyer => 'مشتري';

  @override
  String get roleOwner => 'صاحب عقار';

  @override
  String get invalidOrExpiredCode => 'رمز التحقق غير صحيح أو منتهي الصلاحية';

  @override
  String get verificationCodeResent =>
      'تم إرسال رمز تحقق جديد إلى بريدك الإلكتروني';

  @override
  String get registrationFailed => 'تعذر إنشاء الحساب';

  @override
  String get noInternetConnection =>
      'لا يوجد اتصال بالإنترنت، يرجى التحقق من الاتصال والمحاولة مرة أخرى';

  @override
  String get tooManyRequests =>
      'محاولات كثيرة، يرجى الانتظار قليلًا ثم المحاولة مرة أخرى';

  @override
  String get roleNotAllowed => 'نوع الحساب المحدد غير متاح للتسجيل';

  @override
  String get ok => 'حسنًا';

  @override
  String get support => 'الدعم';

  @override
  String get or => 'أو';

  @override
  String get home => 'الرئيسية';

  @override
  String get favorites => 'المفضلة';

  @override
  String get myAccount => 'حسابي';

  @override
  String get account => 'الحساب';

  @override
  String get profile => 'الملف الشخصي';

  @override
  String get editPersonalInfo => 'تعديل البيانات الشخصية';

  @override
  String get editData => 'تعديل البيانات';

  @override
  String get personalInformation => 'البيانات الشخصية';

  @override
  String get changePhoto => 'تغيير الصورة';

  @override
  String get saveChanges => 'حفظ التغييرات';

  @override
  String get notifications => 'الإشعارات';

  @override
  String get today => 'اليوم';

  @override
  String get yesterday => 'الأمس';

  @override
  String get twoHoursAgo => 'منذ ساعتين';

  @override
  String get fiveHoursAgo => 'منذ 5 ساعات';

  @override
  String get newPropertyMatchesSearch => 'عقار جديد يطابق بحثك';

  @override
  String get newPropertyNotification =>
      'تمت إضافة شقة من 3 غرف نوم في المارينا بسعر مناسب لك.';

  @override
  String get priceDrop => 'انخفاض في السعر';

  @override
  String get priceDropNotification =>
      'انخفض سعر الفيلا التي حفظتها في المرابع العربية بنسبة 5٪.';

  @override
  String get newMessageFromAgent => 'رسالة جديدة من الوكيل';

  @override
  String get messageFromAgent => 'أحمد أرسل لك رسالة بخصوص موعد المعاينة غدًا.';

  @override
  String get appUpdate => 'تحديث التطبيق';

  @override
  String get appUpdateDescription =>
      'تم تحديث التطبيق بميزات جديدة لتسهيل البحث عن عقارك.';

  @override
  String get all => 'الكل';

  @override
  String get unread => 'غير مقروءة';

  @override
  String get read => 'المقروءة';

  @override
  String get viewAll => 'عرض الكل';

  @override
  String get search => 'بحث';

  @override
  String get searchFavorites => 'ابحث في المفضلة...';

  @override
  String get searchMessages => 'ابحث في الرسائل...';

  @override
  String get searchPropertyHint => 'ابحث عن موقع أو حي أو مشروع أو رمز عقاري';

  @override
  String get discoverYourNextHome => 'اكتشف منزلك القادم في قلب الجمهورية';

  @override
  String get integratedPropertySearch =>
      'نقدم لك تجربة بحث عقارية\n متكاملة\n\n لمساعدتك في العثور على\n المكان المثالي.';

  @override
  String get luxuryStartsHere => 'حياة راقية تبدأ من هنا';

  @override
  String get searchPropertyEasily => 'ابحث عن عقارك بكل سهولة';

  @override
  String get investWithConfidence => 'استثمر بثقة مع عقار رود';

  @override
  String get selectedProperties =>
      'مجموعة مختارة من أفضل العقارات في مواقع مميزة.';

  @override
  String get trustedOpportunities => 'فرص عقارية موثوقة بين يديك أينما كنت.';

  @override
  String get contactBestAgents =>
      'تواصل مع أفضل الوكلاء العقاريين بضغطة واحدة.';

  @override
  String get apartments => 'شقق';

  @override
  String get villas => 'فلل';

  @override
  String get lands => 'أراضٍ';

  @override
  String get allProperties => 'كل العقارات';

  @override
  String get featuredProperties => 'عقارات مميزة';

  @override
  String get featured => 'مميز';

  @override
  String get verified => 'موثوق';

  @override
  String get propertyDetails => 'تفاصيل العقار';

  @override
  String get propertyDescription => 'وصف العقار';

  @override
  String get propertyType => 'نوع العقار';

  @override
  String get price => 'السعر';

  @override
  String get totalPrice => 'السعر الإجمالي';

  @override
  String get area => 'المساحة';

  @override
  String get bedrooms => 'غرف النوم';

  @override
  String get bedroom => 'غرفة نوم';

  @override
  String get bathrooms => 'الحمامات';

  @override
  String get bathroom => 'حمام';

  @override
  String get garage => 'جراج';

  @override
  String get floor => 'الطابق';

  @override
  String get location => 'الموقع';

  @override
  String get city => 'المدينة';

  @override
  String get areaDistrict => 'الحي / المنطقة';

  @override
  String get newCairo => 'القاهرة الجديدة';

  @override
  String get fifthSettlement => 'التجمع الخامس';

  @override
  String get sheikhZayed => 'الشيخ زايد';

  @override
  String get nasrCity => 'مدينة نصر';

  @override
  String get maadi => 'المعادي';

  @override
  String get october => '6 أكتوبر';

  @override
  String get northExtensions => 'التوسعات الشمالية';

  @override
  String get lotusCompound => 'كمبوند اللوتس';

  @override
  String get badiaCompound => 'كمبوند بادية';

  @override
  String get chooseCity => 'اختر المدينة';

  @override
  String get allCities => 'كل المدن';

  @override
  String get projectStatus => 'حالة المشروع';

  @override
  String get allDevelopers => 'كل المطورين';

  @override
  String get realEstateDeveloper => 'المطور العقاري';

  @override
  String get budget => 'الميزانية';

  @override
  String get priceRange => 'نطاق السعر';

  @override
  String get anyPrice => 'أي سعر';

  @override
  String get showResults => 'عرض النتائج';

  @override
  String get forSale => 'للبيع';

  @override
  String get forRent => 'للإيجار';

  @override
  String get dailyRent => 'للإيجار اليومي';

  @override
  String get propertyPurpose => 'الغرض';

  @override
  String get propertyFeatures => 'مميزات العقار';

  @override
  String get negotiable => 'قابل للتفاوض البسيط عند الجدية';

  @override
  String get propertyAddress => 'القاهرة الجديدة - التجمع الخامس - حي اللوتس';

  @override
  String get propertyExampleDescription =>
      'شقة فاخرة سوبر لوكس بموقع مميز في القاهرة الجديدة. تقع في الدور الثالث، وقريبة من جميع الخدمات. تقع في كمبوند اللوتس وبها جراج خاص.';

  @override
  String get maintenanceAndGarageIncluded =>
      'السعر شامل وديعة الصيانة ورسوم الجراج';

  @override
  String get viewOnMap => 'عرض على الخريطة';

  @override
  String get exploreMap => 'استكشاف الخريطة';

  @override
  String get chooseLocationOnMap => 'حدد موقعك على الخريطة';

  @override
  String get findNearbyProperties => 'وابحث عن أفضل العقارات القريبة منك';

  @override
  String get browseProperties => 'تصفح العقارات';

  @override
  String get savedProperties => 'العقارات المفضلة';

  @override
  String get noSavedProperties => 'لا توجد عقارات محفوظة';

  @override
  String get addFavoritesHint => 'ابدأ بإضافة العقارات إلى المفضلة';

  @override
  String get findLaterHint => 'لتتمكن من العثور عليها بسهولة لاحقًا';

  @override
  String get savedSearches => 'عمليات البحث المحفوظة';

  @override
  String savedAgo(Object days) {
    return 'تم الحفظ منذ $days أيام';
  }

  @override
  String get propertyCode => 'الرمز العقاري';

  @override
  String get propertyTitle => 'عنوان الإعلان';

  @override
  String get enterPropertyTitle => 'مثال: شقة فاخرة من 3 غرف في مدينة نصر';

  @override
  String get uploadPropertyPhotos => 'إضافة صور العقار';

  @override
  String get photosQualityHint =>
      'أضف من 5 إلى 20 صورة عالية الجودة. الصور الجيدة تزيد فرص البيع بنسبة 80٪.';

  @override
  String get dragPhotosHere => 'اسحب الصور هنا أو اضغط للرفع';

  @override
  String get chooseFromDevice => 'اختر من جهازك';

  @override
  String uploadedPhotos(Object count, Object max) {
    return 'الصور المرفوعة ($count/$max)';
  }

  @override
  String get imageFormatsHint =>
      'PNG أو JPG أو WEBP — الحد الأقصى 10 ميجابايت للصورة';

  @override
  String get delete => 'حذف';

  @override
  String get edit => 'تعديل';

  @override
  String get deleteSuccessfully => 'تم الحذف بنجاح';

  @override
  String get propertyReviewPending => 'سنراجع تفاصيل عقارك وننشره قريبًا.';

  @override
  String get propertyAddedSuccessfully => 'تمت إضافة العقار بنجاح';

  @override
  String get backToDashboard => 'العودة إلى لوحة التحكم';

  @override
  String get viewProperty => 'عرض العقار';

  @override
  String get millionEgpWords => 'مليونان وخمسمائة ألف جنيه مصري فقط لا غير';

  @override
  String get installmentOptions => 'خيارات السداد (اختياري)';

  @override
  String get cash => 'كاش';

  @override
  String get installment => 'تقسيط';

  @override
  String get bankFinance => 'تمويل بنكي';

  @override
  String get finishing => 'التشطيب';

  @override
  String get fullyFinished => 'تشطيب كامل';

  @override
  String get unfinished => 'بدون تشطيب';

  @override
  String get hotelFinishing => 'تشطيب فندقي';

  @override
  String get superLux => 'سوبر لوكس';

  @override
  String get totalPriceEgp => 'السعر الإجمالي (ج.م)';

  @override
  String get currencyEgp => 'جنيه مصري';

  @override
  String get exampleNeighborhood => 'مثال: القطامية';

  @override
  String get chooseDistrict => 'اختر الحي';

  @override
  String get propertyDescriptionHint =>
      'اكتب وصفًا تفصيليًا للعقار يساعد المشتري على معرفة مميزاته.';

  @override
  String get videoLinkOptional => 'رابط فيديو (اختياري)';

  @override
  String get additionalNotes => 'ملاحظات إضافية';

  @override
  String get additionalNotesHint => 'أدخل أي ملاحظات خاصة هنا...';

  @override
  String get previous => 'السابق';

  @override
  String get next => 'التالي';

  @override
  String get publishListing => 'نشر الإعلان';

  @override
  String get propertyAdded => 'تمت إضافة العقار بنجاح';

  @override
  String get appointmentCalendar => 'التقويم';

  @override
  String get addNewAppointment => 'إضافة موعد جديد';

  @override
  String get newAppointment => 'موعد جديد';

  @override
  String get appointmentDetails => 'تفاصيل الموعد';

  @override
  String get relatedProperty => 'العقار المرتبط';

  @override
  String get chooseProperty => 'اختر العقار...';

  @override
  String get appointmentType => 'نوع الموعد';

  @override
  String get inspection => 'معاينة';

  @override
  String get meeting => 'اجتماع';

  @override
  String get handover => 'تسليم';

  @override
  String get other => 'أخرى';

  @override
  String get appointmentConfirmed => 'مؤكد';

  @override
  String get pendingConfirmation => 'بانتظار التأكيد';

  @override
  String get completed => 'منتهية';

  @override
  String get expiredAppointments => 'المواعيد المنتهية';

  @override
  String get confirmedAppointments => 'المواعيد المؤكدة';

  @override
  String get thisMonth => 'هذا الشهر';

  @override
  String get chooseDateToViewAppointments =>
      'اختر التاريخ لعرض المواعيد المتاحة';

  @override
  String get selectDate => 'حدد التاريخ';

  @override
  String get selectTime => 'حدد الوقت';

  @override
  String get appointmentTime => 'موعد المعاينة';

  @override
  String get confirmAppointment => 'تأكيد الموعد';

  @override
  String get appointmentExample => 'معاينة شقة مدينة نصر';

  @override
  String get agentMeeting => 'اجتماع مع وكيل عقارات';

  @override
  String get villaInspection => 'معاينة فيلا الشيخ زايد';

  @override
  String get maadiInspection => 'معاينة شقة المعادي';

  @override
  String get appointmentTomorrow => 'موعد المعاينة غدًا الساعة 10 صباحًا';

  @override
  String get appointmentBookingTitle => 'حجز موعد للمعاينة';

  @override
  String get scheduleInspection =>
      'جدولة مواعيد معاينة العقار على الطبيعة والتواصل المباشر مع المالك لإتمام الاتفاق.';

  @override
  String get directCommunication => 'المعاينة والتواصل المباشر';

  @override
  String get directCommunicationDescription =>
      'احجز موعد المعاينة وتواصل مباشرة مع المالك أو الوسيط لمعرفة التفاصيل.';

  @override
  String get legalReview => 'مراجعة الأوراق وتوقيع العقود';

  @override
  String get legalReviewDescription =>
      'فحص قانوني شامل للمستندات والوثائق الرسمية لضمان سلامة عملية الشراء.';

  @override
  String get secureTransaction => 'إتمام الصفقة بأمان';

  @override
  String get secureTransactionDescription =>
      'راجع المستندات وتأكد من التفاصيل قبل إتمام الشراء أو توقيع العقد.';

  @override
  String get chooseRightProperty => 'اختيار العقار المناسب';

  @override
  String get chooseRightPropertyDescription =>
      'تصفح أفضل الخيارات وصفِّها للعثور على العقار الذي يلبي احتياجاتك بدقة.';

  @override
  String get contactUs => 'تواصل معنا';

  @override
  String get whatsapp => 'واتساب';

  @override
  String get chat => 'دردشة';

  @override
  String get call => 'اتصال';

  @override
  String get phoneCall => 'اتصال هاتفي';

  @override
  String get helpAndSupport => 'المساعدة والدعم';

  @override
  String get settingsAndHelp => 'الإعدادات والمساعدة';

  @override
  String get termsAndConditions => 'الشروط والأحكام';

  @override
  String get privacyPolicy => 'سياسة الخصوصية';

  @override
  String get faq => 'الأسئلة الشائعة';

  @override
  String get deleteAccount => 'حذف الحساب';

  @override
  String get faqAddPropertyQuestion => 'كيف يمكنني إضافة عقار جديد؟';

  @override
  String get faqEditAccountQuestion => 'كيف أقوم بتعديل بيانات حسابي؟';

  @override
  String get faqPublishFeesQuestion => 'ما رسوم نشر إعلان عقاري؟';

  @override
  String get termsIntro =>
      'مرحبًا بكم في منصتنا العقارية. باستخدام هذا التطبيق، فإنكم توافقون على الالتزام بالشروط والأحكام التالية. يرجى قراءتها بعناية قبل استخدام خدماتنا.';

  @override
  String get termsUseTitle => '1. استخدام الخدمة';

  @override
  String get termsUseBody =>
      'يجب أن يكون عمرك 18 عامًا أو أكثر لاستخدام هذه الخدمة. أنت مسؤول عن الحفاظ على سرية معلومات حسابك.';

  @override
  String get termsContentTitle => '2. المحتوى';

  @override
  String get termsContentBody =>
      'يجب أن تكون جميع المعلومات المقدمة في القوائم العقارية دقيقة ومحدثة. نحتفظ بالحق في إزالة أي محتوى ينتهك سياساتنا.';

  @override
  String get termsLiabilityTitle => '3. تحديد المسؤولية';

  @override
  String get termsLiabilityBody =>
      'لا نتحمل المسؤولية عن أي أضرار مباشرة أو غير مباشرة تنشأ عن استخدامك للمنصة أو عدم قدرتك على استخدامها.';

  @override
  String get privacyIntro =>
      'نحن نقدر خصوصيتك ونلتزم بحماية بياناتك الشخصية. توضح هذه السياسة كيفية جمع معلوماتك واستخدامها ومشاركتها.';

  @override
  String get privacyCollectionTitle => '1. جمع المعلومات';

  @override
  String get privacyCollectionBody =>
      'نقوم بجمع المعلومات التي تقدمها لنا مباشرة عند إنشاء حساب، مثل الاسم وعنوان البريد الإلكتروني ورقم الهاتف.';

  @override
  String get privacyUsageTitle => '2. استخدام المعلومات';

  @override
  String get privacyUsageBody =>
      'نستخدم معلوماتك لتقديم خدماتنا وتحسينها، والتواصل معك بشأن تحديثات الحساب أو العروض الترويجية.';

  @override
  String get privacySharingTitle => '3. مشاركة المعلومات';

  @override
  String get privacySharingBody =>
      'لا نقوم ببيع معلوماتك الشخصية لأطراف ثالثة. قد نشارك معلوماتك مع مزودي الخدمات الذين يساعدوننا في تشغيل المنصة، وذلك بموجب اتفاقيات سرية صارمة.';

  @override
  String get myProperties => 'عقاراتي';

  @override
  String get manageYourProperties => 'إدارة عقاراتك المضافة';

  @override
  String get addProperty => 'أضف عقار';

  @override
  String get addPropertyDetails => 'أضف تفاصيل عقارك بسهولة';

  @override
  String get basicInformation => 'معلومات أساسية';

  @override
  String get details => 'التفاصيل';

  @override
  String get priceAndContact => 'السعر والتواصل';

  @override
  String get photosAndMedia => 'الصور والوسائط';

  @override
  String get propertyOwner => 'مالك العقار';

  @override
  String memberSince(Object date) {
    return 'عضو منذ $date';
  }

  @override
  String get ownerName => 'أحمد محمد';

  @override
  String get rating => 'التقييم';

  @override
  String get viewPropertyDetails => 'تفاصيل العقار';

  @override
  String get developer => 'المطور العقاري';

  @override
  String get searchLocationHint => 'ابحث عن موقع أو حي أو مشروع أو رمز عقاري';

  @override
  String get chooseLanguage => 'اختيار اللغة';

  @override
  String get arabic => 'العربية';

  @override
  String get english => 'الإنجليزية';

  @override
  String get language => 'اللغة';

  @override
  String get cancel => 'إلغاء';

  @override
  String get confirm => 'تأكيد';

  @override
  String get done => 'تم';

  @override
  String get loading => 'جارٍ التحميل...';

  @override
  String get retry => 'إعادة المحاولة';

  @override
  String get noData => 'لا توجد بيانات';

  @override
  String get unknownError => 'حدث خطأ، يرجى المحاولة مرة أخرى';

  @override
  String get minutes => 'دقائق';

  @override
  String get hours => 'ساعات';

  @override
  String get days => 'أيام';

  @override
  String get january => 'يناير';

  @override
  String get august => 'أغسطس';

  @override
  String get saturday => 'السبت';

  @override
  String get sunday => 'الأحد';

  @override
  String get monday => 'الإثنين';

  @override
  String get tuesday => 'الثلاثاء';

  @override
  String get wednesday => 'الأربعاء';

  @override
  String get thursday => 'الخميس';

  @override
  String get friday => 'الجمعة';

  @override
  String get passwordResetSuccessMessage => 'تم استعادة كلمة المرور بنجاح';

  @override
  String get currentPassword => 'كلمة المرور الحالية';

  @override
  String get enterCurrentPassword => 'أدخل كلمة المرور الحالية';

  @override
  String get allPropertyTypes => 'كل أنواع العقارات';

  @override
  String get minimumPrice => 'الحد الأدنى';

  @override
  String get maximumPrice => 'الحد الأقصى';

  @override
  String get leaveBlankForAnyPrice => 'اترك الحقل فارغًا لاختيار أي سعر';

  @override
  String get invalidMinimumPrice => 'أدخل قيمة صحيحة للحد الأدنى للسعر';

  @override
  String get invalidMaximumPrice => 'أدخل قيمة صحيحة للحد الأقصى للسعر';

  @override
  String get minimumPriceExceedsMaximum =>
      'الحد الأدنى للسعر لا يمكن أن يكون أكبر من الحد الأقصى';

  @override
  String get propertyTypesLoadFailed => 'تعذر تحميل أنواع العقارات';

  @override
  String get cityArea => 'المدينة / المنطقة';

  @override
  String get administrativeCapital => 'العاصمة الإدارية';

  @override
  String get readyToMoveIn => 'جاهز للاستلام';

  @override
  String get underConstruction => 'تحت الإنشاء';

  @override
  String get noPermissionForAction => 'ليس لديك صلاحية لتنفيذ هذا الإجراء';

  @override
  String get appointmentNotFound => 'الموعد غير موجود';

  @override
  String get appointmentStateConflict =>
      'لا يمكن تنفيذ هذا الإجراء بسبب حالة الموعد أو توقيته الحالي';

  @override
  String get appointmentRescheduledMessage => 'تم تغيير موعد الحجز بنجاح';

  @override
  String get appointmentCancelledMessage => 'تم إلغاء الموعد';

  @override
  String get appointmentUpdatedMessage => 'تم تحديث حالة الموعد';

  @override
  String get cancelAppointment => 'إلغاء الموعد';

  @override
  String get cancelAppointmentQuestion => 'هل تريد إلغاء هذا الموعد؟';

  @override
  String get cancelAppointmentWarning => 'لا يمكن التراجع عن هذا الإجراء.';

  @override
  String get keepAppointment => 'الاحتفاظ بالموعد';

  @override
  String get rejectAppointment => 'رفض الموعد';

  @override
  String get rejectAppointmentQuestion => 'هل تريد رفض هذا الموعد؟';

  @override
  String get markAppointmentCompleted => 'تحديد الموعد كمكتمل';

  @override
  String get markAppointmentNoShow => 'تسجيل عدم حضور الزائر';

  @override
  String get markNoShowQuestion => 'هل تريد تسجيل عدم حضور الزائر؟';

  @override
  String get actionFailed => 'تعذر إتمام الإجراء';

  @override
  String get rescheduleAppointment => 'إعادة جدولة الموعد';

  @override
  String get chooseNewAppointmentTime => 'اختر التاريخ والوقت الجديدين';

  @override
  String get confirmNewTime => 'تأكيد الموعد الجديد';

  @override
  String get associatedEstate => 'العقار المرتبط';

  @override
  String get statusCancelled => 'ملغي';

  @override
  String get statusRejected => 'مرفوض';

  @override
  String get statusNoShow => 'لم يحضر';

  @override
  String get methodInPerson => 'مقابلة شخصية';

  @override
  String get methodVideoCall => 'مكالمة فيديو';

  @override
  String get appointmentDateLabel => 'التاريخ';

  @override
  String get appointmentTimeLabel => 'الوقت';

  @override
  String get appointmentMethodLabel => 'طريقة الاجتماع';

  @override
  String get searchAndResults => 'البحث والنتائج';

  @override
  String get filtersTitle => 'الفلاتر';

  @override
  String get reset => 'إعادة ضبط';

  @override
  String get country => 'الدولة';

  @override
  String get allCountries => 'كل الدول';

  @override
  String get stateGovernorate => 'المحافظة / المنطقة';

  @override
  String get allStates => 'كل المحافظات';

  @override
  String get areaRangeSqm => 'نطاق المساحة (م²)';

  @override
  String get invalidMinimumArea => 'أدخل قيمة صحيحة للحد الأدنى للمساحة';

  @override
  String get invalidMaximumArea => 'أدخل قيمة صحيحة للحد الأقصى للمساحة';

  @override
  String get minimumAreaExceedsMaximum =>
      'الحد الأدنى للمساحة لا يمكن أن يكون أكبر من الحد الأقصى';

  @override
  String get propertyTypesSignInRequired => 'سجل الدخول للتصفية حسب نوع العقار';

  @override
  String get sortResultsBy => 'ترتيب النتائج حسب';

  @override
  String get sortNewest => 'الأحدث إضافة';

  @override
  String get sortOldest => 'الأقدم إضافة';

  @override
  String get sortPriceLowToHigh => 'السعر: من الأقل إلى الأعلى';

  @override
  String get sortPriceHighToLow => 'السعر: من الأعلى إلى الأقل';

  @override
  String get sortAreaSmallToLarge => 'المساحة: من الأصغر إلى الأكبر';

  @override
  String get sortAreaLargeToSmall => 'المساحة: من الأكبر إلى الأصغر';

  @override
  String availableResultsCount(Object count) {
    return 'النتائج المتاحة ($count)';
  }

  @override
  String get noMatchingProperties => 'لا يوجد عقارات مطابقة';

  @override
  String get tryAdjustingFilters => 'جرب تعديل الفلاتر أو كلمة البحث';

  @override
  String get searchErrorFallback => 'حدث خطأ أثناء البحث';

  @override
  String get cityCairo => 'القاهرة';

  @override
  String get cityZamalek => 'الزمالك';

  @override
  String get citySahel => 'الساحل';

  @override
  String get cityRiyadh => 'الرياض';

  @override
  String get stateGiza => 'الجيزة';

  @override
  String get countryEgypt => 'مصر';

  @override
  String get countrySaudiArabia => 'السعودية';
  String get february => 'فبراير';

  @override
  String get march => 'مارس';

  @override
  String get april => 'أبريل';

  @override
  String get may => 'مايو';

  @override
  String get june => 'يونيو';

  @override
  String get july => 'يوليو';

  @override
  String get september => 'سبتمبر';

  @override
  String get octoberMonth => 'أكتوبر';

  @override
  String get november => 'نوفمبر';

  @override
  String get december => 'ديسمبر';

  @override
  String get sundayShort => 'أحد';

  @override
  String get mondayShort => 'إثن';

  @override
  String get tuesdayShort => 'ثلاث';

  @override
  String get wednesdayShort => 'أرب';

  @override
  String get thursdayShort => 'خمس';

  @override
  String get fridayShort => 'جمع';

  @override
  String get saturdayShort => 'سبت';

  @override
  String get appointmentsCountLabel => 'مواعيد';

  @override
  String get confirmedCountLabel => 'مؤكدة';

  @override
  String get finishedCountLabel => 'منتهية';

  @override
  String get noAppointments => 'لا توجد مواعيد';

  @override
  String get noActiveAppointments => 'لا توجد مواعيد نشطة';

  @override
  String get showAll => 'عرض الكل';

  @override
  String get egyptianPound => 'ج.م';

  @override
  String get daily => 'يومياً';

  @override
  String get monthly => 'شهرياً';

  @override
  String get yearly => 'سنوياً';

  @override
  String get showOnMap => 'عرض على الخريطة';

  @override
  String get bookViewingAppointment => 'حجز موعد للمعاينة';

  @override
  String get loginToManageFavorites =>
      'من فضلك سجل الدخول لإدارة العقارات المفضلة';

  @override
  String get apartment => 'شقة';

  @override
  String get ownerPropertiesTitle => 'عقاراتي';

  @override
  String get deletePropertyTitle => 'حذف العقار';

  @override
  String get confirmDeleteProperty => 'هل أنت متأكد من حذف هذا العقار؟';

  @override
  String get deletePropertyAction => 'حذف';

  @override
  String get cancelAction => 'إلغاء';

  @override
  String get propertyDeletedSuccessfully => 'تم حذف العقار بنجاح';

  @override
  String get noPropertiesFound => 'لا توجد عقارات';

  @override
  String get forSharing => 'للمشاركة';

  @override
  String get editPropertyAction => 'تعديل';

  @override
  String get noNotifications => 'لا توجد إشعارات حالياً';

  @override
  String get noNotificationsDescription =>
      'سنقوم بإشعارك فور توفر تحديثات أو عقارات جديدة';

  @override
  String get older => 'الأقدم';

  @override
  String get noMessages => 'لا توجد رسائل';

  @override
  String get searchMessagesHint => 'ابحث داخل الرسائل...';

  @override
  String get allMessagesFilter => 'الكل';

  @override
  String get readMessagesFilter => 'المقروءة';

  @override
  String get unreadMessagesFilter => 'غير مقروءة';
}
