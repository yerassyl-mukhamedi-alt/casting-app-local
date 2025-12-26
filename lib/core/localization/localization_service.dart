import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class LocalizationService extends GetxService {
  static const String _languageKey = 'selected_language';
  final GetStorage _storage = GetStorage();
  
  // Current language code (ru, uz, en)
  RxString currentLanguage = 'ru'.obs;
  
  // Language mappings
  final Map<String, String> languageNames = {
    'ru': 'Русский',
    'uz': 'O\'zbekcha',
    'en': 'English',
  };
  
  final Map<String, String> languageCodes = {
    'Русский': 'ru',
    'O\'zbekcha': 'uz',
    'English': 'en',
  };
  
  @override
  void onInit() {
    super.onInit();
    _loadLanguage();
  }
  
  Future<LocalizationService> init() async {
    _loadLanguage();
    return this;
  }
  
  void _loadLanguage() {
    final savedLanguage = _storage.read(_languageKey) ?? 'ru';
    currentLanguage.value = savedLanguage;
  }
  
  Future<void> changeLanguage(String languageName) async {
    final languageCode = languageCodes[languageName];
    if (languageCode != null) {
      currentLanguage.value = languageCode;
      await _storage.write(_languageKey, languageCode);
    }
  }
  
  String get languageCode => currentLanguage.value;
  String get apiLanguageParam => currentLanguage.value;
  
  // Get localized text
  String getText(String key) {
    return _translations[currentLanguage.value]?[key] ?? key;
  }
  
  // Translation dictionary
  final Map<String, Map<String, String>> _translations = {
    'ru': {
      // Navigation
      'home': 'Главная',
      'messages': 'Сообщения',
      'favorites': 'Избранное',
      'profile': 'Профиль',
      'castings': 'Кастинги',
      
      // Profile screen
      'personal_info': 'Личная информация',
      'account_settings': 'Настройки аккаунта и Безопасность',
      'my_services': 'Мои услуги',
      'app_language': 'Язык приложения',
      'logout': 'Выйти',
      'wallet': 'Кошелек',
      'payment_methods': 'Способы оплаты',
      
      // Home screen
      'search_hint': 'Поиск услуг...',
      'categories': 'Категории',
      'current_offers': 'Текущие предложения',
      'promoted_services': 'Продвигаемые услуги',
      'blog': 'Блог',
      'all_services': 'Все услуги',
      'discount_banner_text': '20% скидка!\nДля всех\nпользователей!',
      'blog_subtitle': 'Советы, тренды и вдохновение',
      
      // Service registration
      'service_title': 'Название услуги',
      'service_description': 'Описание услуги',
      'price': 'Цена',
      'category': 'Категория',
      'subcategory': 'Подкатегория',
      'location': 'Местоположение',
      'create_service': 'Создать услугу',
      'photos': 'Фотографии',
      'add_photos': 'Добавить фото',
      
      // Messages/Chat
      'no_messages': 'Нет сообщений',
      'your_chats_appear_here': 'Ваши чаты появятся здесь',
      'start_conversation': 'Начните разговор',
      'type_message': 'Введите сообщение...',
      'online': 'в сети',
      
      // Service detail
      'contact_seller': 'Связаться с продавцом',
      'add_to_favorites': 'Добавить в избранное',
      'reviews': 'Отзывы',
      'leave_review': 'Оставить отзыв',
      'description': 'Описание',
      'additional_info': 'Дополнительная информация',
      
      // Personal info
      'profile_photo': 'Фото профиля',
      'name': 'Имя',
      'nickname': 'Псевдоним',
      'phone': 'Телефон',
      'email': 'Почта',
      'country': 'Страна',
      'city': 'Город',
      'enter_name': 'Введите имя',
      'enter_nickname': 'Введите псевдоним',
      
      // Promotion
      'promote_service_title': 'Продвигайте вашу услугу',
      'promote_service_subtitle': 'Выберите тариф для продвижения и получите больше клиентов',
      'please_select_tariff': 'Пожалуйста, выберите тариф',
      'service_promoted': 'Услуга успешно продвинута',
      'promotion_failed': 'Не удалось продвинуть услугу',
      'promotion_error': 'Ошибка при продвижении',
      'no_tariffs_available': 'Нет доступных тарифов',
      'currency': 'тг',
      'days': 'дней',
      'lifts': 'поднятий',
      'bonus_days': 'бонусных дней',
      'skip': 'Пропустить',
      'promote': 'Продвинуть',
      
      // Wallet & Payment
      'current_balance': 'Текущий баланс',
      'top_up_wallet': 'Пополнить кошелек',
      'transaction_history': 'История транзакций',
      'no_transactions': 'Нет транзакций',
      'wallet_top_up': 'Пополнение кошелька',
      'payment': 'Оплата',
      'refund': 'Возврат',
      'bonus': 'Бонус',
      'transaction': 'Транзакция',
      'select_amount': 'Выберите сумму',
      'or_enter_amount': 'Или введите сумму',
      'payment_method': 'Способ оплаты',
      'add_payment_method': 'Добавить способ оплаты',
      'top_up': 'Пополнить',
      'enter_valid_amount': 'Введите корректную сумму',
      'select_payment_method': 'Выберите способ оплаты',
      'card_number': 'Номер карты',
      'card_holder_name': 'Имя владельца',
      'expiry_date': 'Срок действия',
      'cvv': 'CVV',
      'add_card': 'Добавить карту',
      'your_cards': 'Ваши карты',
      'no_cards_yet': 'У вас пока нет карт',
      'default': 'Основная',
      'show_front': 'Показать лицевую сторону',
      'show_back': 'Показать обратную сторону',
      
      // Common
      'loading': 'Загрузка...',
      'error': 'Ошибка',
      'success': 'Успешно',
      'cancel': 'Отмена',
      'save': 'Сохранить',
      'edit': 'Редактировать',
      'delete': 'Удалить',
      'retry': 'Повторить',
      'close': 'Закрыть',
      'back': 'Назад',
      'next': 'Далее',
      'done': 'Готово',
      'yes': 'Да',
      'no': 'Нет',
    },
    'uz': {
      // Navigation
      'home': 'Bosh sahifa',
      'messages': 'Xabarlar',
      'favorites': 'Saralangan',
      'profile': 'Profil',
      'castings': 'Kastinglar',
      
      // Profile screen
      'personal_info': 'Shaxsiy ma\'lumotlar',
      'account_settings': 'Hisob sozlamalari va Xavfsizlik',
      'my_services': 'Mening xizmatlarim',
      'app_language': 'Ilova tili',
      'logout': 'Chiqish',
      'wallet': 'Hamyon',
      'payment_methods': 'To\'lov usullari',
      
      // Home screen
      'search_hint': 'Xizmatlarni qidirish...',
      'categories': 'Kategoriyalar',
      'current_offers': 'Joriy takliflar',
      'promoted_services': 'Targ\'ib qilinayotgan xizmatlar',
      'blog': 'Blog',
      'all_services': 'Barcha xizmatlar',
      'discount_banner_text': '20% chegirma!\nBarcha\nfoydalanuvchilar uchun!',
      'blog_subtitle': 'Maslahatlar, trendlar va ilhom',
      
      // Service registration
      'service_title': 'Xizmat nomi',
      'service_description': 'Xizmat tavsifi',
      'price': 'Narxi',
      'category': 'Kategoriya',
      'subcategory': 'Subkategoriya',
      'location': 'Joylashuv',
      'create_service': 'Xizmat yaratish',
      'photos': 'Rasmlar',
      'add_photos': 'Rasm qo\'shish',
      
      // Messages/Chat
      'no_messages': 'Xabarlar yo\'q',
      'your_chats_appear_here': 'Chatlaringiz shu yerda paydo bo\'ladi',
      'start_conversation': 'Suhbatni boshlang',
      'type_message': 'Xabar yozing...',
      'online': 'onlayn',
      
      // Service detail
      'contact_seller': 'Sotuvchi bilan bog\'lanish',
      'add_to_favorites': 'Sevimlilarga qo\'shish',
      'reviews': 'Sharhlar',
      'leave_review': 'Sharh qoldirish',
      'description': 'Tavsif',
      'additional_info': 'Qo\'shimcha ma\'lumot',
      
      // Personal info
      'profile_photo': 'Profil rasmi',
      'name': 'Ism',
      'nickname': 'Taxallus',
      'phone': 'Telefon',
      'email': 'Pochta',
      'country': 'Mamlakat',
      'city': 'Shahar',
      'enter_name': 'Ismingizni kiriting',
      'enter_nickname': 'Taxallus kiriting',
      
      // Promotion
      'promote_service_title': 'Xizmatingizni targ\'ib qiling',
      'promote_service_subtitle': 'Targ\'ibot tarifi tanlang va ko\'proq mijozlarga ega bo\'ling',
      'please_select_tariff': 'Iltimos, tarif tanlang',
      'service_promoted': 'Xizmat muvaffaqiyatli targ\'ib qilindi',
      'promotion_failed': 'Xizmatni targ\'ib qilib bo\'lmadi',
      'promotion_error': 'Targ\'ibotda xatolik',
      'no_tariffs_available': 'Mavjud tariflar yo\'q',
      'currency': 'so\'m',
      'days': 'kun',
      'lifts': 'ko\'tarilish',
      'bonus_days': 'bonus kun',
      'skip': 'O\'tkazib yuborish',
      'promote': 'Targ\'ib qilish',
      
      // Wallet & Payment
      'current_balance': 'Joriy balans',
      'top_up_wallet': 'Hamyonni to\'ldirish',
      'transaction_history': 'Tranzaktsiyalar tarixi',
      'no_transactions': 'Tranzaktsiyalar yo\'q',
      'wallet_top_up': 'Hamyonni to\'ldirish',
      'payment': 'To\'lov',
      'refund': 'Qaytarish',
      'bonus': 'Bonus',
      'transaction': 'Tranzaktsiya',
      'select_amount': 'Summani tanlang',
      'or_enter_amount': 'Yoki summani kiriting',
      'payment_method': 'To\'lov usuli',
      'add_payment_method': 'To\'lov usulini qo\'shish',
      'top_up': 'To\'ldirish',
      'enter_valid_amount': 'To\'g\'ri summani kiriting',
      'select_payment_method': 'To\'lov usulini tanlang',
      'card_number': 'Karta raqami',
      'card_holder_name': 'Egasining ismi',
      'expiry_date': 'Amal qilish muddati',
      'cvv': 'CVV',
      'add_card': 'Karta qo\'shish',
      'your_cards': 'Sizning kartalaringiz',
      'no_cards_yet': 'Hali kartalaringiz yo\'q',
      'default': 'Asosiy',
      'show_front': 'Old tomonini ko\'rsatish',
      'show_back': 'Orqa tomonini ko\'rsatish',
      
      // Common
      'loading': 'Yuklanmoqda...',
      'error': 'Xatolik',
      'success': 'Muvaffaqiyatli',
      'cancel': 'Bekor qilish',
      'save': 'Saqlash',
      'edit': 'Tahrirlash',
      'delete': 'O\'chirish',
      'retry': 'Qayta urinish',
      'close': 'Yopish',
      'back': 'Orqaga',
      'next': 'Keyingi',
      'done': 'Tayyor',
      'yes': 'Ha',
      'no': 'Yo\'q',
    },
    'en': {
      // Navigation
      'home': 'Home',
      'messages': 'Messages',
      'favorites': 'Favorites',
      'profile': 'Profile',
      'castings': 'Castings',
      
      // Profile screen
      'personal_info': 'Personal Information',
      'account_settings': 'Account Settings & Security',
      'my_services': 'My Services',
      'app_language': 'App Language',
      'logout': 'Logout',
      'wallet': 'Wallet',
      'payment_methods': 'Payment Methods',
      
      // Home screen
      'search_hint': 'Search services...',
      'categories': 'Categories',
      'current_offers': 'Current Offers',
      'promoted_services': 'Promoted Services',
      'blog': 'Blog',
      'all_services': 'All Services',
      'discount_banner_text': '20% discount!\nFor all\nusers!',
      'blog_subtitle': 'Tips, trends and inspiration',
      
      // Service registration
      'service_title': 'Service Title',
      'service_description': 'Service Description',
      'price': 'Price',
      'category': 'Category',
      'subcategory': 'Subcategory',
      'location': 'Location',
      'create_service': 'Create Service',
      'photos': 'Photos',
      'add_photos': 'Add Photos',
      
      // Messages/Chat
      'no_messages': 'No Messages',
      'your_chats_appear_here': 'Your chats will appear here',
      'start_conversation': 'Start conversation',
      'type_message': 'Type message...',
      'online': 'online',
      
      // Service detail
      'contact_seller': 'Contact Seller',
      'add_to_favorites': 'Add to Favorites',
      'reviews': 'Reviews',
      'leave_review': 'Leave Review',
      'description': 'Description',
      'additional_info': 'Additional Information',
      
      // Personal info
      'profile_photo': 'Profile Photo',
      'name': 'Name',
      'nickname': 'Nickname',
      'phone': 'Phone',
      'email': 'Email',
      'country': 'Country',
      'city': 'City',
      'enter_name': 'Enter name',
      'enter_nickname': 'Enter nickname',
      
      // Promotion
      'promote_service_title': 'Promote Your Service',
      'promote_service_subtitle': 'Choose a promotion plan and reach more customers',
      'please_select_tariff': 'Please select a tariff',
      'service_promoted': 'Service promoted successfully',
      'promotion_failed': 'Failed to promote service',
      'promotion_error': 'Error promoting service',
      'no_tariffs_available': 'No tariffs available',
      'currency': 'тенге',
      'days': 'days',
      'lifts': 'lifts',
      'bonus_days': 'bonus days',
      'skip': 'Skip',
      'promote': 'Promote',
      
      // Wallet & Payment
      'current_balance': 'Current Balance',
      'top_up_wallet': 'Top Up Wallet',
      'transaction_history': 'Transaction History',
      'no_transactions': 'No transactions',
      'wallet_top_up': 'Wallet Top-up',
      'payment': 'Payment',
      'refund': 'Refund',
      'bonus': 'Bonus',
      'transaction': 'Transaction',
      'select_amount': 'Select Amount',
      'or_enter_amount': 'Or Enter Amount',
      'payment_method': 'Payment Method',
      'add_payment_method': 'Add Payment Method',
      'top_up': 'Top Up',
      'enter_valid_amount': 'Enter valid amount',
      'select_payment_method': 'Select payment method',
      'card_number': 'Card Number',
      'card_holder_name': 'Card Holder Name',
      'expiry_date': 'Expiry Date',
      'cvv': 'CVV',
      'add_card': 'Add Card',
      'your_cards': 'Your Cards',
      'no_cards_yet': 'No cards yet',
      'default': 'Default',
      'show_front': 'Show Front',
      'show_back': 'Show Back',
      
      // Common
      'loading': 'Loading...',
      'error': 'Error',
      'success': 'Success',
      'cancel': 'Cancel',
      'save': 'Save',
      'edit': 'Edit',
      'delete': 'Delete',
      'retry': 'Retry',
      'close': 'Close',
      'back': 'Back',
      'next': 'Next',
      'done': 'Done',
      'yes': 'Yes',
      'no': 'No',
    },
  };
}

// Global function for easy access
String tr(String key) {
  final service = Get.find<LocalizationService>();
  return service.getText(key);
}