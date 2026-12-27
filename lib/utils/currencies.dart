/// Currencies offered in onboarding and Settings. Changing currency only
/// changes the symbol; amounts aren't converted.
typedef Currency = ({String code, String symbol, String name});

const List<Currency> currencies = <Currency>[
  (code: 'USD', symbol: r'$', name: 'US Dollar'),
  (code: 'EUR', symbol: '€', name: 'Euro'),
  (code: 'GBP', symbol: '£', name: 'British Pound'),
  (code: 'INR', symbol: '₹', name: 'Indian Rupee'),
  // The space keeps the top bar of रू from joining the first digit.
  (code: 'NPR', symbol: 'रू\u00A0', name: 'Nepalese Rupee'),
  (code: 'JPY', symbol: '¥', name: 'Japanese Yen'),
  (code: 'AUD', symbol: r'A$', name: 'Australian Dollar'),
  (code: 'CAD', symbol: r'C$', name: 'Canadian Dollar'),
  (code: 'CNY', symbol: '¥', name: 'Chinese Yuan'),
  (code: 'AED', symbol: 'د.إ', name: 'UAE Dirham'),
];
