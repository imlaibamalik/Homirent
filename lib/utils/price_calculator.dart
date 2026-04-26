Map<String, dynamic> calculateOrder({
  required int pricePerDay,
  required DateTime startDate,
  required DateTime endDate,
  double commissionPercent = 0.10,
}) {
  final days = endDate.difference(startDate).inDays + 2;

  final totalPrice = pricePerDay * days;
  final commission = totalPrice * commissionPercent;
  final sellerAmount = totalPrice - commission;

  return {
    "days": days,
    "totalPrice": totalPrice,
    "commission": commission,
    "sellerAmount": sellerAmount,
  };
}
