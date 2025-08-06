// lib/app_localizations.dart
import 'package:flutter/material.dart';

class AppLocalizations {
  AppLocalizations(this.locale);

  final Locale locale;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const Map<String, Map<String, String>> _localizedValues = {
    'en': {
      'appTitle': 'MovieApp',
      'loginTitle': 'Login',
      'registerTitle': 'Register',
      'loginButton': 'Login',
      'registerButton': 'Register',
      'usernameHint': 'Enter your username',
      'passwordHint': 'Enter your password',
      'confirmPasswordHint': 'Re-enter your password',
      'noAccount': "Don't have an account? Register here.",
      'haveAccount': 'Already have an account? Log in here.',
      'categoriesTitle': 'Categories',
      'favoritesTitle': 'My Favourite Movies',
      'noFavouritesYet': 'No favourite movies yet. Add some movies from the list!',
      'moviesCategory': 'Movies',
      'technologyCategory': 'Technology',
      'foodCategory': 'Food',
      'liveCategory': 'Live',
      'loading': 'Loading...',
      'home': 'Home',
      'profile': 'Profile',
      'invalid_login_credentials': 'Invalid username or password.',
      'registration_successful': 'Registration successful! Please log in.',
      'registration_failed': 'Registration failed. Username might already exist.',
      'usernameRequired': 'Please enter a username.',
      'passwordRequired': 'Please enter a password.',
      'passwordTooShort': 'Password must be at least 6 characters.',
      'passwordsDoNotMatch': 'Passwords do not match.',
      'noLaptopsFound': 'No laptops found matching your criteria.',
      'searchLaptopsHint': 'Search laptops...',
      'priceLabel': 'Price:',
      'hideDetails': 'Hide Details',
      'moreInformation': 'More Information',
      'filterByTitle': 'Filter by Type',
      'filterChipAll': 'All',
      'applyFilters': 'Apply Filters',
      'gamingType': 'Gaming',
      'workType': 'Work',
      'ultrabookType': 'Ultrabook',
      'hiUser': 'Hi,',
      'guest': 'Guest',
      'editProfile': 'Edit Profile',
      'changePassword': 'Change Password',
      'logout': 'Logout',
      'confirmLogoutTitle': 'Confirm Logout',
      'confirmLogoutContent': 'Are you sure you want to log out?',
      'yesButton': 'Yes',
      'noButton': 'No',
      'editProfileSnackbar': 'Edit Profile button pressed! (No functionality yet)',
      'changePasswordSnackbar': 'Change Password button pressed! (No functionality yet)',

      'moviesTitle': 'Movies',
      'noMoviesFound': 'No movies found.',
      'liveChannelsTitle': 'Live Channels',
      'noLiveChannelsAvailable': 'No live channels available at the moment.',
      // NEW: Key for a generic error message
      'errorLoadingData': 'Error loading data: {error}',
      'loginToFavourite': 'Please log in to add/remove favourites.',
      'addedToFavourites': '{title} added to favourites!',
      'removedFromFavourites': '{title} removed from favourites!',
      'errorDetailsMessage': 'Error: {error}',
      'noTrailerAvailable': 'No Trailer Available',
      'genresTitle': 'Genres',
      'overviewTitle': 'Overview',
      'starringTitle': 'Starring',
      'noMovieData': 'No movie data',
      'runtimeInMinutes': '{minutes} min',
      // NEW: Key for empty food videos message
      'noFoodVideosAvailable': 'No food videos available at the moment.',
    },
    'ar': {
      'appTitle': 'تطبيق الأفلام',
      'loginTitle': 'تسجيل الدخول',
      'registerTitle': 'تسجيل',
      'loginButton': 'تسجيل الدخول',
      'registerButton': 'تسجيل',
      'usernameHint': 'أدخل اسم المستخدم الخاص بك',
      'passwordHint': 'أدخل كلمة المرور الخاصة بك',
      'confirmPasswordHint': 'أعد إدخال كلمة المرور',
      'noAccount': 'ليس لديك حساب؟ سجل هنا.',
      'haveAccount': 'لديك حساب بالفعل؟ قم بتسجيل الدخول هنا.',
      'categoriesTitle': 'الفئات',
      'favoritesTitle': 'أفلامي المفضلة',
      'noFavouritesYet': 'لا توجد أفلام مفضلة بعد. أضف بعض الأفلام من القائمة!',
      'moviesCategory': 'أفلام',
      'technologyCategory': 'تكنولوجيا',
      'foodCategory': 'طعام',
      'liveCategory': 'مباشر',
      'loading': 'جار التحميل...',
      'home': 'الصفحة الرئيسية',
      'profile': 'الملف الشخصي',
      'invalid_login_credentials': 'اسم المستخدم أو كلمة المرور غير صالحة.',
      'registration_successful': 'تم التسجيل بنجاح! يرجى تسجيل الدخول.',
      'registration_failed': 'فشل التسجيل. قد يكون اسم المستخدم موجوداً بالفعل.',
      'usernameRequired': 'الرجاء إدخال اسم مستخدم.',
      'passwordRequired': 'الرجاء إدخال كلمة مرور.',
      'passwordTooShort': 'يجب أن تتكون كلمة المرور من 6 أحرف على الأقل.',
      'passwordsDoNotMatch': 'كلمتا المرور غير متطابقتين.',
      'noLaptopsFound': 'لم يتم العثور على أجهزة كمبيوتر محمولة تطابق معاييرك.',
      'searchLaptopsHint': 'البحث عن أجهزة كمبيوتر محمولة...',
      'priceLabel': 'السعر:',
      'hideDetails': 'إخفاء التفاصيل',
      'moreInformation': 'مزيد من المعلومات',
      'filterByTitle': 'التصفية حسب النوع',
      'filterChipAll': 'الكل',
      'applyFilters': 'تطبيق الفلاتر',
      'gamingType': 'ألعاب',
      'workType': 'عمل',
      'ultrabookType': 'الترا بوك',
      'hiUser': 'مرحبا،',
      'guest': 'ضيف',
      'editProfile': 'تعديل الملف الشخصي',
      'changePassword': 'تغيير كلمة المرور',
      'logout': 'تسجيل الخروج',
      'confirmLogoutTitle': 'تأكيد تسجيل الخروج',
      'confirmLogoutContent': 'هل أنت متأكد أنك تريد تسجيل الخروج؟',
      'yesButton': 'نعم',
      'noButton': 'لا',
      'editProfileSnackbar': 'تم الضغط على زر تعديل الملف الشخصي! (لا توجد وظيفة بعد)',
      'changePasswordSnackbar': 'تم الضغط على زر تغيير كلمة المرور! (لا توجد وظيفة بعد)',

      'moviesTitle': 'أفلام',
      'noMoviesFound': 'لم يتم العثور على أفلام.',
      'liveChannelsTitle': 'قنوات مباشرة',
      'noLiveChannelsAvailable': 'لا توجد قنوات مباشرة متاحة حاليًا.',
      // NEW: Key for a generic error message
      'errorLoadingData': 'خطأ في تحميل البيانات: {error}',
      'loginToFavourite': 'الرجاء تسجيل الدخول لإضافة/إزالة المفضلة.',
      'addedToFavourites': '{title} تمت إضافته إلى المفضلة!',
      'removedFromFavourites': '{title} تمت إزالته من المفضلة!',
      'errorDetailsMessage': 'خطأ: {error}',
      'noTrailerAvailable': 'لا يوجد مقطع دعائي متاح',
      'genresTitle': 'الأنواع',
      'overviewTitle': 'نظرة عامة',
      'starringTitle': 'بطولة',
      'noMovieData': 'لا توجد بيانات فيلم',
      'runtimeInMinutes': '{minutes} دقيقة',
      // NEW: Key for empty food videos message
      'noFoodVideosAvailable': 'لا توجد فيديوهات طعام متاحة حاليًا.',
    },
    'fr': {
      'appTitle': 'Application de films',
      'loginTitle': 'Connexion',
      'registerTitle': 'S\'inscrire',
      'loginButton': 'Connexion',
      'registerButton': 'S\'inscrire',
      'usernameHint': 'Entrez votre nom d\'utilisateur',
      'passwordHint': 'Entrez votre mot de passe',
      'confirmPasswordHint': 'Ré-entrez votre mot de passe',
      'noAccount': 'Vous n\'avez pas de compte ? Inscrivez-vous ici.',
      'haveAccount': 'Vous avez déjà un compte ? Connectez-vous ici.',
      'categoriesTitle': 'Catégories',
      'favoritesTitle': 'Mes films préférés',
      'noFavouritesYet': 'Aucun film préféré pour le moment. Ajoutez des films depuis la liste !',
      'moviesCategory': 'Films',
      'technologyCategory': 'Technologie',
      'foodCategory': 'Nourriture',
      'liveCategory': 'En direct',
      'loading': 'Chargement...',
      'home': 'Accueil',
      'profile': 'Profil',
      'invalid_login_credentials': 'Nom d\'utilisateur ou mot de passe invalide.',
      'registration_successful': 'Inscription réussie ! Veuillez vous connecter.',
      'registration_failed': 'Échec de l\'inscription. Le nom d\'utilisateur pourrait déjà exister.',
      'usernameRequired': 'Veuillez entrer un nom d\'utilisateur.',
      'passwordRequired': 'Veuillez entrer un mot de passe.',
      'passwordTooShort': 'Le mot de passe doit contenir au moins 6 caractères.',
      'passwordsDoNotMatch': 'Les mots de passe ne correspondent pas.',
      'noLaptopsFound': 'Aucun ordinateur portable ne correspond à vos critères.',
      'searchLaptopsHint': 'Rechercher des ordinateurs portables...',
      'priceLabel': 'Prix :',
      'hideDetails': 'Masquer les détails',
      'moreInformation': 'Plus d\'informations',
      'filterByTitle': 'Filtrer par type',
      'filterChipAll': 'Tous',
      'applyFilters': 'Appliquer les filtres',
      'gamingType': 'Gaming',
      'workType': 'Travail',
      'ultrabookType': 'Ultrabook',
      'hiUser': 'Bonjour,',
      'guest': 'Invité',
      'editProfile': 'Modifier le profil',
      'changePassword': 'Changer le mot de passe',
      'logout': 'Déconnexion',
      'confirmLogoutTitle': 'Confirmer la déconnexion',
      'confirmLogoutContent': 'Êtes-vous sûr de vouloir vous déconnecter ?',
      'yesButton': 'Oui',
      'noButton': 'Non',
      'editProfileSnackbar': 'Bouton Modifier le profil pressé ! (Pas encore de fonctionnalité)',
      'changePasswordSnackbar': 'Bouton Changer le mot de passe pressé ! (Pas encore de fonctionnalité)',

      'moviesTitle': 'Films',
      'noMoviesFound': 'Aucun film trouvé.',
      'liveChannelsTitle': 'Chaînes en direct',
      'noLiveChannelsAvailable': 'Aucune chaîne en direct disponible pour le moment.',
      // NEW: Key for a generic error message
      'errorLoadingData': 'Erreur de chargement des données : {error}',
      'loginToFavourite': 'Veuillez vous connecter pour ajouter/retirer des favoris.',
      'addedToFavourites': '{title} ajouté aux favoris !',
      'removedFromFavourites': '{title} retiré des favoris !',
      'errorDetailsMessage': 'Erreur : {error}',
      'noTrailerAvailable': 'Aucune bande-annonce disponible',
      'genresTitle': 'Genres',
      'overviewTitle': 'Aperçu',
      'starringTitle': 'Avec',
      'noMovieData': 'Aucune donnée de film',
      'runtimeInMinutes': '{minutes} min',
      // NEW: Key for empty food videos message
      'noFoodVideosAvailable': 'Aucune vidéo de cuisine disponible pour le moment.',
    },
  };

