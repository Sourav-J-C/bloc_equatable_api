part of 'sample_bloc.dart';

sealed class SampleState extends Equatable {
  const SampleState();

  @override
  List<Object> get props => [];
}

final class SampleInitial extends SampleState {}

final class SampleLoading extends SampleState {}

final class SampleLoaded extends SampleState {
  final List<Quote> quotes;
  const SampleLoaded(this.quotes);
  @override
  List<Object> get props => [quotes];
}

final class SampleError extends SampleState {
  final String message;
  const SampleError(this.message);

  @override
  List<Object> get props => [message];
}
