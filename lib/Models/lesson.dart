class Lesson {
  String name;
  String duration;
  bool isPlaying;
  bool isCompleted;

  Lesson({
    required this.name,
    required this.duration,
    required this.isPlaying,
    required this.isCompleted,
  });
}

List<Lesson> lessonList = [
  Lesson(
    name: "Why you need to learn Flutter ?",
    duration: "11 min 20 sec",
    isPlaying: true,
    isCompleted: true,
  ),
  Lesson(
    name: "Basic of concepts of Flutter",
    duration: "10 min 11 sec",
    isPlaying: false,
    isCompleted: false,
  ),
  Lesson(
    name: "Roadmap of learning",
    duration: "7 min",
    isPlaying: false,
    isCompleted: false,
  ),
  Lesson(
    name: "Introduction to Flutter Widgets ?",
    duration: "5",
    isPlaying: false,
    isCompleted: false,
  ),
  Lesson(
    name: "What are Stateless & Statefull Widgets ?",
    duration: "8 min",
    isPlaying: false,
    isCompleted: false,
  ),
  Lesson(
    name: "What is StateManagement ?",
    duration: "6 min",
    isPlaying: false,
    isCompleted: false,
  ),
];
