import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
   HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String? selectedColor;
  //String correctColor = "red";
  final PageController _pageController = PageController();

  // هنا هنخزن كل إجابة يختارها المستخدم
  List<String?> selectedAnswers = [null, null, null];

  // الإجابات الصحيحة
  List<String> correctAnswers = ["red", "y", "z"];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("multiple choice"), centerTitle: true),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Expanded(
            child: PageView(
               controller: _pageController,
              onPageChanged: (index) {
                print("Page changed to: $index");
              },
              children: [
                customChoices(
                  context,
                  "What is your favorite color?",
                  ["red", "blue", "yellow"],
                  correctAnswers[0],
                  0
                ),customChoices(
                  context,
                  "What is your car",
                  ["x", "y", "z"],
                  correctAnswers[1],
                  1
                ),customChoices(
                  context,
                  "What is your favorite actor?",
                  ["x", "y", "z"],
                  correctAnswers[2],
                  2
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Container customChoices(BuildContext context,String title, List<String> options, String correctOption,
  int questionIndex,) {
    return Container(
          child: Column(
            children: [
              Text(title),
              SizedBox(
                height: 50,
              ),
              ...options.map((option) => RadioListTile(
                title: Text(option),
                value: option,
                groupValue: selectedAnswers[questionIndex],
                onChanged: (value) {
                  setState(() {
                    selectedAnswers[questionIndex] = value.toString();
                  });
                },
              )),
              SizedBox(
                height: 50,
              ),
              ElevatedButton(
                  onPressed: (){
                    if(selectedAnswers[questionIndex] == correctOption) {
                      ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                              content: Text("correct answer"))
                      );
                    }else{
                      ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text("false answer"))
                      );
                    }
                  },
                  child: Text("submit")
              )
            ],
          ),
        );
  }
}
