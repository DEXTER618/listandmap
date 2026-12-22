import 'package:get/get.dart';
import 'package:listandmap/MODEL/feedback_model.dart';

class Soal9Controller extends GetxController {
  final feedbacks = <FeedbackModel>[
    FeedbackModel(rating: 5.0),
    FeedbackModel(rating: 4.0),
    FeedbackModel(rating: 3.0),
  ].obs;

  double get averageRating {
    if (feedbacks.isEmpty) return 0.0;
    double sum = feedbacks.fold(0, (acc, item) => acc + item.rating);
    return sum / feedbacks.length;
  }
}
