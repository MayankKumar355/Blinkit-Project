class AppConfig {

  //computer
 //static const String baseUrl = "http://127.0.0.1:3000";

  //mobile
 static const String baseUrl = "http://192.168.1.29:3000";

  static const String loginEndpoint = "$baseUrl/api/users/login";
  static const String productsEndpoint = "$baseUrl/products/home";
  static const String headerEndpoint= "$baseUrl/api/users/profile";
  static const String headerLocationEndpoint= "$baseUrl/api/users/location";
  static const String headerEstimateEndpoint= "$baseUrl/api/users/estimate";
  static const String searchEndpoint= "$baseUrl/api/v1/search/suggestions";
  static const String searchProductEndpoint= "$baseUrl/api/v1/search/products/search";
  static const String promotionEndpoint= "$baseUrl/api/v1/promotions/banners";
  static const String categoryHomeEndpoint ="$baseUrl/api/v1/categories/all";
  static const String productGellAllEndpoint ="$baseUrl/api/v1/products/all";
  static const String productCreateEndpoint ="$baseUrl/api/v1/products/create";
  static const String BestSellerEndpoint = "$baseUrl/api/v1/products/bestsellers";
  static const String groceryEndpoint = "$baseUrl/api/v1/grocery/all";
  static const String printEndpoint = "$baseUrl/api/v1/print/upload?document";
  static const String OtpRequestEndpoint = "$baseUrl/api/v1/request-otp";
  static const String OtpVerifyEndpoint = "$baseUrl/api/v1/verify-otp";
  static const String AiAgentEndpoint = "$baseUrl/api/v1/ai-agent";
}