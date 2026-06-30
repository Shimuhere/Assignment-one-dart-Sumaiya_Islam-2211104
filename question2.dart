// Question 2: Collections & Control Flow (Difficulty: 2/5) ⭐⭐
/**
 * EXPECTED OUTPUT:
 * Student Scores: {Alice: <random>, Bob: <random>, ...}
 * Highest Score: <Name> with <Score>
 * Lowest Score: <Name> with <Score>
 * Average Score: <Value>
 * Alice: <Score> (Category)
 * ...
 */

import 'dart:math';

void main() {
  // 1. Create a List<String> of student names: ["Alice", "Bob", "Charlie", "Diana", "Eve"]
  List<String> studentNames = ["Alice", "Bob", "Charlie", "Diana", "Eve"];

  // 2. Create a Map<String, int> to store student scores
  Map<String, int> studentScores = {};

  // 3. Use a for loop to assign random scores (60-100) to each student
  final random = Random();
  for (String name in studentNames) {
    // nextInt(41) generates 0-40, adding 60 gives a range of 60-100
    studentScores[name] = random.nextInt(41) + 60;
  }

  // 4. Find and display:
  //    - The student with the highest score
  //    - The student with the lowest score
  //    - The average score of all students
  String highestStudent = "";
  int highestScore = -1; // Set below minimum possible score (60)
  String lowestStudent = "";
  int lowestScore = 101;  // Set above maximum possible score (100)
  double averageScore = 0.0;

  int totalScore = 0;

  studentScores.forEach((student, score) {
    totalScore += score;

    // Track highest
    if (score > highestScore) {
      highestScore = score;
      highestStudent = student;
    }

    // Track lowest
    if (score < lowestScore) {
      lowestScore = score;
      lowestStudent = student;
    }
  });

  averageScore = totalScore / studentNames.length;

  print("Student Scores: $studentScores");
  print("Highest Score: $highestStudent with $highestScore");
  print("Lowest Score: $lowestStudent with $lowestScore");
  print("Average Score: ${averageScore.toStringAsFixed(2)}");

  // 5. Use a switch statement to categorize students:
  //    - 90-100: "Excellent"
  //    - 80-89: "Good"
  //    - 70-79: "Average"
  //    - Below 70: "Needs Improvement"
  for (String student in studentNames) {
    int score = studentScores[student] ?? 0;
    String category = "";

    // Switch on integer division (~/) by 10 to check the ranges neatly
    switch (score ~/ 10) {
      case 10: // Handle exactly 100
      case 9:
        category = "Excellent";
        break;
      case 8:
        category = "Good";
        break;
      case 7:
        category = "Average";
        break;
      default:
        category = "Needs Improvement";
    }

    print("$student: $score ($category)");
  }
}