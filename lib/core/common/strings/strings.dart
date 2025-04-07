import 'package:beatask_flutter/core/common/constants/constans.dart';
import 'package:easy_localization/easy_localization.dart';

abstract class Strings {
  static const appName = Constants.appName;
  static const appNameAI = "${Constants.appName} AI";

  static const String cantBeEmpty = "can't be empty.";
  static const String fieldCantBeEmpty = 'Field $cantBeEmpty';
  static const String enterValid = 'Please enter a valid';
  static const otpValidation = 'Invalid OTP';

  static const String emailCantBeEmpty = 'Email $cantBeEmpty';
  static const String enterValidEmail = '$enterValid email';

  static const String password = 'password';
  static const String passwordCantBeEmpty = '$password $cantBeEmpty';
  static const String passwordValidation =
      '$password must be at least 8 characters long.';
  static const confirmPasswordValidation =
      '$password and Confirm password should be same.';

  static const mobileNumber = 'Mobile Number';
  static const String enterValidNumber = '$enterValid $mobileNumber.';

  static const checkboxValidation = 'Dummy Checkbox Validation Message';

//Feed Item
  static const feedTitle = "React Native Developer";
  static const feedSubTitle = "Jason Gillespe";
  static const feedDescription =
      "Proficient React developer with two years of hands-on experience in crafting dynamic web applications. Armed with an in-depth understanding of React.js and its ecosystem.";
  //theme
  static const light = "light";

  static final searchCandidate = "search_candidate".tr();

  //find talent
  static final findNewTalent = "find_new_talent".tr();
  static final searchEmployeeFor = '${"search_employee_for".tr()} $appName';
  static final suggestion = 'suggestion'.tr();
  static final suggestion1 = "suggestion_1".tr();
  static final suggestion2 = "suggestion_2".tr();
  static final suggestion3 = "suggestion_3".tr();
  static final suggestion4 = "suggestion_4".tr();
  static final suggestion5 = "suggestion_5".tr();
  static final whatWouldYouAIToDo = "what_would_you_ai_to_do".tr();

  static List<String> get chatFilters {
    return [
      'all'.tr(),
      'hired'.tr(),
      'rejected'.tr(),
      'scheduled'.tr(),
    ];
  }

  // register
  static final welcomeTo = "welcome_to".tr();
  static final aiBasedHiring = "ai_based_hiring".tr();
  static final enterName = "enter_name".tr();
  static final desigation = "designation".tr();
  static final companyName = "company_name".tr();
  static final username = "username".tr();
  static final industry = "industry".tr();
  static final companyType = "company_type".tr();
  static final companyWebsite = "company_website".tr();
  static final companyOfficialMail = "company_official_mail".tr();
  static final registerPassword = "password".tr();
  static final confirmedPassword = "confirm_password".tr();
  static final iAgreeWith = "i_agree_with".tr();
  static final termsConditions = "terms_conditions".tr();
  static final register = "register".tr();
  static final haveAnAccount = "have_an_account".tr();
  static final login = "Login".tr();
  static final or = "OR".tr();
  static final google = "google".tr();
  static final apple = "apple".tr();
  static final alreadyRegistered = "already_registered".tr();
  static final candidate = "candidate".tr();
  static final company = "company".tr();
  static final companyRegister = "company_register".tr();
  static final candidateRegister = "candidate_register".tr();
  static final country = "country".tr();
  static final male = "male".tr();
  static final female = "female".tr();
  static final userName = "username".tr();
  static final pocContact = "poc_contact".tr();
  static final recoverPassword = "recover_password".tr();
  static final recoverPasswordInstructions =
      "recover_password_instructions".tr();
  static final enterNewPassword = "enter_new_password".tr();

  //otp
  static final followInstructions = "follow_instructions".tr();
  static final verifyAccount = "verify_account".tr();
  static final weHaveSent = "we_have_sent".tr();
  static final anEmail = "an_email".tr();
  static final toActivate = "to_activate".tr();
  static final didNotReceiveOtp = "did_not_receive_otp".tr();
  static final sendOtp = "send_otp".tr();

