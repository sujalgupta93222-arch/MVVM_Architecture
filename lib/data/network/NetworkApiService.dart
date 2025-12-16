import 'dart:convert';
import 'dart:io';


import 'package:http/http.dart';
import 'package:http/http.dart' as http;
import 'package:mvvm/data/app_excaptions.dart';
import 'package:mvvm/data/network/BaseApiService.dart';



class NetworkApiservices extends BaseApiservices{

  //GET API METHOD
  @override
  Future getGetApiResponse(String url) async{
    dynamic responsejson; 
   try{

    final response = await http.get(Uri.parse(url),
    headers: {
      "Content-Type": "application/json",
      "Authorization": "Bearer QpwL5tke4Pnpja7X4"
    }).timeout(const Duration(seconds: 10));

   responsejson =returnResponse(response);
   }on SocketException{   // isko tab use karte ha jab koi ek specific handle karna ho 
    throw FetchdataException('No Internet Connection');

   }
   return responsejson;  //Yeh method JSON decode karta hai
  }

   // POST API METHOD
  @override
  Future getpostApiResponse(String url, dynamic data) async{
    dynamic responsejson;
     
   try{

    Response response =  await post(
      Uri.parse(url),
      body: data
    ).timeout(Duration(seconds: 10));

   responsejson =returnResponse(response);
   }on SocketException{
    throw FetchdataException('No Internet Connection');

   }
   return responsejson;
  }

  //returnResponse()
  dynamic returnResponse(http.Response response){
    switch(response.statusCode){
      case 200:
      dynamic responsejson = jsonDecode(response.body);
      return responsejson;
      case 400:
      throw BadrequestException(response.body.toString());
      case 500:
      case 404:
      throw UnauthorisedException(response.body.toString());
      default:
      throw FetchdataException('Error occured while communicating with server'+
      ' with status code '+ response.statusCode.toString());
      
    }
  }
}

/*
Ye class MVVM me API ka pura system handle karti hai — API call, JSON decode, error handling, timeout — sab ek jagah.
*/

// -----------         Explanation of all NetworkApiService File      ------------- //

