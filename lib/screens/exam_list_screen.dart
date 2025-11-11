import 'package:flutter/material.dart';
import '../models/exam.dart';
import '../widgets/exam_card.dart';
import 'exam_detail_screen.dart';

class ExamListScreen extends StatelessWidget {
  final String studentIndex = "223214";

  ExamListScreen({super.key});

  final List<Exam> exams = [
    Exam(subject: "Алгоритми и структури на податоци", dateTime: DateTime(2025, 1, 15, 10, 0), rooms: ["ЛАБ 13"]),
    Exam(subject: "Оперативни системи", dateTime: DateTime(2025, 1, 20, 9, 0), rooms: ["Лаб 3", "Лаб 4"]),
    Exam(subject: "Вештачка интелигенција", dateTime: DateTime(2025, 2, 5, 12, 0), rooms: ["ЛАБ 2"]),
    Exam(subject: "Бази на податоци", dateTime: DateTime(2026, 2, 10, 11, 0), rooms: ["ЛАБ 1"]),
    Exam(subject: "Компјутерски мрежи", dateTime: DateTime(2025, 2, 15, 10, 30), rooms: ["ЛАБ 200 А/Б"]),
    Exam(subject: "Мобилни информациски системи", dateTime: DateTime(2025, 2, 20, 9, 0), rooms: ["ЛАБ 215"]),
    Exam(subject: "Вовед во науката на податоците", dateTime: DateTime(2025, 2, 25, 12, 30), rooms: ["Лаб 2"]),
    Exam(subject: "Напредно програмирање", dateTime: DateTime(2026, 3, 1, 13, 0), rooms: ["ЛАБ 13"]),
    Exam(subject: "Софтверско инженерство", dateTime: DateTime(2025, 3, 5, 9, 30), rooms: ["ЛАБ 12"]),
    Exam(subject: "Структурно програмирање", dateTime: DateTime(2026, 3, 10, 10, 0), rooms: ["ЛАБ 215"]),
  ];

  @override
  Widget build(BuildContext context) {
    exams.sort((a, b) => a.dateTime.compareTo(b.dateTime));

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Распоред за испити - $studentIndex",
          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.purple,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: exams.length,
              itemBuilder: (context, index) {
                final exam = exams[index];
                return ExamCard(
                  exam: exam,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => ExamDetailScreen(exam: exam),
                      ),
                    );
                  },
                );
              },
            ),
          ),
          Container(
            padding: const EdgeInsets.all(12),
            color: Colors.purple,
            width: double.infinity,
            child: Text(
              "Вкупно испити: ${exams.length}",
              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }
}