  static final resendOtp = "resend_otp".tr();
  static final emailAddress = "email_address".tr();
  static final confirmOtp = "confirm_otp".tr();
  static final pleaseEnterName = "please_enter_your_valid_name".tr();
  static final pleaseEnterUsername = "please_enter_your_valid_name".tr();
  static final pleaseEnterValidPassword = "please_enter_a_valid_password".tr();
  static final passwordAndConfirmNotMatch =
      "password_and_confirm_doesnt_match".tr();
  static final acceptTermsConditions = "accept_terms_conditions".tr();
  static final pleaseEnterDesignation = "please_enter_designation".tr();
  static final pleaseEnterIndustry = "please_enter_industry".tr();
  static final pleaseEnterCompanyType = "please_enter_company_type".tr();
  static final pleaseEnterCompanyName = "please_enter_company_name".tr();
  static final pleaseEnterCompanyWebsite = "please_enter_company_website".tr();

  // company home
  static final dafiLabs = "dafi_labs".tr();
  static final welcomeBack = "welcome_ack".tr();
  static final shortList = "Shortlist".tr();
  static final jobs = "jobs".tr();

  // login
  static final companyLogin = "company_login".tr();
  static final candidateLogin = "candidate_login".tr();
  static final email = "email".tr();
  static final rememberMe = "remember_me".tr();
  static final forgotPassword = "forgot_password".tr();
  static final dontHaveAnAccount = "dont_have_an_account".tr();
  static final enterYourEmail = "enter_your_email".tr();
  static final enterYourPassword = "enter_your_password".tr();
  static final enterYourNewPassword = "enter_your_new_password".tr();
  static final passwordRecover = "password_recover".tr();

  // two_FA
  static final twoFA = "two_f_a".tr();
  static final pleaseEnterTwoFA = "please_enter_two_fa_otp".tr();

  // company's profile
  static final aboutUsSummary = "about_us_summary".tr();
  static final aboutUs = "about_us".tr();
  static final services = "services".tr();
  static final location = "location".tr();
  static final jobCompanyName = "job_company_name".tr();
  static final jobCompanyAddress = "job_company_address".tr();
  static final jobCompanyPhoneNumber = "job_company_phoneNumber".tr();
  static final jobCompanyDirection = "job_company_direction".tr();
  static final jobCompanyMailAddrss = "job_company_mail_address".tr();
  static final openJobPosition = "open_job_position".tr();
  static final reviews = "reviews".tr();
  static final cultureBenefits = "culture_benefits".tr();
  static final skills = "skills".tr();
  static final seeMoreJobs = "see_more_jobs".tr();
  static final seeMoreViews = "see_more_views".tr();

  // company's profile
  static final availableForHiring = "available_for_hiring".tr();
  static final experience = "experience".tr();
  static final reviewsNotAvilable = "reviews_not_available".tr();
  static final seeMoreExperiences = "see_more_experiences".tr();
  static final portfolio = "portfolio".tr();
  static final viewAll = "view_all".tr();
  static final otherExperiences = "other_experiences".tr();
  static final jobRadar = "job_radar".tr();
  static final addIntroVideo = "add_intro_video".tr();
  static final links = "links".tr();
  static final education = "education".tr();
  static final certifications = "certifications".tr();
  static final languages = "languages".tr();
  static final courseName = "course_name".tr();
  static final native = "native".tr();
  static final hiringNow = "hiring_now".tr();

