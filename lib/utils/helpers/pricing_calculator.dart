class kPricingCalculater{
  static double calculateTotalPrice(double productPrice , String location){
    double taxRate = getTaxRate(location) ;
    double taxAmount = productPrice * taxRate ;

    double shippingCost = getShippingCost(location) ;
    double totalPrice = productPrice + taxAmount + shippingCost ;
    return totalPrice ;
  }



  static double getShippingCost(String location) {
    return 5 ;
  }

  static double getTaxRate(String location) {
    return .10 ;
  }
}