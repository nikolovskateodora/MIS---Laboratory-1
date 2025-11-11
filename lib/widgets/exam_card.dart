// import 'package:flutter/material.dart';
// import '../models/exam.dart';
//
// class ExamCard extends StatelessWidget {
//   final Exam exam;
//   final VoidCallback onTap;
//
//   const ExamCard({super.key, required this.exam, required this.onTap});
//
//   @override
//   Widget build(BuildContext context) {
//     final now = DateTime.now();
//     final isPast = exam.dateTime.isBefore(now);
//
//     return Card(
//       color: isPast ? Colors.purple[50] : Colors.yellow[50],
//       elevation: 4,
//       margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
//       child: ListTile(
//         onTap: onTap,
//         // title: Text(
//         //   exam.subject,
//         //   style: const TextStyle(color: Colors.purple, fontWeight: FontWeight.bold),
//         //
//         //   // style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
//         // ),
//         title: Text(
//           exam.subject,
//           style: TextStyle(
//             color: isPast ? Colors.purple : Colors.orange,
//             fontWeight: FontWeight.bold,
//             fontSize: 18,
//           ),
//         ),
//         subtitle: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             const SizedBox(height: 6),
//             Row(
//               children: [
//                 const Icon(Icons.calendar_today, size: 18),
//                 const SizedBox(width: 5),
//                 Text(
//                   "${exam.dateTime.day}.${exam.dateTime.month}.${exam.dateTime.year} - ${exam.dateTime.hour.toString().padLeft(2, '0')}:${exam.dateTime.minute.toString().padLeft(2, '0')}",
//                 ),
//               ],
//             ),
//             const SizedBox(height: 4),
//             Row(
//               children: [
//                 const Icon(Icons.location_on, size: 18),
//                 const SizedBox(width: 5),
//                 Expanded(child: Text(exam.rooms.join(", "))),
//               ],
//             ),
//           ],
//         ),
//         trailing: Icon(
//           isPast ? Icons.check_circle : Icons.schedule,
//           color: isPast ? Colors.purple : Colors.orangeAccent,
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import '../models/exam.dart';

class ExamCard extends StatelessWidget {
  final Exam exam;
  final VoidCallback onTap;

  const ExamCard({super.key, required this.exam, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final isPast = exam.dateTime.isBefore(now);

    return Card(
      color: isPast ? Colors.purple[50] : Colors.yellow[50],
      elevation: 4,
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: ListTile(
        onTap: onTap,
        title: Text(
          exam.subject,
          style: TextStyle(
            color: isPast ? Colors.purple : Colors.orange,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 6),
            Row(
              children: [
                const Icon(Icons.calendar_today, size: 18),
                const SizedBox(width: 5),
                Text(
                  "${exam.dateTime.day}.${exam.dateTime.month}.${exam.dateTime.year}",
                ),
              ],
            ),
            const SizedBox(height: 4),
            Row(
              children: [
                const Icon(Icons.access_time, size: 18), // нова икона за време
                const SizedBox(width: 5),
                Text(
                  "${exam.dateTime.hour.toString().padLeft(2, '0')}:${exam.dateTime.minute.toString().padLeft(2, '0')}",
                ),
              ],
            ),
            const SizedBox(height: 4),
            Row(
              children: [
                const Icon(Icons.location_on, size: 18),
                const SizedBox(width: 5),
                Expanded(child: Text(exam.rooms.join(", "))),
              ],
            ),
          ],
        ),
        trailing: Icon(
          isPast ? Icons.check_circle : Icons.schedule,
          color: isPast ? Colors.purple : Colors.orangeAccent,
        ),
      ),
    );
  }
}