  String? get appTitle => _localizedValues[locale.languageCode]?['appTitle'];
  String? get loginTitle => _localizedValues[locale.languageCode]?['loginTitle'];
  String? get registerTitle => _localizedValues[locale.languageCode]?['registerTitle'];
  String? get loginButton => _localizedValues[locale.languageCode]?['loginButton'];
  String? get registerButton => _localizedValues[locale.languageCode]?['registerButton'];
  String? get usernameHint => _localizedValues[locale.languageCode]?['usernameHint'];
  String? get passwordHint => _localizedValues[locale.languageCode]?['passwordHint'];
  String? get confirmPasswordHint => _localizedValues[locale.languageCode]?['confirmPasswordHint'];
  String? get noAccount => _localizedValues[locale.languageCode]?['noAccount'];
  String? get haveAccount => _localizedValues[locale.languageCode]?['haveAccount'];
  String? get categoriesTitle => _localizedValues[locale.languageCode]?['categoriesTitle'];
  String? get favoritesTitle => _localizedValues[locale.languageCode]?['favoritesTitle'];
  String? get noFavouritesYet => _localizedValues[locale.languageCode]?['noFavouritesYet'];
  String? get moviesCategory => _localizedValues[locale.languageCode]?['moviesCategory'];
  String? get technologyCategory => _localizedValues[locale.languageCode]?['technologyCategory'];
  String? get foodCategory => _localizedValues[locale.languageCode]?['foodCategory'];
  String? get liveCategory => _localizedValues[locale.languageCode]?['liveCategory'];
  String? get loading => _localizedValues[locale.languageCode]?['loading'];
  String? get home => _localizedValues[locale.languageCode]?['home'];
  String? get profile => _localizedValues[locale.languageCode]?['profile'];
  String? get invalid_login_credentials => _localizedValues[locale.languageCode]?['invalid_login_credentials'];
  String? get registration_successful => _localizedValues[locale.languageCode]?['registration_successful'];
  String? get registration_failed => _localizedValues[locale.languageCode]?['registration_failed'];
  String? get usernameRequired => _localizedValues[locale.languageCode]?['usernameRequired'];
  String? get passwordRequired => _localizedValues[locale.languageCode]?['passwordRequired'];
  String? get passwordTooShort => _localizedValues[locale.languageCode]?['passwordTooShort'];
  String? get passwordsDoNotMatch => _localizedValues[locale.languageCode]?['passwordsDoNotMatch'];
  String? get noLaptopsFound => _localizedValues[locale.languageCode]?['noLaptopsFound'];
  String? get searchLaptopsHint => _localizedValues[locale.languageCode]?['searchLaptopsHint'];
  String? get priceLabel => _localizedValues[locale.languageCode]?['priceLabel'];
  String? get hideDetails => _localizedValues[locale.languageCode]?['hideDetails'];
  String? get moreInformation => _localizedValues[locale.languageCode]?['moreInformation'];
  String? get filterByTitle => _localizedValues[locale.languageCode]?['filterByTitle'];
  String? get filterChipAll => _localizedValues[locale.languageCode]?['filterChipAll'];
  String? get applyFilters => _localizedValues[locale.languageCode]?['applyFilters'];
  String? get gamingType => _localizedValues[locale.languageCode]?['gamingType'];
  String? get workType => _localizedValues[locale.languageCode]?['workType'];
  String? get ultrabookType => _localizedValues[locale.languageCode]?['ultrabookType'];
  String? get hiUser => _localizedValues[locale.languageCode]?['hiUser'];
  String? get guest => _localizedValues[locale.languageCode]?['guest'];
  String? get editProfile => _localizedValues[locale.languageCode]?['editProfile'];
  String? get changePassword => _localizedValues[locale.languageCode]?['changePassword'];
  String? get logout => _localizedValues[locale.languageCode]?['logout'];
  String? get confirmLogoutTitle => _localizedValues[locale.languageCode]?['confirmLogoutTitle'];
  String? get confirmLogoutContent => _localizedValues[locale.languageCode]?['confirmLogoutContent'];
  String? get yesButton => _localizedValues[locale.languageCode]?['yesButton'];
  String? get noButton => _localizedValues[locale.languageCode]?['noButton'];
  String? get editProfileSnackbar => _localizedValues[locale.languageCode]?['editProfileSnackbar'];
  String? get changePasswordSnackbar => _localizedValues[locale.languageCode]?['changePasswordSnackbar'];

