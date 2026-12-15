import 'package:flutter/material.dart';

// ---------------- QUESTION MODEL ----------------

class Question {
  final String text;
  final List<String> options;
  final int answerIndex;
  final String explanation;

  const Question(this.text, this.options, this.answerIndex, this.explanation);
}

// ---------------- QUESTION DATA ----------------

const List<Question> questions = [
  Question(
    'Which programming language is used by Flutter?',
    ['Java', 'Python', 'Dart', 'C++'],
    2,
    'Flutter uses Dart as its primary programming language.',
  ),
  Question(
    'What does CPU stand for?',
    [
      'Central Processing Unit',
      'Computer Personal Unit',
      'Central Program Utility',
      'Control Processing User',
    ],
    0,
    'CPU stands for Central Processing Unit.',
  ),
  Question(
    'Which data structure follows FIFO?',
    ['Stack', 'Queue', 'Tree', 'Graph'],
    1,
    'A Queue follows First In First Out.',
  ),
  Question(
    'Which language is mainly used for web page structure?',
    ['HTML', 'Python', 'C', 'Java'],
    0,
    'HTML defines the structure of web pages.',
  ),
  Question(
    'What does SQL stand for?',
    [
      'Structured Query Language',
      'Simple Question Language',
      'System Query Logic',
      'Standard Quick Language',
    ],
    0,
    'SQL stands for Structured Query Language.',
  ),
  Question(
    'Which of these is an operating system?',
    ['Google', 'Windows', 'Python', 'HTML'],
    1,
    'Windows is an operating system.',
  ),
  Question(
    'Which symbol is used for comments in Python?',
    ['//', '/* */', '#', '<!-- -->'],
    2,
    'Python uses # for single-line comments.',
  ),
  Question(
    'Which device is used to connect networks?',
    ['Monitor', 'Router', 'Keyboard', 'Printer'],
    1,
    'A router connects different networks.',
  ),
  Question(
    'What is the full form of RAM?',
    [
      'Read Access Memory',
      'Random Access Memory',
      'Run Active Memory',
      'Rapid Action Machine',
    ],
    1,
    'RAM stands for Random Access Memory.',
  ),
  Question(
    'Which of the following is a database?',
    ['MySQL', 'Flutter', 'Dart', 'CSS'],
    0,
    'MySQL is a relational database management system.',
  ),
];

// ---------------- MAIN ----------------

void main() {
  runApp(const QuizApp());
}

class QuizApp extends StatelessWidget {
  const QuizApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Brain Boost Quiz',
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Roboto',
        scaffoldBackgroundColor: const Color(0xFFF5F5FA),
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF6750E8)),
      ),
      home: const QuizPage(),
    );
  }
}

// ---------------- QUIZ SCREEN ----------------

class QuizPage extends StatefulWidget {
  const QuizPage({super.key});

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  int index = 0;
  int score = 0;
  int? selected;
  bool finished = false;

  Question get currentQuestion => questions[index];

  void chooseAnswer(int optionIndex) {
    if (selected != null) return;

    setState(() {
      selected = optionIndex;

      if (optionIndex == currentQuestion.answerIndex) {
        score++;
      }
    });
  }

  void nextQuestion() {
    setState(() {
      if (index < questions.length - 1) {
        index++;
        selected = null;
      } else {
        finished = true;
      }
    });
  }

  void restartQuiz() {
    setState(() {
      index = 0;
      score = 0;
      selected = null;
      finished = false;
    });
  }

  Color optionColor(int i) {
    if (selected == null) {
      return Colors.white;
    }

    if (i == currentQuestion.answerIndex) {
      return const Color(0xFFDDF5E5);
    }

    if (i == selected) {
      return const Color(0xFFFFE1E1);
    }

    return Colors.white;
  }

