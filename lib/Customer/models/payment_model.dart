import 'package:equatable/equatable.dart';

class PaymentModel extends Equatable {
  final double payment;
  final String paymentcode;
  final String id;
  final String time;
  final bool isDebit;
  final String date;
  final double amount;

  const PaymentModel({
    required this.payment,
    required this.paymentcode,
    required this.id,
    required this.time,
    required this.isDebit,
    required this.date,
    required this.amount,
  });

  static List<PaymentModel> payments = [
    const PaymentModel(
        payment: 13500.0,
        paymentcode: 'pay_A1b2C3d4E5f6G7',
        id: '1',
        time: '1 Hr ago',
        isDebit: true,
        date: '2023-02-20',
        amount: 13500.0),
    const PaymentModel(
        payment: 12000.0,
        paymentcode: 'pay_H8i9J0k1L2m3N4',
        id: '2',
        time: '2 Hr ago',
        isDebit: false,
        date: '2023-02-20',
        amount: 12000.0),
    const PaymentModel(
        payment: 14500.0,
        paymentcode: 'pay_O5p6Q7r8S9t0U1',
        id: '3',
        time: '3 Hr ago',
        isDebit: true,
        date: '2023-02-20',
        amount: 14500.0),
    const PaymentModel(
        payment: 10000.0,
        paymentcode: 'pay_V2w3X4y5Z6a7B8',
        id: '4',
        time: '4 Hr ago',
        isDebit: false,
        date: '2023-02-20',
        amount: 10000.0),
    const PaymentModel(
        payment: 16000.0,
        paymentcode: 'pay_C9d0E1f2G3h4I5',
        id: '5',
        time: '5 Hr ago',
        isDebit: true,
        date: '2023-02-20',
        amount: 16000.0),
    const PaymentModel(
        payment: 18000.0,
        paymentcode: 'pay_J6k7L8m9N0o1P2',
        id: '6',
        time: '6 Hr ago',
        isDebit: false,
        date: '2023-02-20',
        amount: 18000.0),
    const PaymentModel(
        payment: 20000.0,
        paymentcode: 'pay_Q3r4S5t6U7v8W9',
        id: '7',
        time: '7 Hr ago',
        isDebit: true,
        date: '2023-02-20',
        amount: 20000.0),
    const PaymentModel(
        payment: 22000.0,
        paymentcode: 'pay_X0y1Z2a3B4c5D6',
        id: '8',
        time: '8 Hr ago',
        isDebit: false,
        date: '2023-02-20',
        amount: 22000.0),
    const PaymentModel(
        payment: 24000.0,
        paymentcode: 'pay_E7f8G9h0I1j2K3',
        id: '9',
        time: '9 Hr ago',
        isDebit: true,
        date: '2023-02-20',
        amount: 24000.0),
    const PaymentModel(
        payment: 26000.0,
        paymentcode: 'pay_L4m5N6o7P8q9R0',
        id: '10',
        time: '10 Hr ago',
        isDebit: false,
        date: '2023-02-20',
        amount: 26000.0),
    const PaymentModel(
        payment: 28000.0,
        paymentcode: 'pay_S1t2U3v4W5x6Y7',
        id: '11',
        time: '11 Hr ago',
        isDebit: true,
        date: '2023-02-20',
        amount: 28000.0),
    const PaymentModel(
        payment: 30000.0,
        paymentcode: 'pay_Z8a9B0c1D2e3F4',
        id: '12',
        time: '12 Hr ago',
        isDebit: false,
        date: '2023-02-20',
        amount: 30000.0),
    const PaymentModel(
        payment: 32000.0,
        paymentcode: 'pay_G5h6I7j8K9l0M1',
        id: '13',
        time: '13 Hr ago',
        isDebit: true,
        date: '2023-02-20',
        amount: 32000.0),
    const PaymentModel(
        payment: 34000.0,
        paymentcode: 'pay_N2o3P4q5R6s7T8',
        id: '14',
        time: '14 Hr ago',
        isDebit: false,
        date: '2023-02-20',
        amount: 34000.0),
    const PaymentModel(
        payment: 36000.0,
        paymentcode: 'pay_U9v0W1x2Y3z4A5',
        id: '15',
        time: '15 Hr ago',
        isDebit: true,
        date: '2023-02-20',
        amount: 36000.0),
    const PaymentModel(
        payment: 38000.0,
        paymentcode: 'pay_B6c7D8e9F0g1H2',
        id: '16',
        time: '16 Hr ago',
        isDebit: false,
        date: '2023-02-20',
        amount: 38000.0),
    const PaymentModel(
        payment: 40000.0,
        paymentcode: 'pay_I3j4K5l6M7n8O9',
        id: '17',
        time: '17 Hr ago',
        isDebit: true,
        date: '2023-02-20',
        amount: 40000.0),
    const PaymentModel(
        payment: 42000.0,
        paymentcode: 'pay_P0q1R2s3T4u5V6',
        id: '18',
        time: '18 Hr ago',
        isDebit: false,
        date: '2023-02-20',
        amount: 42000.0),
    const PaymentModel(
        payment: 44000.0,
        paymentcode: 'pay_W7x8Y9z0A1b2C3',
        id: '19',
        time: '19 Hr ago',
        isDebit: true,
        date: '2023-02-20',
        amount: 44000.0),
    const PaymentModel(
        payment: 46000.0,
        paymentcode: 'pay_D4e5F6g7H8i9J0',
        id: '20',
        time: '20 Hr ago',
        isDebit: false,
        date: '2023-02-20',
        amount: 46000.0),
  ];

  @override
  List<Object?> get props => [
        payment,
        paymentcode,
        id,
        time,
        isDebit,
        date,
        amount,
      ];
}
