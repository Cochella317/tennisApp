import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter/cupertino.dart';
import 'package:intl/intl.dart';
import 'package:tennis_app/services/match_services.dart';
import 'package:tennis_app/models/match.dart';
import 'package:tennis_app/services/stats_services.dart';


class StatsPage extends StatefulWidget{
  const StatsPage({super.key, required this.title});
  final String title;

  @override
  State<StatsPage> createState() =>_StatsPageState();
}

class _StatsPageState extends State<StatsPage>{
  List<String> timePeriods = ["All Time", "This Year", "This Month", "Today"];
  int indexTimePeriod = 0; 
  late Future<List<Match>> matchesFuture;

  @override
  void initState() {
    super.initState();
    matchesFuture = getMatches(context);
  } 

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Container(
          width: 780,
          child: SingleChildScrollView(
            child: Align(
              alignment: Alignment.center,
              child: Column(
                children: [
                  Container(
                  alignment: Alignment.topLeft,
                  padding: EdgeInsets.fromLTRB(100.0, 50.0, 0, 8.0),
                  child: Text("STATISTICS", 
                    style: GoogleFonts.lexend(
                      color: const Color.fromARGB(255, 0, 0, 0),
                      fontSize: 22.0,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),

                const SizedBox(height: 20), 

                Wrap(
                  spacing: 10.0,
                  children: List<Widget>.generate(timePeriods.length, (int index) {
                    return ChoiceChip(
                      selectedColor: const Color.fromARGB(255, 46, 126, 0),
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                      labelStyle: TextStyle(
                        color: indexTimePeriod == index ? Colors.white : Colors.black,
                      ),
                      showCheckmark: false,
                      label: Text('${timePeriods[index]}', 
                        style: GoogleFonts.lexend(
                          fontSize: 18.0,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      selected: indexTimePeriod == index, 
                      onSelected: (bool selected) {
                        setState(() {
                          indexTimePeriod = index;
                        });
                      },
                    );
                  }).toList(),
                ), 

                const SizedBox(height: 20),

                FutureBuilder<List<Match>>(
                future: matchesFuture,
                builder: (context, snapshot) {

                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const CircularProgressIndicator();
                  }

                  if (snapshot.hasError) {
                    return Text('Error: ${snapshot.error}');
                  }

                  if (!snapshot.hasData) {
                    return const Text('No matches found');
                  }

                  final filteredMatches = filterMatchesByDate(
                    snapshot.data!,
                    timePeriods[indexTimePeriod],
                  );

                  return Text(
                    'Matches: ${filteredMatches.length}',
                  );
                },
                ),

                 const SizedBox(height: 15),

                 





                ],
             )
            )
          )
        )
      ),

    ); 
  }
}