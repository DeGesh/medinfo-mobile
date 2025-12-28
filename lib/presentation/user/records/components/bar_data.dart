import 'package:degesh/presentation/user/records/components/individual_bar.dart';

class BarData{
  final double firstValue;
  final double secondValue;
  final double thirdValue;
  final double fourthValue;
  final double fifthValue;
  final double sixthValue;
  final double seventhValue;
  final double eightValue;
  final double ninthValue;
  final double tenthValue;

  BarData({required this.firstValue,required this.secondValue,required this.thirdValue,
  required this.fourthValue,required this.fifthValue,required this.sixthValue,required this.seventhValue,
  required this.eightValue,required this.ninthValue,required this.tenthValue
  });


  List<IndividualBar> barData = [];

  void initializeBarData (){
    barData =  [
      IndividualBar(x: 1, y: firstValue),
      IndividualBar(x: 2, y: secondValue),
      IndividualBar(x: 3, y: thirdValue),
      IndividualBar(x: 4, y: fourthValue),
      IndividualBar(x: 5, y: fifthValue),
      IndividualBar(x: 6, y: sixthValue),
      IndividualBar(x: 7, y: seventhValue),
      IndividualBar(x: 8, y: eightValue),
      IndividualBar(x: 9, y: ninthValue),
      IndividualBar(x: 10, y: tenthValue)
    ];
  }
}