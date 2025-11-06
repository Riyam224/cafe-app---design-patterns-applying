// TODO: Implement payment_cubit
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'payment_strategy.dart';
import 'payment_factory.dart';

part 'payment_state.dart';

class PaymentCubit extends Cubit<PaymentState> {
  PaymentCubit() : super(const PaymentState());

  // المستخدم يختار نوع الدفع
  void selectMethod(String type) {
    final strategy = PaymentFactory.create(type);
    emit(state.copyWith(selectedType: type, strategy: strategy));
  }

  // تنفيذ الدفع
  Future<bool> pay(double amount) async {
    if (state.strategy == null) return false;
    final ok = await state.strategy!.pay(amount);
    emit(state.copyWith(lastPaymentSuccess: ok));
    return ok;
  }
}
