/// User socket event constants
class UserEventType {
  UserEventType._();

  static const String online = "friend:online";
  static const String offline = "friend:offline";
  static const String update = "friend:update";
  static const String request = "friend:request";
  static const String accept = "friend:accept";
  static const String block = "friend:block";
  static const String reject = "friend:reject";
  static const String onlineList = "friend:list:online";
}
