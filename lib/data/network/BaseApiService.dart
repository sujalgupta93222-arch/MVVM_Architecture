abstract class BaseApiservices {
  Future<dynamic> getGetApiResponse(String url);

   Future<dynamic> getpostApiResponse(String url, dynamic data);
}


/*
BaseApiServices = Architecture ka RULEBOOK (contract) jo ensure karta hai ki tumhare app me saare API services same structure follow kare.




BaseApiServices (rules)
       ↑
       |
NetworkApiServices (implements rules)
       ↑
       |
Repository (calls BaseApiServices)
       ↑
       |
ViewModel

*/





