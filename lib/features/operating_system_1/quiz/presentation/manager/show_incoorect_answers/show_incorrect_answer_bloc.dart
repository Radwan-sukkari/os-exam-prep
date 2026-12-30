import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:operating_systems/features/operating_system_1/quiz/data/model/quiz_model.dart';
part 'show_incorrect_answer_event.dart';
part 'show_incorrect_answer_state.dart';
@injectable
class ShowIncorrectAnswerBloc extends Bloc<ShowIncorrectAnswerEvent, ShowIncorrectAnswerState> {
  ShowIncorrectAnswerBloc() : super(const ShowIncorrectAnswerState()) {
    on<AddIncorrectAnswerEvent>(_onAddIncorrectAnswer);
    on<GetIncorrectAnswerEvent>(_onGetIncorrectAnswer);
  }

  void _onAddIncorrectAnswer(
      AddIncorrectAnswerEvent event,
      Emitter<ShowIncorrectAnswerState> emit,
      ) {

    if (!state.incorrectQuestions.contains(event.incorrectQuestion)) {
      final updatedList = List<Question>.from(state.incorrectQuestions)
        ..add(event.incorrectQuestion);
      emit(state.copyWith(incorrectQuestions: updatedList));
    } else {
    }
  }

  void _onGetIncorrectAnswer(
      GetIncorrectAnswerEvent event,
      Emitter<ShowIncorrectAnswerState> emit,
      ) {
    emit(state);
  }

}
