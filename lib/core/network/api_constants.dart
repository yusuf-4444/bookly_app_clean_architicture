class ApiConstants {
  static const String baseUrl = "https://www.googleapis.com/books/v1/";

  static const String featuredBooks =
      "volumes?Filtering=free_ebooks&q=programming";
  static const String newestBooks =
      "volumes?Filtering=free_ebooks&Sorting=newest&q=programming";
}
