import 'dart:io';
import 'dart:async';

// BANKING MANAGEMENT SYSTEM - CONSOLE APP
// This demonstrates key Dart concepts you'll use in Flutter

void main() async {
  var bankingSystem = BankingSystem();
  await bankingSystem.start();
}

class BankingSystem {
  final BankService _bankService = BankService();
  bool _isRunning = true;

  Future<void> start() async {
    print('🏦 WELCOME TO DART BANKING SYSTEM 🏦');
    print('=====================================');
    
    while (_isRunning) {
      _showMainMenu();
      await _handleUserInput();
    }
    
    print('Thank you for using Dart Banking System! 👋');
  }

  void _showMainMenu() {
    print('\n📋 MAIN MENU:');
    print('1. Create Account');
    print('2. Login to Account');
    print('3. View All Accounts (Admin)');
    print('4. Exit');
    print('=====================================');
    stdout.write('Choose an option (1-4): ');
  }

  Future<void> _handleUserInput() async {
    String? input = stdin.readLineSync();
    
    switch (input) {
      case '1':
        await _createAccount();
        break;
      case '2':
        await _loginToAccount();
        break;
      case '3':
        _viewAllAccounts();
        break;
      case '4':
        _isRunning = false;
        break;
      default:
        print('❌ Invalid option. Please try again.');
    }
  }

  Future<void> _createAccount() async {
    print('\n🆕 CREATE NEW ACCOUNT');
    print('====================');
    
    stdout.write('Enter your name: ');
    String? name = stdin.readLineSync();
    
    stdout.write('Enter initial deposit (minimum \$100): ');
    String? depositInput = stdin.readLineSync();
    
    if (name == null || name.isEmpty) {
      print('❌ Name cannot be empty!');
      return;
    }
    
    try {
      double initialDeposit = double.parse(depositInput ?? '0');
      
      if (initialDeposit < 100) {
        print('❌ Minimum deposit is \$100!');
        return;
      }
      
      // Simulate processing time
      print('⏳ Creating account...');
      await Future.delayed(Duration(seconds: 1));
      
      var account = await _bankService.createAccount(name, initialDeposit);
      print('✅ Account created successfully!');
      print('📋 Account Details:');
      print('   Account Number: ${account.accountNumber}');
      print('   Name: ${account.holderName}');
      print('   Balance: \$${account.balance.toStringAsFixed(2)}');
      
    } catch (e) {
      print('❌ Invalid deposit amount!');
    }
  }

  Future<void> _loginToAccount() async {
    print('\n🔐 LOGIN TO ACCOUNT');
    print('==================');
    
    stdout.write('Enter account number: ');
    String? accountInput = stdin.readLineSync();
    
    if (accountInput == null || accountInput.isEmpty) {
      print('❌ Account number cannot be empty!');
      return;
    }
    
    try {
      int accountNumber = int.parse(accountInput);
      var account = _bankService.getAccount(accountNumber);
      
      if (account == null) {
        print('❌ Account not found!');
        return;
      }
      
      print('✅ Login successful!');
      await _showAccountMenu(account);
      
    } catch (e) {
      print('❌ Invalid account number!');
    }
  }

  Future<void> _showAccountMenu(BankAccount account) async {
    bool stayInAccount = true;
    
    while (stayInAccount) {
      print('\n👤 ACCOUNT MENU - ${account.holderName}');
      print('================================');
      print('1. Check Balance');
      print('2. Deposit Money');
      print('3. Withdraw Money');
      print('4. Transfer Money');
      print('5. View Transaction History');
      print('6. Logout');
      print('================================');
      stdout.write('Choose an option (1-6): ');
      
      String? input = stdin.readLineSync();
      
      switch (input) {
        case '1':
          _checkBalance(account);
          break;
        case '2':
          await _depositMoney(account);
          break;
        case '3':
          await _withdrawMoney(account);
          break;
        case '4':
          await _transferMoney(account);
          break;
        case '5':
          _viewTransactionHistory(account);
          break;
        case '6':
          stayInAccount = false;
          print('👋 Logged out successfully!');
          break;
        default:
          print('❌ Invalid option. Please try again.');
      }
    }
  }

  void _checkBalance(BankAccount account) {
    print('\n💰 CURRENT BALANCE');
    print('==================');
    print('Account: ${account.accountNumber}');
    print('Balance: \$${account.balance.toStringAsFixed(2)}');
  }

