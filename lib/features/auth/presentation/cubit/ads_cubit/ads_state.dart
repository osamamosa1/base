part of 'ads_cubit.dart';

abstract class AdsState extends Equatable {
  const AdsState();

  @override
  List<Object> get props => [];
}

class AdsInitial extends AdsState {}

class AdsLoading extends AdsState {}

class AdsSuccess extends AdsState {
  final List<AdEntity> resp;
  const AdsSuccess({
    required this.resp,
  });
}

class AdsError extends AdsState {
  final String? errorMessage;
  const AdsError({
    this.errorMessage,
  });
}
