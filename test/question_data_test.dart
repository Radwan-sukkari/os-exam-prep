import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:operating_systems/features/operating_system_1/quiz/data/model/quiz_model.dart';
import 'package:operating_systems/features/operating_system_1/quiz/data/model/quiz_random_model.dart';
import 'package:operating_systems/generated/assets.dart';

Map<String, dynamic> readJson(String path) =>
    json.decode(File(path).readAsStringSync()) as Map<String, dynamic>;

void main() {
  final chapterQuizzes = {
    'Operating Systems 1': Assets.jsonScratch,
    'Operating Systems 2': Assets.jsonOsi2quiz,
    'true or false 1': Assets.jsonTrueFalse,
    'true or false 2': Assets.jsonTrueFalse2,
  };

  chapterQuizzes.forEach((name, path) {
    test('$name: every question has both languages and one right answer', () {
      final questions =
          QuizModel.fromJson(readJson(path)).chapters.expand((c) => c.questions);

      expect(questions, isNotEmpty);
      for (final question in questions) {
        final label = 'question ${question.id}';
        expect(question.questionEn.trim(), isNotEmpty, reason: label);
        expect(question.questionAr.trim(), isNotEmpty, reason: label);
        expect(question.answers.where((a) => a.isCorrect), hasLength(1),
            reason: label);
      }
    });
  });

  // The random quiz has its own file, so an answer corrected in one can be
  // forgotten in the other.
  final randomQuizzes = {
    Assets.jsonScratch: Assets.jsonRandomQuiz,
    Assets.jsonOsi2quiz: Assets.jsonRandomQuizOsi2,
  };

  randomQuizzes.forEach((chapters, random) {
    test('$random gives the same answers as the chapters', () {
      String rightAnswer(Question q) =>
          q.answers.firstWhere((a) => a.isCorrect).answerEn;

      final fromChapters = {
        for (final chapter in QuizModel.fromJson(readJson(chapters)).chapters)
          for (final question in chapter.questions)
            question.questionEn: rightAnswer(question),
      };
      final fromRandom = {
        for (final question
            in RandomQuizModel.fromJson(readJson(random)).randomQuiz)
          question.questionEn: rightAnswer(question),
      };

      expect(fromRandom, fromChapters);
    });
  });
}
