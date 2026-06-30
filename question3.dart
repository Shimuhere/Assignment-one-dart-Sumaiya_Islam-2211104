class BankAccount {
  String accountNumber;
  String accountHolder;
  double balance;
  String accountType; 

  BankAccount(this.accountNumber, this.accountHolder, this.accountType)
      : balance = 0.0;

  void deposit(double amount) {
    balance += amount;
  }

  void withdraw(double amount) {
    if (amount <= balance) {
      balance -= amount;
    } else {
      print('Insufficient funds for withdrawal of $amount from account $accountNumber');
    }
  }

  double getBalance() {
    return balance;
  }

  void displayAccountInfo() {
    print('Account: $accountNumber, Holder: $accountHolder, Type: $accountType, Balance: $balance');
  }
}

void main() {
  // 1. Create 3 bank accounts using your constructor
  var account1 = BankAccount('12345', 'Shimu', 'Savings');
  var account2 = BankAccount('67890', 'Tayyiba', 'Checking');
  var account3 = BankAccount('11111', 'Charlie', 'Savings');

  // 2. Demonstrate depositing money
  account1.deposit(1000.0);
  account2.deposit(500.0);
  account3.deposit(2000.0);

  // 3. Demonstrate withdrawing money
  account1.withdraw(2000.0 / 10); // 200.0
  account2.withdraw(100.0);

  // 4. Display account information for all accounts
  account1.displayAccountInfo();
  account2.displayAccountInfo();
  account3.displayAccountInfo();

  // 5. Demonstrate insufficient funds scenario
  account2.withdraw(1000.0);
}