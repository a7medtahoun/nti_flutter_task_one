import 'package:flutter/material.dart';
import 'package:nti_project/home/model/app_content.dart';
import 'package:nti_project/home/widgets/content_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    List<AppContent> appContents = [
      AppContent(
        title: 'التكنولوجيا',
        imageUrl: 'assets/images/التكنولوجيا.jpg',
      ),
      AppContent(title: 'الاقتصاد', imageUrl: 'assets/images/الاقتصاد.jpg'),
      AppContent(title: 'الرياضة', imageUrl: 'assets/images/الرياضة.jpg'),
      AppContent(title: 'السياحة', imageUrl: 'assets/images/السياحة.jpg'),
      AppContent(title: 'السيارات', imageUrl: 'assets/images/السيارات.jpg'),
      AppContent(title: 'السياسه', imageUrl: 'assets/images/السياسة.jpg'),
      AppContent(title: 'الصحة', imageUrl: 'assets/images/الصحة.png'),
      AppContent(title: 'الطهي', imageUrl: 'assets/images/الطهى.jpg'),
      AppContent(title: 'المعرفة', imageUrl: 'assets/images/المعرفة.jpg'),
      AppContent(title: 'حواء', imageUrl: 'assets/images/حواء.jpg'),
    ];
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Padding(
          padding: const EdgeInsets.all(4.0),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(child: Container(height: 50, color: Colors.blue)),
                  Expanded(child: Container(height: 50, color: Colors.red)),
                ],
              ),
              SizedBox(height: 4),
              Expanded(
                child: GridView.builder(
                 gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisSpacing: 5,
                    mainAxisSpacing: 5,
                    crossAxisCount: 2,
                  ),
                  itemCount: appContents.length,

                  itemBuilder: (_, index) {
                    AppContent box = appContents[index];
                    return ContentWidget(
                      title: box.title,
                      imageUrl: box.imageUrl,
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
