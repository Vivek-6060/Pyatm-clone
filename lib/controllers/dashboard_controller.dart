import 'package:get/get.dart';

class DashboardController extends GetxController {
  // Brand Header state (toggle between UPI Payments for teens and paytm Pocket Money)
  final RxBool isTeenUPI = true.obs;
  
  // Carousel indicator for Recharge & Bills card
  final RxInt rechargeCarouselIndex = 0.obs;
  
  // Gold Coins dynamic count
  final RxInt goldCoinsCount = 6.obs;
  
  // Active scroll section tracking if needed
  final RxDouble scrollProgress = 0.0.obs;

  // Bus Booking State
  final RxString fromStop = ''.obs;
  final RxString toStop = ''.obs;
  final RxString passengerCount = '1 Adult'.obs;

  void selectFromStop(String stop) {
    fromStop.value = stop;
    if (toStop.value == stop) {
      toStop.value = '';
    }
  }

  void selectToStop(String stop) {
    toStop.value = stop;
    if (fromStop.value == stop) {
      fromStop.value = '';
    }
  }

  void setPassengerCount(String passengers) {
    passengerCount.value = passengers;
  }

  void clearFromStop() {
    fromStop.value = '';
  }

  void clearToStop() {
    toStop.value = '';
  }

  bool get isBusTicketReady => fromStop.value.isNotEmpty && toStop.value.isNotEmpty;

  // Toggle app bar state
  void toggleHeaderMode() {
    isTeenUPI.value = !isTeenUPI.value;
  }

  // Update carousel index
  void updateRechargeCarouselIndex(int index) {
    rechargeCarouselIndex.value = index;
  }

  // Increment/decrement gold coins
  void incrementGoldCoins() {
    goldCoinsCount.value++;
  }
}
