import 'package:equatable/equatable.dart';

class AdEntity extends Equatable {
  final String? photo;
  final String? link;
  final String? active;

  const AdEntity({
    this.photo,
    this.link,
    this.active,
  });

  @override
  List<Object?> get props => [photo, link, active];
}
