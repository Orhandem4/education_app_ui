import 'package:education_app_ui/Models/course.dart';
import 'package:education_app_ui/Models/lesson.dart';
import 'package:education_app_ui/Utils/color.dart';
import 'package:education_app_ui/widgets/custom_icon_button.dart';
import 'package:education_app_ui/widgets/list_of_lesson.dart';
import 'package:education_app_ui/widgets/my_video_player.dart';
import 'package:flutter/material.dart';

class CourseDetailScreen extends StatefulWidget {
  final Course course;
  const CourseDetailScreen({super.key, required this.course});

  @override
  State<CourseDetailScreen> createState() => _CourseDetailScreenState();
}

class _CourseDetailScreenState extends State<CourseDetailScreen> {
  int selectedIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 202, 233, 255),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsetsGeometry.symmetric(horizontal: 20, vertical: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CustomIconButton(
                    height: 40,
                    width: 40,
                    child: Icon(Icons.arrow_back),
                    onTap: () => Navigator.pop(context),
                  ),
                  const Spacer(),
                  const Text(
                    "Flutter",
                    style: TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.w600,
                      color: Colors.black,
                    ),
                  ),
                  const Spacer(),
                ],
              ),
              const SizedBox(height: 25),
              const MyVideoPlayer(),
              const SizedBox(height: 15),
              Text(
                widget.course.name,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text(
                "Author ${widget.course.author}",
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Row(
                children: [
                  Icon(Icons.star_border_outlined, color: Colors.black45),
                  Text(
                    "4.8",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: Colors.black45,
                    ),
                  ),
                  Spacer(),
                  Text(
                    "72 Hours",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: Colors.black45,
                    ),
                  ),
                  Spacer(),
                  Text(
                    "\$50",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: primaryColor1,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 15),
              MyTabView(
                changeTab: (int index) {
                  setState(() {
                    selectedIndex = index;
                  });
                },
                index: selectedIndex,
              ),
              selectedIndex == 0 ? PlayList() : Description(),
            ],
          ),
        ),
      ),
      bottomSheet: BottomSheet(
        backgroundColor: Colors.white,
        onClosing: () {},
        builder: (context) {
          return SizedBox(
            height: 80,
            child: Padding(
              padding: EdgeInsetsGeometry.symmetric(horizontal: 30),
              child: Row(
                children: [
                  CustomIconButton(
                    height: 45,
                    width: 45,
                    onTap: () {},
                    child: Icon(Icons.favorite,color: Colors.pink,size: 30,),
                  ),
                  const SizedBox(width: 20),
                  Expanded(
                    child: CustomIconButton(
                      height: 45,
                      color: primaryColor1,
                      width: 45,
                      onTap: () {},
                      child: Text(
                        "Enroll Now",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class PlayList extends StatelessWidget {
  const PlayList({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ListView.separated(
        itemCount: lessonList.length,
        itemBuilder: (context, index) {
          return ListOfLesson(lesson: lessonList[index]);
        },
        separatorBuilder: (_, __) {
          return const SizedBox(height: 20);
        },
        padding: EdgeInsets.only(top: 20, bottom: 40),
        shrinkWrap: true,
      ),
    );
  }
}

class Description extends StatelessWidget {
  const Description({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsGeometry.only(top: 20),
      child: Text(
        "Flutter is an open source framework for building beautiful, natively compiled, multi-platform applications from a single codebase.",
      ),
    );
  }
}

class MyTabView extends StatefulWidget {
  final Function(int) changeTab;
  final int index;
  const MyTabView({super.key, required this.changeTab, required this.index});

  @override
  State<MyTabView> createState() => _MyTabViewState();
}

class _MyTabViewState extends State<MyTabView> {
  final List<String> myList = ['Playlist (22)', 'Description'];

  Widget buildTags(int index) {
    return GestureDetector(
      onTap: () {
        widget.changeTab(index);
      },
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: MediaQuery.of(context).size.width * 0.08,
          vertical: 15,
        ),
        decoration: BoxDecoration(
          color: widget.index == index ? primaryColor1 : null,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Text(
          myList[index],
          style: TextStyle(
            color: widget.index != index ? Colors.black : Colors.white,
            fontWeight: widget.index == index
                ? FontWeight.bold
                : FontWeight.normal,
            fontSize: 16,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(10),
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Colors.white,
      ),
      child: Row(
        children: myList
            .asMap()
            .entries
            .map((MapEntry map) => buildTags(map.key))
            .toList(),
      ),
    );
  }
}