  Future<void> _depositMoney(BankAccount account) async {
    print('\n💵 DEPOSIT MONEY');
    print('================');
    
    stdout.write('Enter amount to deposit: \$');
    String? amountInput = stdin.readLineSync();
    
    try {
      double amount = double.parse(amountInput ?? '0');
      
      if (amount <= 0) {
        print('❌ Amount must be greater than 0!');
        return;
      }
      
      print('⏳ Processing deposit...');
      await Future.delayed(Duration(milliseconds: 800));
      
      var success = await _bankService.deposit(account.accountNumber, amount);
      
      if (success) {
        print('✅ Deposit successful!');
        print('💰 New balance: \$${account.balance.toStringAsFixed(2)}');
      } else {
        print('❌ Deposit failed!');
      }
      
    } catch (e) {
      print('❌ Invalid amount!');
    }
  }

  Future<void> _withdrawMoney(BankAccount account) async {
    print('\n💸 WITHDRAW MONEY');
    print('=================');
    
    stdout.write('Enter amount to withdraw: \$');
    String? amountInput = stdin.readLineSync();
    
    try {
      double amount = double.parse(amountInput ?? '0');
      
      if (amount <= 0) {
        print('❌ Amount must be greater than 0!');
        return;
      }
      
      if (amount > account.balance) {
        print('❌ Insufficient funds!');
        print('💰 Available balance: \$${account.balance.toStringAsFixed(2)}');
        return;
      }
      
      print('⏳ Processing withdrawal...');
      await Future.delayed(Duration(milliseconds: 800));
      
      var success = await _bankService.withdraw(account.accountNumber, amount);
      
      if (success) {
        print('✅ Withdrawal successful!');
        print('💰 New balance: \$${account.balance.toStringAsFixed(2)}');
      } else {
        print('❌ Withdrawal failed!');
      }
      
    } catch (e) {
      print('❌ Invalid amount!');
    }
  }

  Future<void> _transferMoney(BankAccount fromAccount) async {
    print('\n💸 TRANSFER MONEY');
    print('=================');
    
    stdout.write('Enter recipient account number: ');
    String? toAccountInput = stdin.readLineSync();
    
    stdout.write('Enter amount to transfer: \$');
    String? amountInput = stdin.readLineSync();
    
    try {
      int toAccountNumber = int.parse(toAccountInput ?? '0');
      double amount = double.parse(amountInput ?? '0');
      
      if (amount <= 0) {
        print('❌ Amount must be greater than 0!');
        return;
      }
      
      if (amount > fromAccount.balance) {
        print('❌ Insufficient funds!');
        return;
      }
      
      if (toAccountNumber == fromAccount.accountNumber) {
        print('❌ Cannot transfer to the same account!');
        return;
      }
      
      var toAccount = _bankService.getAccount(toAccountNumber);
      if (toAccount == null) {
        print('❌ Recipient account not found!');
        return;
      }
      
      print('⏳ Processing transfer...');
      await Future.delayed(Duration(seconds: 1));
      
      var success = await _bankService.transfer(
        fromAccount.accountNumber, 
        toAccountNumber, 
        amount
      );
      
      if (success) {
        print('✅ Transfer successful!');
        print('💰 Your new balance: \$${fromAccount.balance.toStringAsFixed(2)}');
        print('📧 Transferred to: ${toAccount.holderName}');
      } else {
        print('❌ Transfer failed!');
      }
      
    } catch (e) {
      print('❌ Invalid input!');
    }
  }

  void _viewTransactionHistory(BankAccount account) {
    print('\n📊 TRANSACTION HISTORY');
    print('======================');
    
    var transactions = account.getTransactionHistory();
    
    if (transactions.isEmpty) {
      print('📋 No transactions found.');
      return;
    }
    
    print('Recent transactions:');
    for (var transaction in transactions.take(10)) {
      print('${transaction.date.toString().substring(0, 19)} | '
            '${transaction.type.toString().split('.').last.toUpperCase()} | '
            '\$${transaction.amount.toStringAsFixed(2)} | '
            'Balance: \$${transaction.balanceAfter.toStringAsFixed(2)}');
    }
  }

