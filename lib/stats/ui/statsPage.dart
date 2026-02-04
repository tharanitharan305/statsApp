import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:stockstats/stats/bloc/sats_bloc.dart';
import 'package:stockstats/stats/bloc/stats_event.dart';
import 'package:stockstats/stats/bloc/stats_state.dart';
import 'package:stockstats/stats/widgets/RollingWindow.dart';
import 'package:stockstats/stats/widgets/graph_view.dart';
import 'package:stockstats/stats/widgets/indicatorView.dart';
import 'package:stockstats/stats/widgets/textFeild.dart';

import '../data/model.dart';

class Statspage extends StatefulWidget {
  const Statspage({super.key});

  @override
  State<Statspage> createState() => _StatspageState();
}

class _StatspageState extends State<Statspage> {
  final symbolCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return SafeArea(
      child: Scaffold(
        body: Container(
          height: MediaQuery.of(context).size.height,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.max,
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
             Container(
               decoration: BoxDecoration(
                 color: Colors.grey.withOpacity(0.5),
                 borderRadius: BorderRadius.circular(10),
               ),
               height:size.height *0.10, // Increased height slightly for better visibility
               width:size.width ,
               padding: EdgeInsets.all(8),
               child: Row(
                 children: [
                   Expanded(
                     child: Padding(
                       padding: const EdgeInsets.all(8.0),
                       child: StatsFeild(ctrl: symbolCtrl, prefix: "Symbol"),
                     ),
                   ),
                   ElevatedButton(onPressed: (){}, child: Text("calculate"))
                 ]
               ),
             ),
                Rollingwindow(rw: RWindowEntry(items: [
                  RWindowItem(resistance: Resistance(day: "1 days", value: "2"), support: Support(range: "3", support: "4")),
                  RWindowItem(resistance: Resistance(day: "1 days", value: "2"), support: Support(range: "3", support: "4")),
                  RWindowItem(resistance: Resistance(day: "1 days", value: "2"), support: Support(range: "3", support: "4")),
                  RWindowItem(resistance: Resistance(day: "1 days", value: "2"), support: Support(range: "3", support: "4")),
                  RWindowItem(resistance: Resistance(day: "1 days", value: "2"), support: Support(range: "3", support: "4")),
                  RWindowItem(resistance: Resistance(day: "1 days", value: "2"), support: Support(range: "3", support: "4")),
                ]),),
                IndicatorsView(indicators: Indicators(entries: [
                  IndicatorsEntry(moving_avg: "MA 50", value: ""),
                  IndicatorsEntry(moving_avg: "MA 200", value: ""),
                  IndicatorsEntry(moving_avg: "ATR 14", value: ""),
                ], entrySignal: "32")),
                PriceChart(data: GraphData.fromJson(jsonDecode('{"price": [{ "date": "2025-02-01", "close": 3120.5 },{ "date": "2025-02-02", "close": 3142.1 }],"ma50": [{ "date": "2025-02-01", "value": null },{ "date": "2025-02-02", "value": 2987.4 }],"candles": [{"date": "2025-02-02","open": 3100,"high": 3160,"low": 3088,"close": 3142}]}'))),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
