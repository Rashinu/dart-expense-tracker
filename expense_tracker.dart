import 'dart:io';

const String appTitle = "Dart Expense Tracker";
final List<double> expenses = [];

void showMenu() {
  print("\n===== $appTitle =====");
  print("1) Harcama Ekle");
  print("2) Harcamaları Listele");
  print("3) Toplam Harcama");
  print("4) Ortalama Harcama");
  print("5) Çıkış");
  print("=====================");
}

int getUserChoice() {
  stdout.write("Seçiminiz: ");
  final input = stdin.readLineSync();

  final choice = int.tryParse((input ?? "").trim());
  return choice ?? -1;
}

double? readDoubleFromUser(String prompt) {
  stdout.write(prompt);
  final inputRaw = stdin.readLineSync();

  if (inputRaw == null) return null;

  // TR giriş desteği: 12,5 -> 12.5
  final normalized = inputRaw.trim().replaceAll(',', '.');

  return double.tryParse(normalized);
}

void addExpense() {
  final amount = readDoubleFromUser("Harcama tutarı girin: ");

  if (amount == null || amount <= 0) {
    print("❌ Geçersiz tutar! (Örn: 120 veya 120.50)");
    return;
  }

  expenses.add(amount);
  print("✅ Harcama eklendi: ${amount.toStringAsFixed(2)} TL");
}

void listExpenses() {
  if (expenses.isEmpty) {
    print("📭 Henüz harcama yok.");
    return;
  }

  print("📋 Harcamalar:");
  for (int i = 0; i < expenses.length; i++) {
    print("${i + 1}) ${expenses[i].toStringAsFixed(2)} TL");
  }
}

double calculateTotal() {
  double total = 0;
  for (final e in expenses) {
    total += e;
  }
  return total;
}

void showTotal() {
  final total = calculateTotal();
  print("💰 Toplam Harcama: ${total.toStringAsFixed(2)} TL");
}

void showAverage() {
  if (expenses.isEmpty) {
    print("📭 Harcama yok.");
    return;
  }

  final total = calculateTotal();
  final average = total / expenses.length;

  print("📊 Ortalama Harcama: ${average.toStringAsFixed(2)} TL");
}

void main() {
  bool isRunning = true;

  while (isRunning) {
    showMenu();
    final choice = getUserChoice();

    switch (choice) {
      case 1:
        addExpense();
        break;
      case 2:
        listExpenses();
        break;
      case 3:
        showTotal();
        break;
      case 4:
        showAverage();
        break;
      case 5:
        print("👋 Çıkış yapılıyor...");
        isRunning = false;
        break;
      default:
        print("❌ Geçersiz seçim! (1-5 arası gir)");
    }
  }
}
