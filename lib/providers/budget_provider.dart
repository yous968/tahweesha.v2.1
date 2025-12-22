// lib/providers/budget_provider.dart

import 'package:flutter/material.dart';
import '../models/transaction.dart';
import 'dart:collection';

class BudgetProvider with ChangeNotifier {
  // Mock some initial transactions for testing the history screen
  final List<Transaction> _transactions = [
    Transaction(title: 'Internet Bill', category: 'Bills', amount: 89.99, date: DateTime.now().subtract(const Duration(days: 2)), isIncome: false),
    Transaction(title: 'Monthly Salary', category: 'Income', amount: 4500.00, date: DateTime.now().subtract(const Duration(days: 5)), isIncome: true),
    Transaction(title: 'Groceries', category: 'Food', amount: 125.50, date: DateTime.now().subtract(const Duration(days: 8)), isIncome: false),
  ];

  // Public getter that prevents external modification
  UnmodifiableListView<Transaction> get transactions => UnmodifiableListView(_transactions);

  // Calculate total balance for Home Screen
  double get currentBalance {
    double balance = 0;
    for (var tx in _transactions) {
      if (tx.isIncome) {
        balance += tx.amount;
      } else {
        balance -= tx.amount;
      }
    }
    return balance;
  }

  // Strategy Percentages
  double _essentials = 50.0;
  double _lifestyle = 30.0;
  double _savings = 20.0;
  String _language = 'English';

  double get essentials => _essentials;
  double get lifestyle => _lifestyle;
  double get savings => _savings;
  String get language => _language;

  // Method to add a new transaction and notify listeners
  void addTransaction(Transaction tx) {
    _transactions.insert(0, tx); // Add to the start
    notifyListeners();
  }

  // Method to remove a transaction by index
  void removeTransaction(int index) {
    _transactions.removeAt(index);
    notifyListeners();
  }

  void updateStrategy({required double essentials, required double lifestyle, required double savings}) {
    _essentials = essentials;
    _lifestyle = lifestyle;
    _savings = savings;
    notifyListeners();
  }

  void setLanguage(String lang) {
    _language = lang;
    notifyListeners();
  }

  // Currency
  String _currency = 'SAR';
  String get currency => _currency;

  void setCurrency(String curr) {
    _currency = curr;
    notifyListeners();
  }
}