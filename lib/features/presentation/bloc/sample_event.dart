part of 'sample_bloc.dart';

sealed class SampleEvent extends Equatable {
  const SampleEvent();

  @override
  List<Object> get props => [];
}

class FetchQuotes extends SampleEvent {}

class RefreshQuotes extends SampleEvent {}
