# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [1.0.0] - 2024-11-27

### Added
- Initial release
- `KrwFormatter` - Korean won amount formatting
  - Basic formatting with thousand separators
  - Korean unit notation (억, 만, 천, etc.)
  - Signed amount formatting
  - Korean amount string parsing
- `PercentFormatter` - Rate/percentage formatting
  - Basic percentage formatting
  - Signed percentage formatting
  - Color helper for rates
  - Percentage string parsing
- `PhoneFormatter` - Phone number formatting
  - Automatic formatting for mobile/landline
  - Masking with customizable range
  - Validation and type checking
- `RelativeTime` - Relative time formatting
  - Basic relative time ("5분 전", "어제")
  - Smart formatting with service policy
  - Future time formatting
- `DateFormatter` - Date formatting
  - Korean date formats
  - Day of week inclusion
  - 12/24 hour time formats
  - Date range formatting
- `NumberFormatter` - Number formatting
  - Thousand separators
  - Korean unit notation
  - Fixed/truncated decimal places
- `PrivacyMasker` - Privacy masking
  - Universal masking with start/end parameters
  - Type-specific masking (name, email, phone, RRN, account, card)
  - Customizable mask character
- `BusinessFormatter` - Business registration number formatting
  - Business registration number formatting
  - Business registration number validation (NTS algorithm)
  - Corporate registration number formatting
  - Corporate registration number validation
  - Account number formatting (bank-specific format to be added)

