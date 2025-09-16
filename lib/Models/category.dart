class Category {
  String coverImage;
  String name;
  int noOfCourses;

  Category({
    required this.name,
    required this.noOfCourses,
    required this.coverImage,
  });
}

List<Category> categoryList = [
  Category(
    name: "App Development",
    noOfCourses: 55,
    coverImage: "assets/appdevelopment.jpg",
  ),
  Category(
    name: "Accounting",
    noOfCourses: 20,
    coverImage: "assets/accounting.jpg",
  ),
  Category(
    name: "Photography",
    noOfCourses: 16,
    coverImage: "assets/photography.jpg",
  ),
  Category(
    name: "Product Design",
    noOfCourses: 55,
    coverImage: "assets/productdesign.jpg",
  ),
  Category(
    name: "Web Development",
    noOfCourses: 10,
    coverImage: "assets/webdevelopment.jpg",
  ),
  Category(
    name: "Marketing",
    noOfCourses: 18,
    coverImage: "assets/marketing.jpg",
  ),

];
