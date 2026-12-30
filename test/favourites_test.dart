import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:operating_systems/features/favourite/data/data_sources/local_favourite.dart';
import 'package:operating_systems/features/operating_system_1/quiz/data/model/quiz_model.dart';

Question question(int id) => Question(
      id: id,
      chapterEn: 'Chapter 5',
      chapterAr: 'الفصل الخامس',
      questionEn: 'What does a semaphore protect?',
      questionAr: 'ماذا يحمي السيمافور؟',
      answers: [
        Answer(answerEn: 'A critical section', answerAr: 'مقطع حرج', isCorrect: true),
        Answer(answerEn: 'A file name', answerAr: 'اسم ملف', isCorrect: false),
      ],
    );

void main() {
  late Directory folder;

  setUpAll(() {
    Hive.registerAdapter(QuestionAdapter());
    Hive.registerAdapter(AnswerAdapter());
  });

  setUp(() {
    folder = Directory.systemTemp.createTempSync('favourites');
    Hive.init(folder.path);
  });

  tearDown(() async {
    await Hive.close();
    folder.deleteSync(recursive: true);
  });

  test('a starred question is still there after the app restarts', () async {
    var box = await Hive.openBox<Question>('favBox');
    await FavoriteLocalDataSourceImpl(box).addToFavorite(question(7));
    await box.close();

    box = await Hive.openBox<Question>('favBox');
    final saved = (await FavoriteLocalDataSourceImpl(box).getFavorites()).single;

    expect(saved.id, 7);
    expect(saved.questionAr, 'ماذا يحمي السيمافور؟');
    expect(saved.answers.first.isCorrect, isTrue);
  });

  test('removing a star keeps the others', () async {
    final favourites =
        FavoriteLocalDataSourceImpl(await Hive.openBox<Question>('favBox'));
    await favourites.addToFavorite(question(1));
    await favourites.addToFavorite(question(2));

    await favourites.removeFromFavorite(1);

    expect((await favourites.getFavorites()).map((q) => q.id), [2]);
  });
}
