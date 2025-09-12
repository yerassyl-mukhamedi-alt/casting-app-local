class CountryModel {
  final String name;
  final String code;
  final String dialCode;
  final String flag;

  CountryModel({
    required this.name,
    required this.code,
    required this.dialCode,
    required this.flag,
  });

  static List<CountryModel> getCountries() {
    return [
      CountryModel(
        name: 'Kazakhstan',
        code: 'KZ',
        dialCode: '+7',
        flag: '🇰🇿',
      ),
      CountryModel(
        name: 'Uzbekistan',
        code: 'UZ',
        dialCode: '+998',
        flag: '🇺🇿',
      ),
      CountryModel(
        name: 'Russia',
        code: 'RU',
        dialCode: '+7',
        flag: '🇷🇺',
      ),
      CountryModel(
        name: 'Kyrgyzstan',
        code: 'KG',
        dialCode: '+996',
        flag: '🇰🇬',
      ),
    ];
  }

  static CountryModel getDefault() {
    return CountryModel(
      name: 'Kazakhstan',
      code: 'KZ',
      dialCode: '+7',
      flag: '🇰🇿',
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is CountryModel && other.code == code;
  }

  @override
  int get hashCode => code.hashCode;
}