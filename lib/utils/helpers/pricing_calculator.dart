class SwiftPricningCalculator {
  /// -- Calculate Price based on the tax and shipping
  static double calculateTotalPrice(double productPrice, String location) {
    double taxRate = getTaxRateForLocation(location);
    double taxAmount = productPrice * taxRate;

    double shippingCost = getShippingCost(location);

    double totalprice = productPrice + taxAmount + shippingCost;
    return totalprice;
  }

  /// --- Calculate shipping cost
  static String calculatedShippingCost(double productPrice, String location) {
    double shippingCost = getShippingCost(location);
    return shippingCost.toStringAsFixed(2);
  }

  /// --- Calculate Tax
  static String calculateTax(double productPrice, String location) {
    double taxRate = getTaxRateForLocation(location);
    double taxAmount = productPrice * taxRate;
    return taxAmount.toStringAsFixed(2);
  }

  static double getTaxRateForLocation(String location) {
    //Lookup tax rate for location from tax rate database or API
    // Return the tax rate
    return 0.10;
  }

  static double getShippingCost(String location) {
    //Lookup shipping cost for location from shipping cost database or API
    // Return the shipping cost
    return 5.0;
  }

  ///--- Sum all cart valus and return total amount
  /// static double calculateCartTotal(CartModek cart) {
  /// return cart.items.map((e) => e.price).fols(0,previousPrice,currentPrice) => previousPrice + (currentPrice ?? 0));
  /// }
}