  String? get moviesTitle => _localizedValues[locale.languageCode]?['moviesTitle'];
  String? get noMoviesFound => _localizedValues[locale.languageCode]?['noMoviesFound'];
  String? get liveChannelsTitle => _localizedValues[locale.languageCode]?['liveChannelsTitle'];
  String? get noLiveChannelsAvailable => _localizedValues[locale.languageCode]?['noLiveChannelsAvailable'];
  String? get loginToFavourite => _localizedValues[locale.languageCode]?['loginToFavourite'];
  String? get noTrailerAvailable => _localizedValues[locale.languageCode]?['noTrailerAvailable'];
  String? get genresTitle => _localizedValues[locale.languageCode]?['genresTitle'];
  String? get overviewTitle => _localizedValues[locale.languageCode]?['overviewTitle'];
  String? get starringTitle => _localizedValues[locale.languageCode]?['starringTitle'];
  String? get noMovieData => _localizedValues[locale.languageCode]?['noMovieData'];

  // NEW: Getter for the new key
  String? get noFoodVideosAvailable => _localizedValues[locale.languageCode]?['noFoodVideosAvailable'];

  String errorLoadingData(String error) {
    return _localizedValues[locale.languageCode]?['errorLoadingData']?.replaceFirst('{error}', error) ?? 'Error loading data: $error';
  }

