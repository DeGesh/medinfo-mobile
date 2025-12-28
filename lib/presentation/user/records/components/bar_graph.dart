import 'package:degesh/common/helpers/constants.dart';
import 'package:degesh/presentation/user/records/components/bar_data.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class MyBarGraph extends StatelessWidget {
  final List data;
  final double miny;
  final double maxy;
  const MyBarGraph({super.key,required this.data,required this.miny,required this.maxy});

  @override
  Widget build(BuildContext context) {
    BarData barData = BarData(
      firstValue: data.asMap().containsKey(0) ?  data[0].value : 0, 
      secondValue: data.asMap().containsKey(1) ?  data[1].value : 0, 
      thirdValue: data.asMap().containsKey(2) ?  data[2].value : 0, 
      fourthValue: data.asMap().containsKey(3) ?  data[3].value : 0, 
      fifthValue: data.asMap().containsKey(4) ?  data[4].value : 0, 
      sixthValue: data.asMap().containsKey(5) ?  data[5].value : 0, 
      seventhValue: data.asMap().containsKey(6) ?  data[6].value : 0, 
      eightValue:data.asMap().containsKey(7) ?  data[7].value : 0, 
      ninthValue: data.asMap().containsKey(8) ?  data[8].value : 0,
       tenthValue:data.asMap().containsKey(9) ?  data[9].value : 0
       );
   barData.initializeBarData();

    return BarChart(
      BarChartData(
        maxY: maxy,
        minY: miny,
        gridData: FlGridData(show:false),
        borderData: FlBorderData(show:false),
        titlesData: FlTitlesData(
          show:true,
          topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
           rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false))
        ),
        barGroups: barData.barData.map(
          (data) => BarChartGroupData(
            x: data.x,
            barRods: [BarChartRodData(toY: data.y,color:Constants().primaryBackground,
            width:15,
            borderRadius: BorderRadius.circular(2),
            backDrawRodData: BackgroundBarChartRodData(
              show:true,
              toY: maxy,
              color:Colors.grey[200]
            )
            )]
            )
          ).toList()
      )
    );
  }
}