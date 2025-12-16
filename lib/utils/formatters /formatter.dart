import 'package:intl/intl.dart';

class KFormatter{
  static String dateFormatter(DateTime date){
    return DateFormat('dd-MMM-yyyy').format(date);
  }
}