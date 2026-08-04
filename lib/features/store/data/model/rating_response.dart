import 'package:fakestore/features/store/domain/entities/rating.dart';
import 'package:json_annotation/json_annotation.dart';

part 'rating_response.g.dart';

@JsonSerializable()
class RatingResponse {
  final double rate;
  final int count;

  RatingResponse({
    required this.rate,
    required this.count,
  });

  factory RatingResponse.fromJson(Map<String, dynamic> json) =>
      _$RatingResponseFromJson(json);

  Map<String, dynamic> toJson() => _$RatingResponseToJson(this);

  Rating toEntity() {
    return Rating(
      rate: rate,
      count: count,
    );
  }
}