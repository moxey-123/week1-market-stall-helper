
void main() {
  // Garissa Fish Stall details
  String owner = "Ali";
  String stallName = "Garissa Fish Stall";
  String location = "Garissa";
  String phone = "Not available";

  double pricePerKg = 350;
  double discountRate = 0.10;

  print("Welcome to $stallName!");
  print("Owner: $owner");
  print("Location: $location");
  print("Price per kilogram: KES ${pricePerKg.toInt()}");
  print("==============================");

  // Display market stall card
  printStallCard(owner, stallName, location, phone);

  // Price calculation
  print("\nPRICE CALCULATION");
  double total = calculateTotal(7, pricePerKg);
  print("7 kg of fish costs: KES ${total.toInt()}");

  // Discount calculation
  print("\nDISCOUNT CALCULATION");
  double originalPrice = calculateTotal(10, pricePerKg);
  double discountedPrice =
      applyDiscount(originalPrice, discountRate);

  print("10 kg original price: KES ${originalPrice.toInt()}");
  print("10 kg discounted price: KES ${discountedPrice.toInt()}");

  // Fish price list using for loop
  print("\nFISH PRICE LIST");
  print("------------------------------");

  for (int kg = 1; kg <= 12; kg++) {
    double price = calculateTotal(kg, pricePerKg);

    if (kg >= 10) {
      price = applyDiscount(price, discountRate);
    }

    print("$kg kg = KES ${price.toInt()}");
  }

  // Today's sales
  print("\nTODAY'S SALES");
  print("------------------------------");

  int fishSold = 14;

  double originalSales = calculateTotal(fishSold, pricePerKg);
  double discountedSales =
      applyDiscount(originalSales, discountRate);

  print("Fish sold: $fishSold kg");
  print("Original total: KES ${originalSales.toInt()}");
  print("Sales after discount: KES ${discountedSales.toInt()}");
  print("Market advice: ${marketAdvice(discountedSales)}");

  // Solar panel savings using while loop
  print("\nSOLAR PANEL SAVINGS");
  print("------------------------------");

  double solarPanelCost = 12000;
  double weeklySavings = 1500;
  double totalSavings = 0;
  int weeks = 0;

  while (totalSavings < solarPanelCost) {
    totalSavings += weeklySavings;
    weeks++;
  }

  print("Solar panel cost: KES ${solarPanelCost.toInt()}");
  print("Weekly savings: KES ${weeklySavings.toInt()}");
  print("Total savings: KES ${totalSavings.toInt()}");
  print("Weeks needed: $weeks weeks");
}

// Function to display stall card
void printStallCard(
    String owner, String stall, String town, String phone) {
  print("       MARKET STALL CARD");
  print("==============================");
  print("Owner: $owner");
  print("Stall: $stall");
  print("Town: $town");
  print("Phone: $phone");
  print("==============================");
}

// Function to calculate total price
double calculateTotal(int kg, double pricePerKg) {
  return kg * pricePerKg;
}

// Function to apply discount
double applyDiscount(double price, double discountRate) {
  return price - (price * discountRate);
}

// Function to give market advice
String marketAdvice(double sales) {
  if (sales >= 3000) {
    return "Great day!";
  } else if (sales >= 1500) {
    return "Fair day.";
  } else {
    return "Slow day.";
  }
}
