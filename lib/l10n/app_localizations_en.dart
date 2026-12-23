// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Aqar Road';

  @override
  String get welcomeBack => 'Welcome back 👋';

  @override
  String get login => 'Log in';

  @override
  String get logout => 'Log out';

  @override
  String get createAccount => 'Create account';

  @override
  String get createYourAccount => 'Create your account';

  @override
  String get signUp => 'Sign up';

  @override
  String get signIn => 'Log in';

  @override
  String get userJourney => 'UserJourney';

  @override
  String get smartRealEstateSolutions => 'SmartRealEstateSolutions';

  @override
  String get guestBrowse => 'Continue as guest';

  @override
  String get forgotPassword => 'Forgot password?';

  @override
  String get resetPassword => 'Reset password';

  @override
  String get resetPasswordByPhone => 'Reset using phone number';

  @override
  String get resetPasswordByEmail => 'Reset using email';

  @override
  String get backToLogin => 'Back to login';

  @override
  String get alreadyHaveAccount => 'Already have an account?';

  @override
  String get dontHaveAccount => 'Don\'t have an account?';

  @override
  String get startYourRealEstateJourney => 'Start your real estate journey';

  @override
  String get loginIntro =>
      'Log in to access thousands of selected properties and projects, and easily track your requests and appointments.';

  @override
  String get username => 'Username';

  @override
  String get enterUsername => 'Enter your username';

  @override
  String get phoneNumber => 'Phone number';

  @override
  String get nationalId => 'National ID';

  @override
  String get asShownOnId => 'As shown on your ID';

  @override
  String get email => 'Email address';

  @override
  String get enterEmail => 'Enter your email address';

  @override
  String get password => 'Password';

  @override
  String get newPassword => 'New password';

  @override
  String get confirmPassword => 'Confirm password';

  @override
  String get confirmNewPassword => 'Confirm new password';

  @override
  String get enterPassword => 'Enter your password';

  @override
  String get passwordStrength => 'Password strength';

  @override
  String get changePassword => 'Change password';

  @override
  String get passwordChangedSuccessfully => 'Password changed successfully';

  @override
  String get passwordRequirements => 'Your password must contain:';

  @override
  String get passwordMinLength => 'At least 8 characters';

  @override
  String get passwordUpperLower => 'An uppercase and a lowercase letter';

  @override
  String get passwordOneNumber => 'At least one number';

  @override
  String get passwordSpecialCharacter => 'A special character, such as (*@\$&)';

  @override
  String get verify => 'Verify';

  @override
  String get verificationCode => 'Verification code';

  @override
  String get enterVerificationCode => 'Enter verification code';

  @override
  String get sendVerificationCode => 'Send verification code';

  @override
  String get resendCode => 'Resend code';

  @override
  String get resendLink => 'Resend link';

  @override
  String get changeEmail => 'Change email';

  @override
  String get checkYourEmail => 'Check your email';

  @override
  String get emailResetLinkSent =>
      'We have sent a password reset link to your email address.';

  @override
  String get emailVerificationSent =>
      'We have sent a verification code to your email address.';

  @override
  String get phoneVerificationSent =>
      'A verification code will be sent to your phone. Enter it to continue.';

  @override
  String get enterPhoneForReset =>
      'Enter your phone number and we will send you a verification code to reset your password.';

  @override
  String get enterEmailOrPhoneForReset =>
      'Enter your email address or phone number and we will send you a password reset link.';

  @override
  String get checkSpamFolder =>
      'Check your spam or promotions folder and make sure the email address you entered is correct.';

  @override
  String get checkLinkedEmail =>
      'Make sure you enter the email address linked to your Aqar Road account.';

  @override
  String get checkLinkedPhone =>
      'Make sure you enter the phone number linked to your Aqar Road account.';

  @override
  String get codeNotReceived => 'Didn\'t receive the code?';

  @override
  String resendAvailableIn(Object time) {
    return 'You can request a new code in $time.';
  }

  @override
  String resendLinkAvailableIn(Object time) {
    return 'You can request a new link in $time.';
  }

  @override
  String resendCodeIn(Object time) {
    return 'Resend code in $time';
  }

  @override
  String get agreeToInformation =>
      'I agree that the information above is correct';

  @override
  String get nationalIdHint => 'As shown on your ID card';

  @override
  String get requiredField => 'This field is required';

  @override
  String get invalidPhoneNumber => 'Please enter a valid phone number';

  @override
  String get invalidEmail => 'Please enter a valid email address';

  @override
  String get invalidNationalId => 'The national ID must be 14 digits';

  @override
  String get passwordRequirementsNotMet =>
      'The password does not meet the requirements';

  @override
  String get passwordsDoNotMatch => 'Passwords do not match';

  @override
  String get mustConfirmInformation =>
      'You must confirm the information to continue';

  @override
  String get accountCreatedSuccessfully =>
      'Your account has been created successfully';

  @override
  String get firstName => 'First name';

  @override
  String get enterFirstName => 'Enter your first name';

  @override
  String get lastName => 'Last name';

  @override
  String get enterLastName => 'Enter your last name';

  @override
  String get accountType => 'Account type';

  @override
  String get selectAccountType => 'Select account type';

  @override
  String get roleBuyer => 'Buyer';

  @override
  String get roleOwner => 'Property owner';

  @override
  String get invalidOrExpiredCode =>
      'The verification code is invalid or has expired';

  @override
  String get verificationCodeResent =>
      'A new verification code was sent to your email';

  @override
  String get registrationFailed => 'Couldn\'t create your account';

  @override
  String get noInternetConnection =>
      'No internet connection. Please check your connection and try again';

  @override
  String get tooManyRequests =>
      'Too many attempts. Please wait a moment and try again';

  @override
  String get roleNotAllowed =>
      'The selected account type is not available for registration';

  @override
  String get ok => 'OK';

  @override
  String get support => 'Support';

  @override
  String get or => 'OR';

  @override
  String get home => 'Home';

  @override
  String get favorites => 'Favorites';

  @override
  String get myAccount => 'My account';

  @override
  String get account => 'Account';

  @override
  String get profile => 'Profile';

  @override
  String get editPersonalInfo => 'Edit personal information';

  @override
  String get editData => 'Edit information';

  @override
  String get personalInformation => 'Personal information';

  @override
  String get changePhoto => 'Change photo';

  @override
  String get saveChanges => 'Save changes';

  @override
  String get notifications => 'Notifications';

  @override
  String get today => 'Today';

  @override
  String get yesterday => 'Yesterday';

  @override
  String get twoHoursAgo => '2 hours ago';

  @override
  String get fiveHoursAgo => '5 hours ago';

  @override
  String get newPropertyMatchesSearch => 'A new property matches your search';

  @override
  String get newPropertyNotification =>
      'A 3-bedroom apartment has been added in Marina at a price that suits you.';

  @override
  String get priceDrop => 'Price drop';

  @override
  String get priceDropNotification =>
      'The price of the villa you saved in Arabian Ranches has decreased by 5%.';

  @override
  String get newMessageFromAgent => 'New message from agent';

  @override
  String get messageFromAgent =>
      'Ahmed sent you a message about tomorrow\'s property viewing appointment.';

  @override
  String get appUpdate => 'App update';

  @override
  String get appUpdateDescription =>
      'The app has been updated with new features to make finding your property easier.';

  @override
  String get all => 'All';

  @override
  String get unread => 'Unread';

  @override
  String get read => 'Read';

  @override
  String get viewAll => 'View all';

  @override
  String get search => 'Search';

  @override
  String get searchFavorites => 'Search favorites...';

  @override
  String get searchMessages => 'Search messages...';

  @override
  String get searchPropertyHint =>
      'Search by location, district, project, or property code';

  @override
  String get discoverYourNextHome =>
      'Discover your next home in the heart of the country';

  @override
  String get integratedPropertySearch =>
      'Enjoy a complete real estate search experience to help you find the perfect place.';

  @override
  String get luxuryStartsHere => 'A luxurious lifestyle starts here';

  @override
  String get searchPropertyEasily => 'Find your property with ease';

  @override
  String get investWithConfidence => 'Invest with confidence with Aqar Road';

  @override
  String get selectedProperties =>
      'A curated collection of top properties in prime locations.';

  @override
  String get trustedOpportunities =>
      'Trusted real estate opportunities at your fingertips, wherever you are.';

  @override
  String get contactBestAgents => 'Contact the best agents with just one tap.';

  @override
  String get apartments => 'Apartments';

  @override
  String get villas => 'Villas';

  @override
  String get lands => 'Lands';

  @override
  String get allProperties => 'All properties';

  @override
  String get featuredProperties => 'Featured properties';

  @override
  String get featured => 'Featured';

  @override
  String get verified => 'Verified';

  @override
  String get propertyDetails => 'Property details';

  @override
  String get propertyDescription => 'Property description';

  @override
  String get propertyType => 'Property type';

  @override
  String get price => 'Price';

  @override
  String get totalPrice => 'Total price';

  @override
  String get area => 'Area';

  @override
  String get bedrooms => 'Bedrooms';

  @override
  String get bedroom => 'Bedroom';

  @override
  String get bathrooms => 'Bathrooms';

  @override
  String get bathroom => 'Bathroom';

  @override
  String get garage => 'Garage';

  @override
  String get floor => 'Floor';

  @override
  String get location => 'Location';

  @override
  String get city => 'City';

  @override
  String get areaDistrict => 'District / Area';

  @override
  String get newCairo => 'New Cairo';

  @override
  String get fifthSettlement => 'Fifth Settlement';

  @override
  String get sheikhZayed => 'Sheikh Zayed';

  @override
  String get nasrCity => 'Nasr City';

  @override
  String get maadi => 'Maadi';

  @override
  String get october => '6th of October';

  @override
  String get northExtensions => 'Northern Expansions';

  @override
  String get lotusCompound => 'Lotus Compound';

  @override
  String get badiaCompound => 'Badia Compound';

  @override
  String get chooseCity => 'Choose city';

  @override
  String get allCities => 'All cities';

  @override
  String get projectStatus => 'Project status';

  @override
  String get allDevelopers => 'All developers';

  @override
  String get realEstateDeveloper => 'Real estate developer';

  @override
  String get budget => 'Budget';

  @override
  String get priceRange => 'Price range';

  @override
  String get anyPrice => 'Any price';

  @override
  String get showResults => 'Show results';

  @override
  String get forSale => 'For sale';

  @override
  String get forRent => 'For rent';

  @override
  String get dailyRent => 'Daily rent';

  @override
  String get propertyPurpose => 'Purpose';

  @override
  String get propertyFeatures => 'Property features';

  @override
  String get negotiable => 'Slightly negotiable for serious buyers';

  @override
  String get propertyAddress => 'New Cairo - Fifth Settlement - Lotus District';

  @override
  String get propertyExampleDescription =>
      'A luxurious, fully finished apartment in a prime location in New Cairo. Located on the third floor, close to all services. In Lotus Compound with a private garage.';

  @override
  String get maintenanceAndGarageIncluded =>
      'Price includes the maintenance deposit and garage fees';

  @override
  String get viewOnMap => 'View on map';

  @override
  String get exploreMap => 'Explore map';

  @override
  String get chooseLocationOnMap => 'Choose your location on the map';

  @override
  String get findNearbyProperties => 'Find the best properties near you';

  @override
  String get browseProperties => 'Browse properties';

  @override
  String get savedProperties => 'Favorite properties';

  @override
  String get noSavedProperties => 'No saved properties';

  @override
  String get addFavoritesHint => 'Start adding properties to your favorites';

  @override
  String get findLaterHint => 'So you can easily find them later';

  @override
  String get savedSearches => 'Saved searches';

  @override
  String savedAgo(Object days) {
    return 'Saved $days days ago';
  }

  @override
  String get propertyCode => 'Property code';

  @override
  String get propertyTitle => 'Listing title';

  @override
  String get enterPropertyTitle =>
      'Example: Luxury 3-bedroom apartment in Nasr City';

  @override
  String get uploadPropertyPhotos => 'Add property photos';

  @override
  String get photosQualityHint =>
      'Add 5 to 20 high-quality photos. Good photos increase your chances of selling by 80%.';

  @override
  String get dragPhotosHere => 'Drag photos here or click to upload';

  @override
  String get chooseFromDevice => 'Choose from device';

  @override
  String uploadedPhotos(Object count, Object max) {
    return 'Uploaded photos ($count/$max)';
  }

  @override
  String get imageFormatsHint => 'PNG, JPG, or WEBP — maximum 10 MB per image';

  @override
  String get delete => 'Delete';

  @override
  String get edit => 'Edit';

  @override
  String get deleteSuccessfully => 'Deleted successfully';

  @override
  String get propertyReviewPending =>
      'We will review your property details and publish it soon.';

  @override
  String get propertyAddedSuccessfully => 'Property added successfully';

  @override
  String get backToDashboard => 'Back to dashboard';

  @override
  String get viewProperty => 'View property';

  @override
  String get millionEgpWords =>
      'Two million five hundred thousand Egyptian pounds only';

  @override
  String get installmentOptions => 'Payment options (optional)';

  @override
  String get cash => 'Cash';

  @override
  String get installment => 'Installments';

  @override
  String get bankFinance => 'Bank financing';

  @override
  String get finishing => 'Finishing';

  @override
  String get fullyFinished => 'Fully finished';

  @override
  String get unfinished => 'Unfinished';

  @override
  String get hotelFinishing => 'Hotel-style finishing';

  @override
  String get superLux => 'Super Lux';

  @override
  String get totalPriceEgp => 'Total price (EGP)';

  @override
  String get currencyEgp => 'Egyptian pounds';

  @override
  String get exampleNeighborhood => 'Example: Katameya';

  @override
  String get chooseDistrict => 'Choose district';

  @override
  String get propertyDescriptionHint =>
      'Write a detailed description to help buyers understand the property\'s features.';

  @override
  String get videoLinkOptional => 'Video link (optional)';

  @override
  String get additionalNotes => 'Additional notes';

  @override
  String get additionalNotesHint => 'Enter any special notes here...';

  @override
  String get previous => 'Previous';

  @override
  String get next => 'Next';

  @override
  String get publishListing => 'Publish listing';

  @override
  String get propertyAdded => 'Property added successfully';

  @override
  String get appointmentCalendar => 'Calendar';

  @override
  String get addNewAppointment => 'Add new appointment';

  @override
  String get newAppointment => 'New appointment';

  @override
  String get appointmentDetails => 'Appointment details';

  @override
  String get relatedProperty => 'Related property';

  @override
  String get chooseProperty => 'Choose a property...';

  @override
  String get appointmentType => 'Appointment type';

  @override
  String get inspection => 'Viewing';

  @override
  String get meeting => 'Meeting';

  @override
  String get handover => 'Handover';

  @override
  String get other => 'Other';

  @override
  String get appointmentConfirmed => 'Confirmed';

  @override
  String get pendingConfirmation => 'Awaiting confirmation';

  @override
  String get completed => 'Completed';

  @override
  String get expiredAppointments => 'Past appointments';

  @override
  String get confirmedAppointments => 'Confirmed appointments';

  @override
  String get thisMonth => 'This month';

  @override
  String get chooseDateToViewAppointments =>
      'Choose a date to view available appointments';

  @override
  String get selectDate => 'Select date';

  @override
  String get selectTime => 'Select time';

  @override
  String get appointmentTime => 'Viewing appointment';

  @override
  String get confirmAppointment => 'Confirm appointment';

  @override
  String get appointmentExample => 'Viewing: Nasr City apartment';

  @override
  String get agentMeeting => 'Meeting with a real estate agent';

  @override
  String get villaInspection => 'Viewing: Sheikh Zayed villa';

  @override
  String get maadiInspection => 'Viewing: Maadi apartment';

  @override
  String get appointmentTomorrow => 'Viewing appointment tomorrow at 10:00 AM';

  @override
  String get appointmentBookingTitle => 'Book a viewing appointment';

  @override
  String get scheduleInspection =>
      'Schedule an in-person property viewing and communicate directly with the owner to reach an agreement.';

  @override
  String get directCommunication => 'Viewing and direct communication';

  @override
  String get directCommunicationDescription =>
      'Book a viewing and contact the owner or broker directly to learn more.';

  @override
  String get legalReview => 'Document review and contract signing';

  @override
  String get legalReviewDescription =>
      'A thorough legal review of official documents to help ensure a safe purchase.';

  @override
  String get secureTransaction => 'Complete the deal safely';

  @override
  String get secureTransactionDescription =>
      'Review the documents and verify all details before purchasing or signing the contract.';

  @override
  String get chooseRightProperty => 'Choose the right property';

  @override
  String get chooseRightPropertyDescription =>
      'Browse and filter the best options to find a property that meets your needs.';

  @override
  String get contactUs => 'Contact us';

  @override
  String get whatsapp => 'WhatsApp';

  @override
  String get chat => 'Chat';

  @override
  String get call => 'Call';

  @override
  String get phoneCall => 'Phone call';

  @override
  String get helpAndSupport => 'Help and support';

  @override
  String get settingsAndHelp => 'Settings and help';

  @override
  String get termsAndConditions => 'Terms and conditions';

  @override
  String get privacyPolicy => 'Privacy policy';

  @override
  String get faq => 'Frequently asked questions';

  @override
  String get deleteAccount => 'Delete account';

  @override
  String get faqAddPropertyQuestion => 'How can I add a new property?';

  @override
  String get faqEditAccountQuestion => 'How can I edit my account information?';

  @override
  String get faqPublishFeesQuestion =>
      'What are the fees for publishing a property listing?';

  @override
  String get termsIntro =>
      'Welcome to our real estate platform. By using this app, you agree to comply with the following terms and conditions. Please read them carefully before using our services.';

  @override
  String get termsUseTitle => '1. Use of service';

  @override
  String get termsUseBody =>
      'You must be at least 18 years old to use this service. You are responsible for keeping your account information confidential.';

  @override
  String get termsContentTitle => '2. Content';

  @override
  String get termsContentBody =>
      'All information provided in property listings must be accurate and up to date. We reserve the right to remove any content that violates our policies.';

  @override
  String get termsLiabilityTitle => '3. Limitation of liability';

  @override
  String get termsLiabilityBody =>
      'We are not liable for any direct or indirect damages arising from your use of the platform or inability to use it.';

  @override
  String get privacyIntro =>
      'We value your privacy and are committed to protecting your personal data. This policy explains how we collect, use, and share your information.';

  @override
  String get privacyCollectionTitle => '1. Information collection';

  @override
  String get privacyCollectionBody =>
      'We collect information you provide directly when creating an account, such as your name, email address, and phone number.';

  @override
  String get privacyUsageTitle => '2. Use of information';

  @override
  String get privacyUsageBody =>
      'We use your information to provide and improve our services and to contact you about account updates or promotional offers.';

  @override
  String get privacySharingTitle => '3. Sharing information';

  @override
  String get privacySharingBody =>
      'We do not sell your personal information to third parties. We may share it with service providers who help operate the platform, under strict confidentiality agreements.';

  @override
  String get myProperties => 'My properties';

  @override
  String get manageYourProperties => 'Manage your listed properties';

  @override
  String get addProperty => 'Add property';

  @override
  String get addPropertyDetails => 'Add your property details easily';

  @override
  String get basicInformation => 'Basic information';

  @override
  String get details => 'Details';

  @override
  String get priceAndContact => 'Price and contact';

  @override
  String get photosAndMedia => 'Photos and media';

  @override
  String get propertyOwner => 'Property owner';

  @override
  String memberSince(Object date) {
    return 'Member since $date';
  }

  @override
  String get ownerName => 'Ahmed Mohamed';

  @override
  String get rating => 'Rating';

  @override
  String get viewPropertyDetails => 'Property details';

  @override
  String get developer => 'Developer';

  @override
  String get searchLocationHint =>
      'Search by location, district, project, or property code';

  @override
  String get chooseLanguage => 'Choose language';

  @override
  String get arabic => 'Arabic';

  @override
  String get english => 'English';

  @override
  String get language => 'Language';

  @override
  String get cancel => 'Cancel';

  @override
  String get confirm => 'Confirm';

  @override
  String get done => 'Done';

  @override
  String get loading => 'Loading...';

  @override
  String get retry => 'Try again';

  @override
  String get noData => 'No data available';

  @override
  String get unknownError => 'Something went wrong. Please try again.';

  @override
  String get minutes => 'Minutes';

  @override
  String get hours => 'Hours';

  @override
  String get days => 'Days';

  @override
  String get january => 'January';

  @override
  String get august => 'August';

  @override
  String get saturday => 'Saturday';

  @override
  String get sunday => 'Sunday';

  @override
  String get monday => 'Monday';

  @override
  String get tuesday => 'Tuesday';

  @override
  String get wednesday => 'Wednesday';

  @override
  String get thursday => 'Thursday';

  @override
  String get friday => 'Friday';

  @override
  String get passwordResetSuccessMessage =>
      'Your password has been reset successfully.';

  @override
  String get currentPassword => 'Current password';

  @override
  String get enterCurrentPassword => 'Enter your current password';

  @override
  String get allPropertyTypes => 'All property types';

  @override
  String get minimumPrice => 'Minimum';

  @override
  String get maximumPrice => 'Maximum';

  @override
  String get leaveBlankForAnyPrice => 'Leave blank for any price';

  @override
  String get invalidMinimumPrice => 'Enter a valid minimum price';

  @override
  String get invalidMaximumPrice => 'Enter a valid maximum price';

  @override
  String get minimumPriceExceedsMaximum =>
      'Minimum price cannot exceed maximum';

  @override
  String get propertyTypesLoadFailed => 'Unable to load property types';

  @override
  String get cityArea => 'City / Area';

  @override
  String get administrativeCapital => 'New Administrative Capital';

  @override
  String get readyToMoveIn => 'Ready to move in';

  @override
  String get underConstruction => 'Under construction';

  @override
  String get noPermissionForAction => 'You don\'t have permission to do this';

  @override
  String get appointmentNotFound => 'Appointment not found';

  @override
  String get appointmentStateConflict =>
      'This action isn\'t possible for the appointment\'s current time or status';

  @override
  String get appointmentRescheduledMessage => 'Appointment rescheduled';

  @override
  String get appointmentCancelledMessage => 'Appointment cancelled';

  @override
  String get appointmentUpdatedMessage => 'Appointment status updated';

  @override
  String get cancelAppointment => 'Cancel appointment';

  @override
  String get cancelAppointmentQuestion => 'Cancel this appointment?';

  @override
  String get cancelAppointmentWarning => 'This action cannot be undone.';

  @override
  String get keepAppointment => 'Keep appointment';

  @override
  String get rejectAppointment => 'Reject appointment';

  @override
  String get rejectAppointmentQuestion => 'Reject this appointment?';

  @override
  String get markAppointmentCompleted => 'Mark as completed';

  @override
  String get markAppointmentNoShow => 'Mark as no-show';

  @override
  String get markNoShowQuestion => 'Mark the visitor as a no-show?';

  @override
  String get actionFailed => 'Couldn\'t complete the action';

  @override
  String get rescheduleAppointment => 'Reschedule appointment';

  @override
  String get chooseNewAppointmentTime => 'Choose the new date and time';

  @override
  String get confirmNewTime => 'Confirm new time';

  @override
  String get associatedEstate => 'Associated Estate';

  @override
  String get statusCancelled => 'Cancelled';

  @override
  String get statusRejected => 'Rejected';

  @override
  String get statusNoShow => 'No-show';

  @override
  String get methodInPerson => 'In person';

  @override
  String get methodVideoCall => 'Video call';

  @override
  String get appointmentDateLabel => 'Date';

  @override
  String get appointmentTimeLabel => 'Time';

  @override
  String get appointmentMethodLabel => 'Meeting method';

  @override
  String get searchAndResults => 'Search & results';

  @override
  String get filtersTitle => 'Filters';

  @override
  String get reset => 'Reset';

  @override
  String get country => 'Country';

  @override
  String get allCountries => 'All countries';

  @override
  String get stateGovernorate => 'State / Governorate';

  @override
  String get allStates => 'All states';

  @override
  String get areaRangeSqm => 'Area range (m²)';

  @override
  String get invalidMinimumArea => 'Enter a valid minimum area';

  @override
  String get invalidMaximumArea => 'Enter a valid maximum area';

  @override
  String get minimumAreaExceedsMaximum => 'Minimum area cannot exceed maximum';

  @override
  String get propertyTypesSignInRequired =>
      'Sign in to filter by property type';

  @override
  String get sortResultsBy => 'Sort results by';

  @override
  String get sortNewest => 'Newest first';

  @override
  String get sortOldest => 'Oldest first';

  @override
  String get sortPriceLowToHigh => 'Price: low to high';

  @override
  String get sortPriceHighToLow => 'Price: high to low';

  @override
  String get sortAreaSmallToLarge => 'Area: small to large';

  @override
  String get sortAreaLargeToSmall => 'Area: large to small';

  @override
  String availableResultsCount(Object count) {
    return 'Available results ($count)';
  }

  @override
  String get noMatchingProperties => 'No matching properties';

  @override
  String get tryAdjustingFilters => 'Try adjusting the filters or search query';

  @override
  String get searchErrorFallback => 'An error occurred while searching';

  @override
  String get cityCairo => 'Cairo';

  @override
  String get cityZamalek => 'Zamalek';

  @override
  String get citySahel => 'Sahel';

  @override
  String get cityRiyadh => 'Riyadh';

  @override
  String get stateGiza => 'Giza';

  @override
  String get countryEgypt => 'Egypt';

  @override
  String get countrySaudiArabia => 'Saudi Arabia';
  String get february => 'February';

  @override
  String get march => 'March';

  @override
  String get april => 'April';

  @override
  String get may => 'May';

  @override
  String get june => 'June';

  @override
  String get july => 'July';

  @override
  String get september => 'September';

  @override
  String get octoberMonth => 'October';

  @override
  String get november => 'November';

  @override
  String get december => 'December';

  @override
  String get sundayShort => 'Sun';

  @override
  String get mondayShort => 'Mon';

  @override
  String get tuesdayShort => 'Tue';

  @override
  String get wednesdayShort => 'Wed';

  @override
  String get thursdayShort => 'Thu';

  @override
  String get fridayShort => 'Fri';

  @override
  String get saturdayShort => 'Sat';

  @override
  String get appointmentsCountLabel => 'Appointments';

  @override
  String get confirmedCountLabel => 'Confirmed';

  @override
  String get finishedCountLabel => 'Completed';

  @override
  String get noAppointments => 'No appointments';

  @override
  String get noActiveAppointments => 'No active appointments';

  @override
  String get showAll => 'Show All';

  @override
  String get egyptianPound => 'EGP';

  @override
  String get daily => 'Daily';

  @override
  String get monthly => 'Monthly';

  @override
  String get yearly => 'Yearly';

  @override
  String get showOnMap => 'Show on Map';

  @override
  String get bookViewingAppointment => 'Book a Viewing';

  @override
  String get loginToManageFavorites => 'Please login to manage your favorites';

  @override
  String get apartment => 'Apartment';

  @override
  String get ownerPropertiesTitle => 'My Properties';

  @override
  String get deletePropertyTitle => 'Delete Property';

  @override
  String get confirmDeleteProperty =>
      'Are you sure you want to delete this property?';

  @override
  String get deletePropertyAction => 'Delete';

  @override
  String get cancelAction => 'Cancel';

  @override
  String get propertyDeletedSuccessfully => 'Property deleted successfully';

  @override
  String get noPropertiesFound => 'No properties found';

  @override
  String get forSharing => 'For Sharing';

  @override
  String get editPropertyAction => 'Edit';

  @override
  String get noNotifications => 'No Notifications Yet';

  @override
  String get noNotificationsDescription =>
      'We will notify you when there are new updates or properties';

  @override
  String get older => 'Older';

  @override
  String get noMessages => 'No Messages';

  @override
  String get searchMessagesHint => 'Search messages...';

  @override
  String get allMessagesFilter => 'All';

  @override
  String get readMessagesFilter => 'Read';

  @override
  String get unreadMessagesFilter => 'Unread';
}