/*
Bro ye **NetworkApiServices** class MVVM architecture ka **सबसे important part** hota hai.
Isme **API calling + Error Handling + JSON Conversion** sab hota hai.

Main isko **line-by-line**, **flow-wise**, aur **MVVM architecture ke hisaab se** explain karta hoon.
Tu 100% samajh jayega ki ye code kyu banate hain aur kya use ho raha hai 🔥

---

# 🔥 **Full Code Explanation (Simple WhatsApp Style)**

---

# ⭐ PART 1 — Class Definition

```dart
class NetworkApiservices extends BaseApiservices {
```

✔ Ye class **BaseApiServices** ko extend kar rahi hai
✔ BaseApiServices ek abstract class hoti hai jisme methods define hote hain:

```
Future<dynamic> getGetApiResponse(url)
Future<dynamic> getPostApiResponse(url, data)
```

**Yeh class unhi methods ka implementation de rahi hai.**

---

# ⭐ PART 2 — GET API METHOD

```dart
Future<dynamic> getGetApiResponse(String url) async {
  dynamic responsejson;
  try {
    final response = await http.get(Uri.parse(url)).timeout(Duration(seconds: 10));
    responsejson = returnResponse(response);
  } on SocketException {
    throw FetchdataException('No Internet Connection');
  }
  return responsejson;
}
```

## ✔ Step-by-Step What Happens?

### 1️⃣ `http.get()`

→ Given URL se API call hoti hai

### 2️⃣ `.timeout(Duration(seconds:10))`

→ Agar 10 sec tak response nahi aaya → error throw karega
(Yeh app ko dead request se bachata hai)

### 3️⃣ `returnResponse(response)`

→ Yeh method JSON decode karta hai
→ Status code ke according error ya data return karta hai

### 4️⃣ `on SocketException`

→ Internet nahi ho to yeh error throw karta:

```
FetchdataException('No Internet Connection')
```

### 5️⃣ Return final response

Data ViewModel tak jayega.

---

# ⭐ PART 3 — POST API METHOD

```dart
Future<dynamic> getpostApiResponse(String url, dynamic data) async {
  dynamic responsejson;
  try {
    Response response = await http.post(
      Uri.parse(url),
      body: data
    ).timeout(Duration(seconds: 10));

    responsejson = returnResponse(response);
  } on SocketException {
    throw FetchdataException('No Internet Connection');
  }
  return responsejson;
}
```

## ✔ POST method me kya hota hai?

* `http.post()` → server ko data bhejta hai
* Same timeout
* Same response handler
* Same error catching

Yani **GET aur POST dono ka ek hi flow** hai.

---

# ⭐ PART 4 — returnResponse()

```dart
dynamic returnResponse(http.Response response) {
  switch (response.statusCode) {
    case 200:
      dynamic responsejson = jsonDecode(response.body);
      return responsejson;

    case 400:
      throw BadrequestException(response.body.toString());

    case 404:
      throw UnauthorisedException(response.body.toString());

    case 500:
      throw InvalidinputException(response.body.toString());

    default:
      throw FetchdataException("Error occurred while communicating with server with status code ${response.statusCode}");
  }
}
```

Yeh pura API response ka **brain** hai 🧠
Is method me:

---

## ✔ 1️⃣ Success response (200)

```dart
jsonDecode(response.body)
```

→ JSON string ko Map/List me convert karta hai
→ Return to ViewModel

---

## ✔ 2️⃣ 400 — Bad Request

```dart
throw BadrequestException(...)
```

→ Jab tum API ko galat data bhejte ho
Example: missing parameters

---

## ✔ 3️⃣ 404 — Unauthorized

```dart
throw UnauthorisedException(...)
```

→ Jab token invalid ho
→ User login nahi
→ Access blocked

---

## ✔ 4️⃣ 500 — Server Error

```dart
throw InvalidinputException(...)
```

→ Jab server fail ho gaya
→ Or input wrong ho

---

## ✔ 5️⃣ Default → Any other error

```dart
throw FetchdataException(...)
```

---

# ⭐ WHY THIS CODE IS WRITTEN (Purpose)?

### ✔ Clean MVVM structure

API code ViewModel me nahi likhna chahiye
Isliye **Network layer** alag banate hain.

---

### ✔ Centralized Error Handling

Har jagah try/catch likhne ki zaroorat nahi
Ek hi class me saare API errors catch hote hain.

---

### ✔ Reusable GET/POST services

App me 50 APIs ho sakti hain
Har bar code copy-paste nahi karna
Is class ko call karna hota hai.

---

### ✔ JSON decode in one place

Har API response ke liye JSON parsing alag nahi
Ek hi method me sab handle hota hai.

---

### ✔ Safe API calling

* Timeout
* Internet check
* Exception throw
* Status code handling

---

# ⭐ WHAT IS USED IN THIS CODE?

| Code                 | Why used                  |
| -------------------- | ------------------------- |
| `http.get/post`      | API request               |
| `timeout()`          | Avoid infinite wait       |
| `SocketException`    | No internet error         |
| `jsonDecode()`       | Convert JSON to Map/List  |
| `Exception classes`  | Custom error handling     |
| `super`              | Parent constructor call   |
| `dynamic`            | Unknown API response type |
| `switch(statusCode)` | Error differentiation     |

---

# ⭐ FINAL SUMMARY (1 line)

👉 **Ye class MVVM me API ka pura system handle karti hai — API call, JSON decode, error handling, timeout — sab ek jagah.**

---

Bro agar chaahe to main iska **full diagram** bhi bana dunga
ya
MVVM ka **Network → Repository → ViewModel → UI flow** explain kar dunga.

Bas bol: **“bro API flow diagram de”**.

*/