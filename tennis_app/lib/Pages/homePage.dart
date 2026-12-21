import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter/cupertino.dart';
import 'package:tennis_app/services/match_services.dart';

class HomePage extends StatefulWidget{
  const HomePage({super.key, required this.title});
  final String title;

  @override
  State<HomePage> createState() =>_HomePageState();
}

class _HomePageState extends State<HomePage>{
  String? name; 
  int? numMatchesPlayed;  
  int? winRate;
  int? winStreak; 
  int? firstServePercentageTotal; 

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    final args = ModalRoute.of(context)!.settings.arguments
        as Map<String, dynamic>;

    name = args['name'];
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
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 5),
                    child: Row(
                      children: [
                        Text("Tennis",
                          style: GoogleFonts.lexend(
                            color: const Color.fromARGB(255, 46, 126, 0),
                            fontSize: 30.0,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Text("Tracker",
                          style: GoogleFonts.lexend(
                            color: Colors.black,
                            fontSize: 30.0,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                        
                  const SizedBox(height: 20),
                        
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 5),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Welcome back, $name",
                          style: GoogleFonts.lexend(
                            color: Colors.black,
                            fontSize: 30.0,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        
                        Text("Here's how your game is trending",
                          style: GoogleFonts.lexend(
                            color: Colors.grey,
                            fontSize: 22.0,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        
                        const SizedBox(height: 20),
                        
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            FilledButton(
                              style: TextButton.styleFrom(
                                backgroundColor: const Color.fromARGB(255, 46, 126, 0), 
                                fixedSize: const Size(350, 60), 
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              onPressed: () {
                                Navigator.pushNamed(context, '/addMatchDetailsPage');
                              },
                              child: Text("+ Log Match",
                                style: GoogleFonts.lexend(
                                  color: Colors.white,
                                  fontSize: 20.0,
                                  fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
              
                              const SizedBox(width: 15),
              
                              FilledButton(
                              style: TextButton.styleFrom(
                                backgroundColor: Colors.white, 
                                fixedSize: const Size(350, 60), 
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                side: const BorderSide(
                                  color: Colors.grey, // Border color
                                  //width: 2.0,         // Border thickness
                                ),
                              ),
                              onPressed: () {
                                Navigator.pushNamed(context, '/statsPage');
                              },
                              child: Text("View Stats",
                                style: GoogleFonts.lexend(
                                  color: Colors.black,
                                  fontSize: 20.0,
                                  fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                          ],
                        ), 
              
                        const SizedBox(height: 40),

                        Text("OVERVIEW",
                          style: GoogleFonts.lexend(
                            color: Colors.grey,
                            fontSize: 20.0,
                            fontWeight: FontWeight.w400,
                          ),
                        ),

                        const SizedBox(height: 10),

                        Row(
                          children: [
                            Container(
                              width: 350,
                              height: 110,
                              padding: EdgeInsets.all(15),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                color: Colors.white,
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text("$numMatchesPlayed",
                                    style: GoogleFonts.lexend(
                                      color: Colors.black,
                                      fontSize: 25.0,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),

                                  const SizedBox(height: 5),

                                  Text("Matches played",
                                    style: GoogleFonts.lexend(
                                      color: Colors.grey,
                                      fontSize: 20.0,
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ),

                                ],
                              )
                            ), 
                            
                            const SizedBox(width: 15),

                            Container(
                              width: 350,
                              height: 110,
                              padding: EdgeInsets.all(15),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                color: Colors.white,
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text("$winRate%",
                                    style: GoogleFonts.lexend(
                                      color: Colors.black,
                                      fontSize: 25.0,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),

                                  const SizedBox(height: 5),

                                  Text("Win rate",
                                    style: GoogleFonts.lexend(
                                      color: Colors.grey,
                                      fontSize: 20.0,
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ),

                                ],
                              )
                            )

                          ],
                        ), 

                        const SizedBox(height: 10),

                        Row(
                          children: [
                            Container(
                              width: 350,
                              height: 110,
                              padding: EdgeInsets.all(15),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                color: Colors.white,
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text("$winStreak",
                                    style: GoogleFonts.lexend(
                                      color: Colors.black,
                                      fontSize: 25.0,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),

                                  const SizedBox(height: 5),

                                  Text("Current win streak",
                                    style: GoogleFonts.lexend(
                                      color: Colors.grey,
                                      fontSize: 20.0,
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ),

                                ],
                              )
                            ), 
                            
                            const SizedBox(width: 15),

                            Container(
                              width: 350,
                              height: 110,
                              padding: EdgeInsets.all(15),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                color: Colors.white,
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text("$firstServePercentageTotal%",
                                    style: GoogleFonts.lexend(
                                      color: Colors.black,
                                      fontSize: 25.0,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),

                                  const SizedBox(height: 5),

                                  Text("1st serve %",
                                    style: GoogleFonts.lexend(
                                      color: Colors.grey,
                                      fontSize: 20.0,
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ),

                                ],
                              )
                            )

                          ],
                        ), 

                         const SizedBox(height: 30),

                        //  Text("PERFORMANCE TREND",
                        //     style: GoogleFonts.lexend(
                        //       color: Colors.grey,
                        //       fontSize: 20.0,
                        //       fontWeight: FontWeight.w400,
                        //     ),
                        //   ),


                      ],
                    ),
                  ),
                ],
              ),
            )
          ),
        ) 
      )
    );
  }
}