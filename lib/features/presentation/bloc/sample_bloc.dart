import 'package:bloc/bloc.dart';
import 'package:bloc_equatable_api/features/home/data/models/todo_model.dart';
import 'package:equatable/equatable.dart';
import 'package:http/http.dart'as http;
part 'sample_event.dart';
part 'sample_state.dart';

class SampleBloc extends Bloc<SampleEvent, SampleState> {
  SampleBloc() : super(SampleInitial()) {
    on<FetchQuotes>((event, emit) async {
      emit(SampleLoading());


      final url = Uri.parse("https://dummyjson.com/quotes");
      try{
        final res = await http.get(url);
        if(res.statusCode == 200){
          final resModel = todoresmodelFromJson(res.body);
          List<Quote>quotesList =resModel.quotes ?? [];
          emit(SampleLoaded(quotesList));
        }else{
          emit(SampleError("unable to fetch data : ${res.statusCode}"));
          emit(SampleInitial());
        }
      }
      catch(e){
         emit(SampleError(e.toString()));
        emit(SampleInitial());
      }
    });
   on<RefreshQuotes>((event, emit) async {
      final url = Uri.parse("https://dummyjson.com/quotes");

      try {
        final res = await http.get(url);
        if (res.statusCode == 200) {
          final resModel = todoresmodelFromJson(res.body);

          List<Quote> quotesList = resModel.quotes ?? [];

          emit(SampleLoaded(quotesList));
        } else {
          emit(SampleError("unable to fetch data : ${res.statusCode}"));
          emit(SampleInitial());
        }
      } catch (e) {
        emit(SampleError(e.toString()));
        emit(SampleInitial());
      }
    });
  }
}