import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../../../../viewmodels/total_balance/total_balance_provider.dart';

class TotalAmountCard extends StatefulWidget {
  final TextEditingController controller;
  const TotalAmountCard({super.key, required this.controller});

  @override
  State<TotalAmountCard> createState() => _TotalAmountCardState();
}

class _TotalAmountCardState extends State<TotalAmountCard> {
  double _lastValidAmount = 0.0;

  final List<TextInputFormatter> _decimalInputFormatters = [
    FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d{0,2}')),
  ];

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final balance = context.watch<TotalBalanceViewModel>().balance;
    final balanceStr = balance.toStringAsFixed(2);
    if (widget.controller.text != balanceStr) {
      widget.controller.text = balanceStr;
      _lastValidAmount = balance;
    }
  }

  @override
  void initState() {
    super.initState();
    widget.controller.addListener(_validateAmount);
  }

  void _validateAmount() {
    final balance = context.read<TotalBalanceViewModel>().balance;
    final input = widget.controller.text;

    final parsed = double.tryParse(input);
    if (parsed == null) {
      widget.controller.text = _lastValidAmount.toStringAsFixed(2);
      return;
    }

    if (parsed <= balance) {
      _lastValidAmount = parsed;
    } else {
      widget.controller.text = _lastValidAmount.toStringAsFixed(2);
      widget.controller.selection = TextSelection.fromPosition(
        TextPosition(offset: widget.controller.text.length),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isLoading = context.watch<TotalBalanceViewModel>().isLoading;
    final error = context.watch<TotalBalanceViewModel>().error;

    if (isLoading) {
      return const Center(child: CircularProgressIndicator());
    } else if (error != null) {
      return Center(child: Text('Error: $error'));
    }

    return Container(
      width: 0.9.sw,
      padding: EdgeInsets.symmetric(horizontal: 26.w, vertical: 26.h),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8.r),
        color: const Color(0xffFF8F8F8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            "Amount (USD)",
            style: TextStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.w500,
              color: const Color(0xff4A4C56),
            ),
          ),
          SizedBox(height: 8.h),
          Center(
            child: TextField(
              controller: widget.controller,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              inputFormatters: _decimalInputFormatters,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 32.sp,
                fontWeight: FontWeight.w600,
                color: const Color(0xff299C46),
              ),
              decoration: const InputDecoration(
                border: InputBorder.none,
                isDense: true,
                contentPadding: EdgeInsets.zero,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    widget.controller.removeListener(_validateAmount);
    super.dispose();
  }
}