  void _viewAllAccounts() {
    print('\n👥 ALL ACCOUNTS (ADMIN VIEW)');
    print('============================');
    
    var accounts = _bankService.getAllAccounts();
    
    if (accounts.isEmpty) {
      print('📋 No accounts found.');
      return;
    }
    
    for (var account in accounts) {
      print('Account: ${account.accountNumber} | '
            'Name: ${account.holderName} | '
            'Balance: \$${account.balance.toStringAsFixed(2)}');
    }
    
    print('\nTotal accounts: ${accounts.length}');
    var totalBalance = accounts.fold(0.0, (sum, account) => sum + account.balance);
    print('Total bank balance: \$${totalBalance.toStringAsFixed(2)}');
  }
}

// CLASSES - This is how you'll structure Flutter apps

enum TransactionType { deposit, withdrawal, transfer_in, transfer_out }

class Transaction {
  final DateTime date;
  final TransactionType type;
  final double amount;
  final double balanceAfter;
  final String? description;
  
  Transaction({
    required this.date,
    required this.type,
    required this.amount,
    required this.balanceAfter,
    this.description,
  });
}

class BankAccount {
  final int accountNumber;
  final String holderName;
  double _balance;
  final DateTime createdDate;
  final List<Transaction> _transactions = [];
  
  BankAccount({
    required this.accountNumber,
    required this.holderName,
    required double initialBalance,
  }) : _balance = initialBalance,
       createdDate = DateTime.now() {
    // Record initial deposit transaction
    _addTransaction(TransactionType.deposit, initialBalance);
  }
  
  double get balance => _balance;
  
  List<Transaction> getTransactionHistory() {
    return List.unmodifiable(_transactions.reversed);
  }
  
  bool deposit(double amount) {
    if (amount <= 0) return false;
    
    _balance += amount;
    _addTransaction(TransactionType.deposit, amount);
    return true;
  }
  
  bool withdraw(double amount) {
    if (amount <= 0 || amount > _balance) return false;
    
    _balance -= amount;
    _addTransaction(TransactionType.withdrawal, amount);
    return true;
  }
  
  bool transferOut(double amount, int toAccount) {
    if (amount <= 0 || amount > _balance) return false;
    
    _balance -= amount;
    _addTransaction(
      TransactionType.transfer_out, 
      amount, 
      'Transfer to account $toAccount'
    );
    return true;
  }
  
  void transferIn(double amount, int fromAccount) {
    _balance += amount;
    _addTransaction(
      TransactionType.transfer_in, 
      amount, 
      'Transfer from account $fromAccount'
    );
  }
  
  void _addTransaction(TransactionType type, double amount, [String? description]) {
    _transactions.add(Transaction(
      date: DateTime.now(),
      type: type,
      amount: amount,
      balanceAfter: _balance,
      description: description,
    ));
  }
}

class BankService {
  final Map<int, BankAccount> _accounts = {};
  int _nextAccountNumber = 1001;
  
  Future<BankAccount> createAccount(String holderName, double initialDeposit) async {
    // Simulate processing time
    await Future.delayed(Duration(milliseconds: 500));
    
    var account = BankAccount(
      accountNumber: _nextAccountNumber++,
      holderName: holderName,
      initialBalance: initialDeposit,
    );
    
    _accounts[account.accountNumber] = account;
    return account;
  }
  
  BankAccount? getAccount(int accountNumber) {
    return _accounts[accountNumber];
  }
  
  List<BankAccount> getAllAccounts() {
    return _accounts.values.toList();
  }
  
  Future<bool> deposit(int accountNumber, double amount) async {
    await Future.delayed(Duration(milliseconds: 300));
    
    var account = _accounts[accountNumber];
    if (account == null) return false;
    
    return account.deposit(amount);
  }
  
  Future<bool> withdraw(int accountNumber, double amount) async {
    await Future.delayed(Duration(milliseconds: 300));
    
    var account = _accounts[accountNumber];
    if (account == null) return false;
    
    return account.withdraw(amount);
  }
  
  Future<bool> transfer(int fromAccountNumber, int toAccountNumber, double amount) async {
    await Future.delayed(Duration(milliseconds: 500));
    
    var fromAccount = _accounts[fromAccountNumber];
    var toAccount = _accounts[toAccountNumber];
    
    if (fromAccount == null || toAccount == null) return false;
    
    // Perform transfer
    if (fromAccount.transferOut(amount, toAccountNumber)) {
      toAccount.transferIn(amount, fromAccountNumber);
      return true;
    }
    
    return false;
  }
}
