// Online Shopping Cart System in Dart
// Demonstrates: anonymous, higher-order, and recursive functions.

void main() {
  // Initial shopping cart (item name: price)
  Map<String, double> cart = {
    "T-shirt": 25.0,
    "Socks": 5.0,
    "Shoes": 60.0,
    "Watch": 8.5,
    "Backpack": 40.0,
  };

  print("🛍️ Original Cart: $cart");

  // Step 1: Filter Items (remove items below $10 using anonymous function)
  cart.removeWhere((key, value) => value < 10);
  print("\n After Filtering (< \$10 removed): $cart");

  // Step 2: Apply Discount (using a higher-order function)
  Map<String, double> applyDiscount(
      Map<String, double> items, double Function(double) discountFunction) {
    var discountedItems = <String, double>{};
    items.forEach((key, value) {
      discountedItems[key] = discountFunction(value);
    });
    return discountedItems;
  }

  cart = applyDiscount(cart, (price) => price * 0.9);
  print("\n After 10% Discount: $cart");

  // Step 3: Calculate Total (with optional tax)
  double calculateTotal(Map<String, double> items, {double taxRate = 0.05}) {
    double subtotal = items.values.reduce((a, b) => a + b);
    double total = subtotal + (subtotal * taxRate);
    return total;
  }

  double totalWithTax = calculateTotal(cart);
  print("\n🧾 Total with 5% Tax: \$${totalWithTax.toStringAsFixed(2)}");

  // Step 4: Factorial Discount (recursive function)
  int factorial(int n) => (n <= 1) ? 1 : n * factorial(n - 1);

  int itemCount = cart.length;
  int factorialValue = factorial(itemCount);
  double factorialDiscount = (factorialValue % 10) / 100; // Small extra discount
  double finalPrice = totalWithTax * (1 - factorialDiscount);

  print("\n Factorial-based Discount (${(factorialDiscount * 100).toStringAsFixed(1)}%): "
      "-\$${(totalWithTax * factorialDiscount).toStringAsFixed(2)}");

  // Step 5: Display Final Price
  print("\n🛒 Final Price after all calculations: \$${finalPrice.toStringAsFixed(2)}");
}
