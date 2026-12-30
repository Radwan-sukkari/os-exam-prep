<p align="center">
  <img src="docs/logo.png" width="104" alt="OS Exam Prep logo">
</p>

<h1 align="center">OS Exam Prep</h1>

<p align="center">
  An offline app for a very hard Operating Systems course.<br>
  Over 1,000 students used it in three academic years.
</p>

<p align="center">
  <img src="docs/screens/quiz.webp" width="250" alt="Chapter quiz: a question with one wrong and one right answer marked">
  &nbsp;
  <img src="docs/screens/home.webp" width="250" alt="Home page of the first course, in Arabic">
  &nbsp;
  <img src="docs/screens/algorithm.webp" width="250" alt="Dekker's algorithm, the way the app shows it">
</p>

## What makes it special

- **Every question in two languages.** Read it in English, then see it in Arabic with one tap.
- **It corrects, not just scores.** A false statement shows its correction, and your mistakes wait at the end.
- **Favourites become a quiz.** Star the hard questions, then test yourself on only those.
- **No internet needed.** Both courses, with their definitions, comparisons and algorithms, are inside the app.

## My part

All of it: the design, the material and the Flutter app. I made it in 2024 – 2025 to help the students of my year at the University of Aleppo.

The questions come from the course and from summaries. I chose them and credited each source.

## How it is built

- **The course is data.** Questions, comparison tables and algorithms are JSON files in [`assets/json`](assets/json), so adding one needs no new code.
- **BLoC** checks each answer, and the screens only draw the result.
- **Hive** keeps starred questions on the phone.
- **The tests read the real course files.** They check that every question has both languages and exactly one right answer, and that the random quiz agrees with the chapters.

```
lib/
  core/        app shell, routes, theme, dependency injection
  features/
    operating_system_1/   quizzes and study pages of the first course
    operating_system_2/   the same for the second course
    favourite/            starred questions
```

## Run it

```bash
flutter pub get
flutter run
```

It needs no server and no keys. Every push is analyzed and tested on Flutter 3.47.

---

<sub>The code is © Radwan Sukkari. The questions and figures belong to their sources, which the app credits.</sub>
