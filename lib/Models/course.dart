class Course {
  double completedPercentage;
  String author;
  String name;
  String image;
  String categoryName;

  Course({
    required this.completedPercentage,
    required this.author,
    required this.name,
    required this.image,
    required this.categoryName,
  });
}

List<Course> courses = [
  Course(
    completedPercentage: 0.8,
    author: "Orhan Demir",
    name: "Flutter Developer Course",
    image: "https://docs.flutter.dev/assets/images/flutter-logo-sharing.png",
    categoryName: "App Development",
  ),
  Course(
    completedPercentage: 0.2,
    author: "Orhan Demir",
    name: "Dart Programming Fundamentals",
    image: "https://upload.wikimedia.org/wikipedia/commons/7/7e/Dart-logo.png",
    categoryName: "App Development",
  ),
  Course(
    completedPercentage: 0.5,
    author: "Orhan Demir",
    name: "E-Commerce App Development Course",
    image: "https://www.the-future-of-commerce.com/wp-content/uploads/2020/01/what-is-e-commerce-SOCIAL.jpg",
    categoryName: "App Development",
  ),
  Course(
    completedPercentage: 0.1,
    author: "Orhan Demir",
    name: "Phython Programming",
    image: "https://upload.wikimedia.org/wikipedia/commons/thumb/c/c3/Python-logo-notext.svg/1200px-Python-logo-notext.svg.png",
    categoryName: "App Development",
  ),
  Course(
    completedPercentage: 1,
    author: "Orhan Demir",
    name: "AI and Machine Learning",
    image: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQWtFWKiN5g4PbWsLlV-vTu_hBRAXNkrHVknQ&s",
    categoryName: "App Development",
  ),
  Course(
    completedPercentage: 0.4,
    author: "Orhan Demir",
    name: "Accounting - The complete guide",
    image: "https://osome.com/strapi-cdn/full-uk-accounting-guide-intro-mobile-3884a21c1a.jpg",
    categoryName: "Accounting",
  ),
];
