class WaterEntry {
  final int? id;
  final double amount;
  final String date;

  WaterEntry({
    this.id,
    required this.amount,
    required this.date,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'amount': amount,
      'date': date,
    };
  }

  factory WaterEntry.fromMap(Map<String, dynamic> map) {
    return WaterEntry(
      id: map['id'] as int?,
      amount: map['amount'] as double,
      date: map['date'] as String,
    );
  }
}