  // Refactored to use the new generic error method
  String errorLoadingMovies(String error) {
    return errorLoadingData(error);
  }

  // Refactored to use the new generic error method
  String errorLoadingLiveChannels(String error) {
    return errorLoadingData(error);
  }
  
  String addedToFavourites(String title) {
    return _localizedValues[locale.languageCode]?['addedToFavourites']?.replaceFirst('{title}', title) ?? '$title added to favourites!';
  }
  
  String removedFromFavourites(String title) {
    return _localizedValues[locale.languageCode]?['removedFromFavourites']?.replaceFirst('{title}', title) ?? '$title removed from favourites!';
  }
  
  String errorDetailsMessage(String error) {
    return _localizedValues[locale.languageCode]?['errorDetailsMessage']?.replaceFirst('{error}', error) ?? 'Error: $error';
  }
  
  String runtimeInMinutes(int minutes) {
    return _localizedValues[locale.languageCode]?['runtimeInMinutes']?.replaceFirst('{minutes}', minutes.toString()) ?? '$minutes min';
  }
}

class AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => ['en', 'ar', 'fr'].contains(locale.languageCode);

  @override
  Future<AppLocalizations> load(Locale locale) {
    return Future.value(AppLocalizations(locale));
  }

  @override
  bool shouldReload(AppLocalizationsDelegate old) => false;
}