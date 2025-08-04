import 'dart:convert';
import 'dart:io';

import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';

import 'package:todoapp/model/todo.dart';

class Todoprovider extends ChangeNotifier {

  List<Todo> todos = [];

Future <void> gettodolist()async {
  Uri url = Uri.parse("http://10.0.2.2:8000/api/todo");
  try {
    
    http.Response response = await http.get(url);
    if(response.statusCode == 200){
     Map<String, dynamic> result = json.decode(response.body);
    todos = List<Todo>.from(result["data"].map((value) => Todo.fromJson(value)));
      // notifyListeners();
    } else {
      throw Exception("Failed to load todos");
    }
  } catch (error) {
    debugPrint("Error fetching todos: $error");
  }

  notifyListeners();
}

Future <void> creatTODOlist({required String title,required String created_by ,
                             required String description,required XFile imagefile})
 async{
 
 Uri url = Uri.parse("http://10.0.2.2:8000/api/todo");

 File file = File(imagefile.path);
 Uint8List byte = await file.readAsBytes();

  try {
    http.MultipartRequest request = http.MultipartRequest('POST', url)
      ..fields['title'] = title
      ..fields['created_by'] = created_by
      ..fields['description'] = description
      ..files.add(http.MultipartFile.fromBytes('imageFile', byte, filename: imagefile.name));
      request.headers.addAll({
      "Accept": "application/json",
      
});
    http.StreamedResponse response = await request.send();
    
   if (response.statusCode == 200) {
  String responseStream = await response.stream.bytesToString();
  todos.insert(0, Todo.fromJson(json.decode(responseStream)['data']));
} else {
  String responseStream = await response.stream.bytesToString();
  debugPrint("❌ Failed to create todo");
  debugPrint("Status Code: ${response.statusCode}");
  debugPrint("Response Body: $responseStream");
  throw Exception("Failed to create todo");
}

  } catch (error) {
    debugPrint("Error creating todo: $error");
  }
  
  notifyListeners();

}


Future <void> Updatetodolist({required int id, required String title,required String created_by ,
                             required String description,required XFile? imagefile})
 async{
 
 Uri url = Uri.parse("http://10.0.2.2:8000/api/todo/$id");

  // Convert the image file to bytes  
  try {
    http.MultipartRequest request = http.MultipartRequest('POST', url)
      ..fields['title'] = title
      ..fields['created_by'] = created_by
      ..fields['description'] = description;

      if (imagefile != null) {
         File file = File(imagefile.path);
           Uint8List byte = await file.readAsBytes();
        request.files.add(http.MultipartFile.fromBytes('imageFile', byte, filename: imagefile.name));
        
            request.headers.addAll({
      "Accept": "application/json",
      
});
      }
        // Only add the image file if it is not nul
    http.StreamedResponse response = await request.send();
    
   if (response.statusCode == 200) {
  String responseStream = await response.stream.bytesToString();
  todos.insert(0, Todo.fromJson(json.decode(responseStream)['data']));
  int indexoftodo = todos.indexWhere((todo) => todo.id == id);
  todos[indexoftodo] = Todo.fromJson(json.decode(responseStream)['data']);
} else {
  String responseStream = await response.stream.bytesToString();
  debugPrint("❌ Failed to create todo");
  debugPrint("Status Code: ${response.statusCode}");
  debugPrint("Response Body: $responseStream");
  throw Exception("Failed to create todo");
}

  } catch (error) {
    debugPrint("Error creating todo: $error");
  }
  
  notifyListeners();

}



Future <void> deletetodolist(int id)async {
  Uri url = Uri.parse("http://10.0.2.2:8000/api/todo/$id");
  try {
    
    http.Response response = await http.delete(url);
    if(response.statusCode == 200){
    
    int indexoftodo = todos.indexWhere((todo) => todo.id == id);
  todos.removeAt(indexoftodo);
      // notifyListeners();
    } else {
      throw Exception("Failed to load todos");
    }
  } catch (error) {
    debugPrint("Error fetching todos: $error");
  }

  notifyListeners();
}

}