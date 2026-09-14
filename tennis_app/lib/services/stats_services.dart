import 'package:tennis_app/models/match.dart'; 
import 'package:intl/intl.dart';

List<Match> filterMatchesByDate(List<Match> matches, String timePeriod){
  List<Match> filteredList = []; 
  DateTime now = DateTime.now();

  if (timePeriod == "This Year"){
    for (int i = 0; i < matches.length; i++){
      if (matches[i].date.year == now.year){
        filteredList.add(matches[i]); 
      }
    }
  } else if (timePeriod == "This Month"){
    for (int i = 0; i < matches.length; i++){
      if (matches[i].date.month == now.month && matches[i].date.year == now.year){
        filteredList.add(matches[i]); 
      }
    }
  } else if (timePeriod == "Today")  {
    for (int i = 0; i < matches.length; i++){
      if (matches[i].date.day == now.day && matches[i].date.month == now.month && matches[i].date.year == now.year){
        filteredList.add(matches[i]); 
      }
    }
  } else {
    filteredList = matches; 
  }

  return filteredList; 

}