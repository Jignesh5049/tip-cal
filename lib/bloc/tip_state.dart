class TipState {
  const TipState({
    this.personCount = 1,
    this.tipPercentage = 0.0,
    this.billTotal = 0.0,
  });

  final int personCount;
  final double tipPercentage;
  final double billTotal;

  TipState copyWith({
    int? personCount,
    double? tipPercentage,
    double? billTotal,
  }) {
    return TipState(
      personCount: personCount ?? this.personCount,
      tipPercentage: tipPercentage ?? this.tipPercentage,
      billTotal: billTotal ?? this.billTotal,
    );
  }

  double get totalTip => billTotal * tipPercentage;

  double get totalPerPerson {
    final count = personCount < 1 ? 1 : personCount;
    return (billTotal + totalTip) / count;
  }
}
