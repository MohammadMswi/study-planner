
import 'package:flutter/material.dart';
import 'subject.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {

  // Application colors
  final Color navy = const Color(0xFF292957);
  final Color orange = const Color(0xFFF5A623);
  final Color background = const Color(0xFFF4F4F8);

  int currentPage = 0;

  // Text controllers
  TextEditingController nameController = TextEditingController();
  TextEditingController daysController = TextEditingController();

  // Current subject
  Subject currentSubject = Subject('', 4, 0);

  // Subjects list
  List<Subject> subjects = [];

  // Settings
  int hoursPerDay = 4;
  bool weekends = false;

  String message = '';

  @override
  void initState() {
    super.initState();

    currentSubject.selectedDifficulty = 'Hard';
    currentSubject.selectedConfidence = 'Weak';

    daysController.text = '4';
  }

  // Convert difficulty into a numerical value
  int getDifficultyValue(String? difficulty) {
    if (difficulty == 'Easy') {
      return 1;
    }
    else if (difficulty == 'Medium') {
      return 2;
    }
    else {
      return 3;
    }
  }

  // Convert confidence into a numerical value
  int getConfidenceValue(String? confidence) {
    if (confidence == 'Weak') {
      return 1;
    }
    else if (confidence == 'Intermediate') {
      return 3;
    }
    else {
      return 5;
    }
  }

  // Calculate subject weight
  double calculateWeight(Subject subject) {
    int difficulty = getDifficultyValue(subject.selectedDifficulty);
    int confidence = getConfidenceValue(subject.selectedConfidence);

    return difficulty * (6 - confidence) / subject.DaysUntilExam;
  }

  // Add subject
  void addSubject() {
    String name = nameController.text.trim();
    int? days = int.tryParse(daysController.text);

    if (name.isEmpty || days == null || days <= 0) {
      setState(() {
        message = 'Please enter valid information';
      });
    }
    else if (subjects.length >= 2) {
      setState(() {
        message = 'Maximum of 2 subjects';
      });
    }
    else {
      bool found = false;

      for (var e in subjects) {
        if (e.SubjectName.toLowerCase() == name.toLowerCase()) {
          found = true;
        }
      }

      if (found) {
        setState(() {
          message = 'Subject already added';
        });
      }
      else {
        Subject newSubject = Subject(name, days, 0);

        newSubject.selectedDifficulty =
            currentSubject.selectedDifficulty;

        newSubject.selectedConfidence =
            currentSubject.selectedConfidence;

        setState(() {
          subjects.add(newSubject);

          message = '$name added successfully';

          nameController.clear();
          daysController.text = '4';

          currentSubject.selectedDifficulty = 'Hard';
          currentSubject.selectedConfidence = 'Weak';
        });
      }
    }
  }

  // Reset subjects
  void reset() {
    setState(() {
      subjects.clear();
      message = '';
    });
  }

  // Change page
  void changePage(int page) {
    setState(() {
      currentPage = page;
    });
  }

  // Input decoration
  InputDecoration fieldDecoration(String hint) {
    return InputDecoration(
      hintText: hint,
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 14,
        vertical: 14,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Color(0xFF888899)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: navy, width: 1.5),
      ),
    );
  }

  // Field title
  Widget fieldLabel(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 7),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 14,
          color: Colors.grey,
        ),
      ),
    );
  }

  @override
  void dispose() {
    nameController.dispose();
    daysController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,

      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 440),

            child: Container(
              width: double.infinity,
              height: double.infinity,
              margin: const EdgeInsets.all(16),
              padding: const EdgeInsets.all(20),

              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(25),
                border: Border.all(
                  color: const Color(0xFF888899),
                ),
              ),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  // Application title
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Study Planner',
                        style: TextStyle(
                          fontSize: 23,
                          fontWeight: FontWeight.bold,
                          color: navy,
                        ),
                      ),

                      IconButton(
                        onPressed: reset,
                        icon: Icon(Icons.restore, color: navy),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  // Page title
                  Text(
                    currentPage == 0
                        ? 'Add Subject'
                        : currentPage == 1
                        ? 'Settings'
                        : 'Daily Plan',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: navy,
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Display current page
                  Expanded(
                    child: currentPage == 0
                        ? addSubjectPage()
                        : currentPage == 1
                        ? settingsPage()
                        : dailyPlanPage(),
                  ),

                  const Divider(),

                  // Bottom navigation
                  bottomNavigation(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  // Page 1: Add Subject
  Widget addSubjectPage() {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          fieldLabel('Subject name'),

          TextField(
            controller: nameController,
            decoration: fieldDecoration('Enter subject name'),
          ),

          const SizedBox(height: 18),

          fieldLabel('Days until exam'),

          TextField(
            controller: daysController,
            keyboardType: TextInputType.number,
            decoration: fieldDecoration('Enter number of days'),
          ),

          const SizedBox(height: 18),

          fieldLabel('Difficulty'),

          Row(
            children: currentSubject.Difficulty.map((e) {
              return Expanded(
                child: Row(
                  children: [
                    Radio<String>(
                      value: e,
                      groupValue: currentSubject.selectedDifficulty,
                      activeColor: navy,

                      onChanged: (value) {
                        setState(() {
                          currentSubject.selectedDifficulty = value;
                        });
                      },
                    ),

                    Flexible(
                      child: Text(
                        e,
                        style: const TextStyle(fontSize: 12),
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),

          const SizedBox(height: 12),

          fieldLabel('Confidence'),

          DropdownButtonFormField<String>(
            value: currentSubject.selectedConfidence,
            decoration: fieldDecoration('Select confidence'),

            items: currentSubject.Confidence.map((e) {
              return DropdownMenuItem<String>(
                value: e,
                child: Text(e),
              );
            }).toList(),

            onChanged: (value) {
              setState(() {
                currentSubject.selectedConfidence = value;
              });
            },
          ),

          const SizedBox(height: 22),

          // Add button
          SizedBox(
            width: double.infinity,
            height: 45,

            child: ElevatedButton.icon(
              onPressed: addSubject,
              icon: Icon(Icons.add, color: navy),

              label: Text(
                'Add Subject',
                style: TextStyle(
                  color: navy,
                  fontWeight: FontWeight.bold,
                ),
              ),

              style: ElevatedButton.styleFrom(
                backgroundColor: orange,
                elevation: 0,

                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),

          const SizedBox(height: 12),

          Center(
            child: Text(
              message,
              style: TextStyle(
                color: message.contains('successfully')
                    ? Colors.green
                    : Colors.red,
                fontSize: 13,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Page 2: Settings
  Widget settingsPage() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        fieldLabel('Hours per day'),

        DropdownButtonFormField<int>(
          value: hoursPerDay,
          decoration: fieldDecoration('Select hours'),

          items: [1, 2, 3, 4, 5, 6, 8].map((e) {
            return DropdownMenuItem<int>(
              value: e,
              child: Text('$e hours'),
            );
          }).toList(),

          onChanged: (value) {
            setState(() {
              hoursPerDay = value!;
            });
          },
        ),

        const SizedBox(height: 20),

        fieldLabel('Weekends'),

        Row(
          children: [
            Checkbox(
              value: weekends,
              activeColor: navy,

              onChanged: (value) {
                setState(() {
                  weekends = value!;
                });
              },
            ),

            const Text('Include weekends'),
          ],
        ),
      ],
    );
  }

  // Page 3: Daily Plan
  Widget dailyPlanPage() {

    double totalWeight = 0;

    for (var e in subjects) {
      totalWeight += calculateWeight(e);
    }

    return Column(
      children: [

        Expanded(
          child: subjects.isEmpty
              ? const Center(
            child: Text('No subjects added yet'),
          )
              : ListView.builder(
            itemCount: subjects.length,

            itemBuilder: (context, index) {
              Subject subject = subjects[index];

              double hours = totalWeight == 0
                  ? 0
                  : calculateWeight(subject) /
                  totalWeight *
                  hoursPerDay;

              return Card(
                color: const Color(0xFFF5F5F7),
                elevation: 0,

                margin: const EdgeInsets.only(bottom: 10),

                child: ListTile(
                  title: Text(
                    subject.SubjectName,
                    style: TextStyle(
                      color: navy,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  subtitle: Text(
                    'Exam in ${subject.DaysUntilExam} days',
                  ),

                  trailing: Text(
                    '${hours.toStringAsFixed(2)} h',
                    style: TextStyle(
                      color: navy,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              );
            },
          ),
        ),

        const SizedBox(height: 15),

        Align(
          alignment: Alignment.centerRight,

          child: Text(
            'Total: $hoursPerDay h per day',
            style: TextStyle(
              color: navy,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),

        const SizedBox(height: 8),

        Align(
          alignment: Alignment.centerRight,

          child: Text(
            weekends ? 'Includes weekends' : 'Weekdays only',
            style: const TextStyle(
              color: Colors.grey,
              fontSize: 12,
            ),
          ),
        ),
      ],
    );
  }

  // Bottom navigation
  Widget bottomNavigation() {
    return Row(
      children: [
        navigationItem(0, 'Add Subject', Icons.looks_one),
        navigationItem(1, 'Settings', Icons.looks_two),
        navigationItem(2, 'Daily Plan', Icons.looks_3),
      ],
    );
  }

  // Navigation item
  Widget navigationItem(int page, String label, IconData icon) {
    bool selected = currentPage == page;

    return Expanded(
      child: InkWell(
        onTap: () {
          changePage(page);
        },

        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [

            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 13,
                vertical: 5,
              ),

              decoration: BoxDecoration(
                color: selected
                    ? const Color(0xFFFFE9BD)
                    : Colors.transparent,

                borderRadius: BorderRadius.circular(20),
              ),

              child: Icon(
                icon,
                color: selected ? navy : Colors.grey,
                size: 22,
              ),
            ),

            const SizedBox(height: 4),

            Text(
              label,
              style: TextStyle(
                fontSize: 11,
                color: selected ? navy : Colors.grey,
                fontWeight: selected
                    ? FontWeight.bold
                    : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
