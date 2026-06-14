# Spend Summary App

A Flutter application that displays a spend summary screen with monthly spend tracking, category breakdowns, and recent transactions.

## Features

- **Monthly Spend Header Card** — Displays total spend, last month comparison, and % change with a gradient card UI
- **Category Horizontal Scroll** — 8 categories (Food, Travel, Shopping, Health, Bills, Entertainment, Groceries, Transport) with icons, amounts, and tap-to-filter
- **Recent Transactions List** — 57 mock transactions with category icons, color-coded debit/credit amounts
- **Floating Action Button** — Bottom-right FAB to add new transactions

## Architecture

This project follows **MVVM + Clean Architecture**:

```
lib/
├── data/
│   ├── mock/           # MockData with 57 hardcoded transactions & 8 categories
│   └── repositories/   # SpendRepositoryImpl
├── domain/
│   ├── entities/       # Transaction, CategorySummary, SpendSummary
│   ├── repositories/   # SpendRepository (abstract)
│   └── usecases/       # GetSpendSummary
└── presentation/
    ├── screens/        # SpendSummaryScreen
    ├── viewmodel/      # SpendSummaryViewModel (ChangeNotifier)
    └── widgets/        # MonthlySpendCard, CategoryScroll, TransactionTile
```

**State Management:** Provider (ChangeNotifier)

## AI Tools Used

- **Windsurf (Cascade / Claude Sonnet)** — Used for scaffolding the full MVVM architecture, generating mock data (57 transactions across 8 categories), building all UI widgets with Material 3 design.

## Getting Started

```bash
flutter pub get
flutter run
```

## Screenshots

_See `/screenshots` folder for UI screenshots._
