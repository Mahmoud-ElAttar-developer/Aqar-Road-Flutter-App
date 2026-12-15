enum UserRole {
  buyer('Buyer'),
  seller('Seller'),
  agent('Agent'),
  financialInstitution('FinancialInstitution');

  const UserRole(this.value);

  final String value;

  String toJson() => value;
}
