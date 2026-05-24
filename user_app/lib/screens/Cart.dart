import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:user_app/Controller/Cart_Controller.dart';
import 'package:user_app/Controller/Payment_Controller.dart';

/// Main cart page with checkout functionality
class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    final CartController cartController = Get.find<CartController>();
    final PaymentSheetController paymentController = Get.put(
      PaymentSheetController(),
    );

    const Color wineRed = Color(0xFF640D14);
    const Color charcoal = Color(0xFF2D2D2D);
    const Color creamBg = Color(0xFFfffaed);

    return Scaffold(
      backgroundColor: creamBg,
      appBar: AppBar(
        title: const Text(
          "MY CART",
          style: TextStyle(color: charcoal, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Obx(() {
        if (cartController.cartItems.isEmpty) {
          return const Center(child: Text("Your cart is empty"));
        }

        return Stack(
          children: [
            ListView.builder(
              padding: const EdgeInsets.fromLTRB(15, 10, 15, 340),
              itemCount: cartController.cartItems.length,
              itemBuilder: (context, index) {
                var item = cartController.cartItems[index];
                return _buildCartItem(item, index, cartController, wineRed);
              },
            ),
            Positioned(
              bottom: 100,
              left: 20,
              right: 20,
              child: _buildCheckoutSummary(
                cartController,
                paymentController,
                wineRed,
              ),
            ),
          ],
        );
      }),
    );
  }

  /// Build individual cart item widget
  Widget _buildCartItem(item, index, cartController, wineRed) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 10),
        ],
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.network(
              item.image,
              width: 55,
              height: 65,
              fit: BoxFit.contain,
              errorBuilder: (context, error, stack) => Icon(Icons.image),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.name,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                  maxLines: 1,
                ),
                Text(
                  "\$${item.price.toStringAsFixed(2)}",
                  style: TextStyle(color: wineRed, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
          Row(
            children: [
              _smallActionBtn(
                Icons.remove,
                () => cartController.updateQuantity(index, false),
              ),
              Text(
                "${item.quantity}",
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              _smallActionBtn(
                Icons.add,
                () => cartController.updateQuantity(index, true),
              ),
            ],
          ),
          IconButton(
            icon: const Icon(
              Icons.delete_outline,
              color: Colors.redAccent,
              size: 20,
            ),
            onPressed: () => cartController.removeItem(index),
          ),
        ],
      ),
    );
  }

  /// Build checkout summary section
  Widget _buildCheckoutSummary(
    CartController cartController,
    PaymentSheetController paymentController,
    Color wineRed,
  ) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 20),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _summaryRow(
            "Subtotal",
            "\$${cartController.totalPrice.toStringAsFixed(2)}",
            Colors.grey,
          ),
          const SizedBox(height: 5),
          _summaryRow(
            "Delivery Fee",
            "\$${paymentController.deliveryFee.toStringAsFixed(2)}",
            Colors.grey,
          ),
          const SizedBox(height: 5),
          Obx(
            () => paymentController.discountAmount.value > 0
                ? _summaryRow(
                    "Discount",
                    "-\$${paymentController.discountAmount.value.toStringAsFixed(2)}",
                    Colors.green,
                  )
                : const SizedBox.shrink(),
          ),
          const Divider(height: 20),
          Obx(() {
            double finalTotal =
                cartController.totalPrice +
                paymentController.deliveryFee -
                paymentController.discountAmount.value;
            return _summaryRow(
              "Total",
              "\$${finalTotal.toStringAsFixed(2)}",
              wineRed,
              isBold: true,
            );
          }),
          const SizedBox(height: 15),
          SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: wineRed,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
              onPressed: () => _openPaymentSheet(
                Get.context!,
                paymentController,
                wineRed,
                cartController.totalPrice,
                cartController,
              ),
              child: const Text(
                "CHECKOUT NOW",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Open payment bottom sheet
  void _openPaymentSheet(
    BuildContext context,
    PaymentSheetController paymentController,
    Color wineRed,
    double subtotal,
    CartController cartController,
  ) {
    Get.bottomSheet(
      isScrollControlled: true,
      Obx(
        () => Container(
          padding: EdgeInsets.only(
            left: 25,
            right: 25,
            top: 20,
            bottom: MediaQuery.of(context).viewInsets.bottom + 25,
          ),
          decoration: const BoxDecoration(
            color: Color(0xFFfffaed),
            borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Delivery & Payment",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 20),

                // Coupon Code UI
                Row(
                  children: [
                    Expanded(
                      child: _buildInput(
                        "Coupon Code ",
                        paymentController.couponController,
                        Icons.local_offer,
                        wineRed,
                      ),
                    ),
                    const SizedBox(width: 10),
                    TextButton(
                      onPressed: () => paymentController.applyCoupon(subtotal),
                      child: const Text(
                        "Apply",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.blue,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 15),

                _buildInput(
                  "Location Address",
                  paymentController.locationController,
                  Icons.map_outlined,
                  wineRed,
                ),
                const SizedBox(height: 10),
                _buildInput(
                  "Phone Number",
                  paymentController.phoneController,
                  Icons.phone,
                  wineRed,
                  isNumber: true,
                ),
                const SizedBox(height: 20),

                Wrap(
                  spacing: 10,
                  children: ["Cash", "Visa", "Master"].map((method) {
                    bool isSelected =
                        paymentController.selectedMethod.value == method;
                    return ChoiceChip(
                      label: Text(method),
                      selected: isSelected,
                      selectedColor: wineRed,
                      showCheckmark: false,
                      labelStyle: TextStyle(
                        color: isSelected ? Colors.white : Colors.black,
                      ),
                      onSelected: (_) =>
                          paymentController.selectedMethod.value = method,
                    );
                  }).toList(),
                ),

                // Card information fields (conditional)
                if (paymentController.needsCardInfo) ...[
                  const SizedBox(height: 15),
                  _buildInput(
                    "Card Number",
                    paymentController.cardNumberController,
                    Icons.credit_card,
                    wineRed,
                    isNumber: true,
                    isCard: true,
                  ),
                  const SizedBox(height: 10),
                  _buildInput(
                    "CVV",
                    paymentController.cvvController,
                    Icons.lock_outline,
                    wineRed,
                    isNumber: true,
                    isObscure: true,
                  ),
                ],

                const SizedBox(height: 15),
                // Payment breakdown
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    children: [
                      _summaryRow(
                        "Subtotal",
                        "\$${subtotal.toStringAsFixed(2)}",
                        wineRed,
                      ),
                      _summaryRow(
                        "Delivery Fee",
                        "\$${paymentController.deliveryFee.toStringAsFixed(2)}",
                        wineRed,
                      ),
                      if (paymentController.discountAmount.value > 0)
                        _summaryRow(
                          "Discount",
                          "-\$${paymentController.discountAmount.value.toStringAsFixed(2)}",
                          Colors.green,
                        ),
                      const Divider(),
                      _summaryRow(
                        "Total",
                        "\$${(subtotal + paymentController.deliveryFee - paymentController.discountAmount.value).toStringAsFixed(2)}",
                        wineRed,
                        isBold: true,
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 15),
                // Terms & Conditions checkbox
                Row(
                  children: [
                    Checkbox(
                      activeColor: wineRed,
                      value: paymentController.agreeToTerms.value,
                      onChanged: (val) =>
                          paymentController.agreeToTerms.value = val!,
                    ),
                    const Expanded(
                      child: Text(
                        "I agree to the Terms & Conditions",
                        style: TextStyle(fontSize: 12, color: Colors.grey),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),
                // Proceed button
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: wineRed,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                    onPressed: () => paymentController.processOrder(
                      subtotal: cartController.totalPrice,
                      cartItems: cartController.cartItems,
                    ),
                    child: const Text(
                      "PROCEED TO BUY",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _summaryRow(
    String title,
    String value,
    Color color, {
    bool isBold = false,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: TextStyle(
            color: color,
            fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            color: color,
            fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
            fontSize: isBold ? 18 : 14,
          ),
        ),
      ],
    );
  }

  /// Build small action button (+ / -)
  Widget _smallActionBtn(IconData icon, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8),
        child: Icon(icon, size: 18),
      ),
    );
  }

  /// Build text input field
  Widget _buildInput(
    String label,
    TextEditingController ctrl,
    IconData icon,
    Color wineRed, {
    bool isNumber = false,
    bool isObscure = false,
    bool isCard = false,
  }) {
    return TextField(
      controller: ctrl,
      obscureText: isObscure,
      keyboardType: isNumber ? TextInputType.number : TextInputType.text,
      inputFormatters: isCard
          ? [
              FilteringTextInputFormatter.digitsOnly,
              LengthLimitingTextInputFormatter(16),
            ]
          : null,
      decoration: InputDecoration(
        prefixIcon: Icon(icon, color: wineRed, size: 20),
        hintText: label,
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
