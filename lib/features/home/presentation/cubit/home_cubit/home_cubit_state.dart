// ignore_for_file: public_member_api_docs, sort_constructors_first
part of 'home_cubit_cubit.dart';

abstract class HomeState extends Equatable {
  const HomeState();

  @override
  List<Object> get props => [];
}

class HomeInitialState extends HomeState {}

class HomeLoadingState extends HomeState {}

class HomeSuccessState extends HomeState {
  final TermsSalesReturnsEntity termsSalesReturnsEntity;
  const HomeSuccessState({
    required this.termsSalesReturnsEntity,
  });
}

class HomeErrorState extends HomeState {
  final String? errorMessage;
  const HomeErrorState({
    this.errorMessage,
  });
}
