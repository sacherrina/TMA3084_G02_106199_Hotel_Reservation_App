![EDEN Hotel Reservation App CI](https://github.com/sacherrina/TMA3084_G02_106199_Hotel_Reservation_App/actions/workflows/ci.yml/badge.svg)

# EDEN Hotel Reservation App

A Flutter-based hotel reservation application developed for TMA3084.

## Features

- Guest information input and validation
- Check-in date selection
- Guest number selection
- Room preference selection (Single, Double, Family)
- Optional breakfast selection
- Hotel policy agreement
- Expandable room listings with descriptions and prices
- Room selection feedback

## Technologies Used

- Flutter
- Dart
- GitHub Actions

## Getting Started

1. Clone the repository:

   ```bash
   git clone https://github.com/sacherrina/TMA3084_G02_106199_Hotel_Reservation_App.git
   ```

2. Navigate to the project directory:

   ```bash
   cd TMA3084_G02_106199_Hotel_Reservation_App
   ```

3. Install dependencies:

   ```bash
   flutter pub get
   ```

4. Run the application:

   ```bash
   flutter run
   ```

## Testing

Run the automated tests:

```bash
flutter test
```

Generate the test coverage report:

```bash
flutter test --coverage
```

## Continuous Integration

GitHub Actions automatically runs Flutter tests whenever changes are pushed to the `main` branch or a pull request targets `main`.

The workflow also generates and uploads a `coverage-report` artifact.
