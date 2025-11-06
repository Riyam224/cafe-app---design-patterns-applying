part of 'payment_cubit.dart';

// حالة الدفع
class PaymentState extends Equatable {
  final String selectedType;
  final PaymentStrategy? strategy;
  final bool lastPaymentSuccess;

  const PaymentState({
    this.selectedType = 'card',
    this.strategy,
    this.lastPaymentSuccess = false,
  });

  PaymentState copyWith({
    String? selectedType,
    PaymentStrategy? strategy,
    bool? lastPaymentSuccess,
  }) {
    return PaymentState(
      selectedType: selectedType ?? this.selectedType,
      strategy: strategy ?? this.strategy,
      lastPaymentSuccess: lastPaymentSuccess ?? this.lastPaymentSuccess,
    );
  }

  @override
  List<Object?> get props => [selectedType, strategy, lastPaymentSuccess];
}