  Color optionBorder(int i) {
    if (selected == null) {
      return const Color(0xFFE5E5EF);
    }

    if (i == currentQuestion.answerIndex) {
      return Colors.green;
    }

    if (i == selected) {
      return Colors.red;
    }

    return const Color(0xFFE5E5EF);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: finished ? resultScreen() : quizScreen()),
    );
  }

  // ---------------- QUESTION UI ----------------

  Widget quizScreen() {
    final question = currentQuestion;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 12),

          // HEADER
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Row(
                children: [
                  Icon(
                    Icons.psychology_alt_rounded,
                    color: Color(0xFF6750E8),
                    size: 30,
                  ),
                  SizedBox(width: 8),
                  Text(
                    'BRAIN BOOST',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 17,
                      letterSpacing: 1,
                    ),
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 9,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFEAE6FF),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  '${index + 1}/${questions.length}',
                  style: const TextStyle(
                    color: Color(0xFF6750E8),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 32),

          const Text(
            'YOUR DAILY CHALLENGE',
            style: TextStyle(
              color: Color(0xFF6750E8),
              fontSize: 12,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.4,
            ),
          ),

          const SizedBox(height: 10),

          const Text(
            'Test your knowledge!',
            style: TextStyle(fontSize: 27, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 22),

          // PROGRESS
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Quiz Progress', style: TextStyle(color: Colors.grey)),
              Text(
                '${((index + 1) / questions.length * 100).round()}%',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF6750E8),
                ),
              ),
            ],
          ),

          const SizedBox(height: 10),

          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: LinearProgressIndicator(
              value: (index + 1) / questions.length,
              minHeight: 9,
              backgroundColor: const Color(0xFFE4E1F2),
              color: const Color(0xFF6750E8),
            ),
          ),

          const SizedBox(height: 30),

          // QUESTION CARD
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(23),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF6750E8), Color(0xFF9582F5)],
              ),
              borderRadius: BorderRadius.circular(24),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'QUESTION',
                  style: TextStyle(
                    color: Colors.white70,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.5,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  question.text,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 21,
                    fontWeight: FontWeight.bold,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 25),

          const Text(
            'Choose your answer',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17),
          ),

          const SizedBox(height: 15),

          // OPTIONS
          ...List.generate(question.options.length, (i) => optionCard(i)),

          // FEEDBACK
          if (selected != null) ...[
            const SizedBox(height: 15),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: selected == question.answerIndex
                    ? const Color(0xFFDDF5E5)
                    : const Color(0xFFFFE1E1),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    selected == question.answerIndex
                        ? '✓ Correct Answer!'
                        : '✕ Incorrect Answer!',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: selected == question.answerIndex
                          ? Colors.green.shade800
                          : Colors.red.shade800,
                    ),
                  ),
                  const SizedBox(height: 7),
                  Text(
                    question.explanation,
                    style: const TextStyle(fontSize: 13),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              height: 54,
              child: FilledButton(
                onPressed: nextQuestion,
                style: FilledButton.styleFrom(
                  backgroundColor: const Color(0xFF6750E8),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
                child: Text(
                  index == questions.length - 1
                      ? 'View Results'
                      : 'Next Question →',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ),
            ),
          ],

          const SizedBox(height: 25),

          Center(
            child: Text(
              'Score: $score / ${questions.length}',
              style: const TextStyle(
                color: Colors.grey,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ---------------- OPTION CARD ----------------

  Widget optionCard(int i) {
    final isCorrect = i == currentQuestion.answerIndex;
    final isSelected = selected == i;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: Material(
        color: optionColor(i),
        borderRadius: BorderRadius.circular(16),
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: selected == null ? () => chooseAnswer(i) : null,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 17),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: optionBorder(i), width: 1.5),
            ),
            child: Row(
              children: [
                Container(
                  height: 35,
                  width: 35,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: selected != null && isCorrect
                        ? Colors.green
                        : selected != null && isSelected
                        ? Colors.red
                        : const Color(0xFFEAE6FF),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    String.fromCharCode(65 + i),
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: selected != null && (isCorrect || isSelected)
                          ? Colors.white
                          : const Color(0xFF6750E8),
                    ),
                  ),
                ),

                const SizedBox(width: 14),

                Expanded(
                  child: Text(
                    currentQuestion.options[i],
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),

                if (selected != null && isCorrect)
                  const Icon(Icons.check_circle, color: Colors.green)
                else if (selected != null && isSelected)
                  const Icon(Icons.cancel, color: Colors.red),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ---------------- RESULTS SCREEN ----------------

  Widget resultScreen() {
    final percentage = (score / questions.length * 100).round();

    String message;
    IconData resultIcon;

    if (score >= 8) {
      message = 'Excellent Work!';
      resultIcon = Icons.emoji_events_rounded;
    } else if (score >= 5) {
      message = 'Good Job!';
      resultIcon = Icons.workspace_premium_rounded;
    } else {
      message = 'Keep Practising!';
      resultIcon = Icons.school_rounded;
    }

    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(25),
        child: Column(
          children: [
            Container(
              height: 130,
              width: 130,
              decoration: const BoxDecoration(
                color: Color(0xFFEAE6FF),
                shape: BoxShape.circle,
              ),
              child: Icon(resultIcon, size: 75, color: const Color(0xFF6750E8)),
            ),

            const SizedBox(height: 28),

            const Text(
              'QUIZ COMPLETED',
              style: TextStyle(
                color: Color(0xFF6750E8),
                fontWeight: FontWeight.bold,
                letterSpacing: 2,
              ),
            ),

            const SizedBox(height: 12),

            Text(
              message,
              style: const TextStyle(fontSize: 29, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 12),

            const Text(
              'You have completed all 10 questions.',
              style: TextStyle(color: Colors.grey),
            ),

            const SizedBox(height: 35),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(28),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF6750E8), Color(0xFF9582F5)],
                ),
                borderRadius: BorderRadius.circular(25),
              ),
              child: Column(
                children: [
                  const Text(
                    'YOUR FINAL SCORE',
                    style: TextStyle(
                      color: Colors.white70,
                      letterSpacing: 1.5,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 15),

                  Text(
                    '$score / ${questions.length}',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 48,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  Text(
                    '$percentage% Accuracy',
                    style: const TextStyle(color: Colors.white, fontSize: 17),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            Row(
              children: [
                Expanded(child: resultStat('Correct', '$score', Colors.green)),
                const SizedBox(width: 12),
                Expanded(
                  child: resultStat(
                    'Incorrect',
                    '${questions.length - score}',
                    Colors.red,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              height: 55,
              child: FilledButton.icon(
                onPressed: restartQuiz,
                style: FilledButton.styleFrom(
                  backgroundColor: const Color(0xFF6750E8),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
                icon: const Icon(Icons.refresh),
                label: const Text(
                  'Try Again',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ),

            const SizedBox(height: 15),

            const Text(
              'Thank you for playing Brain Boost!',
              style: TextStyle(color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }

  // ---------------- RESULT STATISTICS ----------------

  Widget resultStat(String title, String value, Color color) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: TextStyle(
              fontSize: 27,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            title,
            style: const TextStyle(
              color: Colors.grey,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
