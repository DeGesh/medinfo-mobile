import 'package:degesh/common/widgets/circular_loader.dart';
import 'package:degesh/common/widgets/square_loader.dart';
import 'package:flutter/material.dart';

class FeedLoader extends StatelessWidget {
  const FeedLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return  Container(
                      width:double.maxFinite,
                      padding: EdgeInsets.symmetric(horizontal: 10.0,vertical: 10.0),
                      margin: EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.width * 0.03,vertical: 
                      20.0),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              CircularLoader(radius: 30.0),
                              const SizedBox(width:10.0),
                              Column(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SquareLoader(height: 10, width: MediaQuery.of(context).size.width * 0.5),
                                  const SizedBox(height: 5.0),
                                   SquareLoader(height: 10, width: MediaQuery.of(context).size.width * 0.4),
                                     const SizedBox(height: 5.0),
                                    SquareLoader(height: 8, width: MediaQuery.of(context).size.width * 0.3),
                                ],
                              )
                            ],
                          ),

                          const SizedBox(height:10.0),
                         
                            SquareLoader(height: MediaQuery.of(context).size.height * 0.2, width: double.maxFinite),

                            const SizedBox(height:10.0),

                            SquareLoader(height: 10.0, width:MediaQuery.of(context).size.width * 0.8),
                            const SizedBox(height:20.0),

                            Row(
                              children: [
                                SquareLoader(height: 20.0, width: 50.0),
                                const SizedBox(width:20.0,),
                                 SquareLoader(height: 20.0, width: 50.0),
                              ],
                            )

                        ],
                      ),
                    );
  }
}