  //company's settings
  static final companySettings = "settings".tr();
  static final personInfo = "person_info".tr();
  static final notification = "notification".tr();
  static final darkMode = "dark_mode".tr();
  static final rateApp = "rate_app".tr();
  static final shareApp = "share_app".tr();
  static final privacyPolicy = "privacy_policy".tr();
  static final cookiePolicy = "cookies_policy".tr();
  static final contact = "contact".tr();
  static final feedback = "feedback".tr();
  static final logout = "logout".tr();
  static final whatsApp = "whats_app".tr();
  static final faceBook = "face_book".tr();
  static final instaGram = "insta_gram".tr();
  static final profileSetting = "profile_setting".tr();
  static final passwordSecurity = "password_security".tr();
  static final deleteMyData = "delete_data".tr();
  static final twoStepAuth = "two_step_auth".tr();
  static final faceIdBiometric = "face_id".tr();
  static final updateEmail = "update_email".tr();
  static final updatePassword = "update_password".tr();
  static final updateUserName = "update_user_name".tr();
  static final changeEmail = "change_email".tr();
  static final currentEmail = "current_email".tr();
  static final newEmail = "new_email".tr();
  static final saveChanges = "save_changes".tr();
  static final changePassword = "change_password".tr();
  static final newPassword = "new_password".tr();
  static final repeatNewPassword = "repeat_new_password".tr();
  static final changeUserName = "change_user_name".tr();
  static final user = "user_name".tr();
  static final pocDesignation = "poc_designation".tr();
  static final tagline = "tag_line".tr();
  static final yearEstablished = "year_established".tr();
  static final newJobNotifications = "new_job_notification".tr();
  static final newJobEmailNotifications = "new_job_email_notification".tr();
  static final newsletterEmailNotification =
      "newsletter_email_notification".tr();
  static final newApplicantNotification = "new_applicant_notification".tr();
  static final firstName = "first_name".tr();
  static final lastName = "last_name".tr();
  static final jobIndustry = "job_industry".tr();

  //radar screen
  static final empRadar = "emp_radar".tr();
  static final swpieToSeeTheCandidates = "swipe_to_see_the_candidates".tr();
  static final empoweringCompanies = "empowering_companies".tr();
  static final findAJob = "find_a_job".tr();
  static final findEmployee = "find_employee".tr();
  static final iAmLookingForAJob = "i_am_looking_for_a_job".tr();
  static final weAreLookingForCandidate = "we_are_looking_for_candidate".tr();
  static final signIn = "sign_in".tr();
  static final skip = "skip".tr();
  static final nearbyCandidates = "nearby_candidates".tr();

  //pin && face auth
  static final pinsDontMatch = "pins_do_not_match".tr();
  static final useFaceIdTouchId = "use_face_id_touch_id".tr();
  static final authFailed = "authentication_failed".tr();
  static final enablePinFirst = "enable_pin_first".tr();
  static final enterPasscode = "enter_passcode".tr();
  static final pleaseEnterSixDigitsPin = "please_enter_6_digits_pin".tr();
  static final submit = "submit".tr();
  static final enterPasscodeAgain = "enter_passcode_again".tr();
  static final pleaseEnterSixDigitsPinAgain =
      "please_enter_6_digits_pin_again".tr();

  static final enablePin = "enable_pin".tr();

  // ai chat bot
  static final chat = "chat".tr();
  // compnay_home
  static final search = "search".tr();
  static final applicants = "applicants".tr();
  static final positions = "positions".tr();
  static final requiredSkills = "required_skills".tr();
  static final skillsMustBeVerified = "skills_must_be_verified".tr();
  static final filter = "filter".tr();
  static final sortBy = "sort_by".tr();
  static final locationPreferences = "location_preferences".tr();
  static final nearBy = "near_by".tr();
  static final remote = "remote".tr();
  static final availability = "availability".tr();
  static final freelanceContract = "freelance_contract".tr();
  static final fullTime = "full_time".tr();
  static final hybrid = "hybrid".tr();
  static final gender = "gender".tr();
  static final salary = "salary".tr();
  static final minPay = "min_pay".tr();
  static final maxPay = "max_pay".tr();
  static final distance = "distance".tr();
  static final minDistance = "min_distance".tr();
  static final maxDistance = "max_distance".tr();
  static final starRating = "star_rating".tr();
}
