import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../../core/utils/color_utils.dart';

class AmountInputField extends StatelessWidget {
  final TextEditingController controller;
  final String? Function(String?)? validator;
  final String currency;

  const AmountInputField({
    super.key,
    required this.controller,
    this.validator,
    this.currency = '₹',
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: ColorUtils.withOpacity(Theme.of(context).primaryColor, 0.1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: ColorUtils.withOpacity(Theme.of(context).primaryColor, 0.2),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Amount',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Theme.of(context).primaryColor,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),

          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                currency,
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  color: Theme.of(context).primaryColor,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(width: 8),

              Expanded(
                child: TextFormField(
                  controller: controller,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(
                      RegExp(r'^\d+\.?\d{0,2}'),
                    ),
                  ],
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    color: Theme.of(context).primaryColor,
                    fontWeight: FontWeight.bold,
                  ),
                  decoration: InputDecoration(
                    hintText: '0.00',
                    hintStyle: Theme.of(context).textTheme.headlineMedium
                        ?.copyWith(
                          color: ColorUtils.withOpacity(
                            Theme.of(context).primaryColor,
                            0.3,
                          ),
                          fontWeight: FontWeight.bold,
                        ),
                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    errorBorder: InputBorder.none,
                    focusedErrorBorder: InputBorder.none,
                    contentPadding: EdgeInsets.zero,
                  ),
                  validator: validator,
                  autofocus: true,
                ),
              ),
            ],
          ),

          const SizedBox(height: 8),

          // Quick Amount Buttons
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [100, 500, 1000, 2000, 5000].map((amount) {
              return GestureDetector(
                onTap: () {
                  controller.text = amount.toString();
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: ColorUtils.withOpacity(
                        Theme.of(context).primaryColor,
                        0.3,
                      ),
                    ),
                  ),
                  child: Text(
                    '+$currency$amount',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: Theme.of(context).primaryColor,
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}
