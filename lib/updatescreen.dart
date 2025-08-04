import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'package:todoapp/model/todo.dart';
import 'package:todoapp/provider/TodoProvider.dart';

class Updatescreen extends StatefulWidget {
  const Updatescreen({super.key,required this.todo});

final Todo todo;
  @override
  State<Updatescreen> createState() => _MyWidgetState();

}

class _MyWidgetState extends State<Updatescreen> {

     final _formKey = GlobalKey<FormState>();
   String _title ="";
   String _created_by = "";
   String _description = "";
   String _pathname ="";
   XFile? imagefile;
   bool isLoading = false;

  @override
   void initState() {
    setState(() {
      _title = widget.todo.title!;
      _created_by = widget.todo.created_by ?? "";
    _description = widget.todo.description ?? "";
    _pathname = widget.todo.path_name ?? "";  
    });

    super.initState();
   }
    


 void imagepicker() async{
  XFile?  image = await ImagePicker().pickImage(source: ImageSource.gallery);
    if(image != null){
      setState(() {
        imagefile = image;
       
      });
  }
 }


 void _onedit() async {
  if (_formKey.currentState!.validate()) {
    setState(() {
      isLoading = true;
    });
    _formKey.currentState!.save();

    try {
      await context.read<Todoprovider>().Updatetodolist(
        id: widget.todo.id!,
        title: _title,
        created_by: _created_by,
        description: _description,
        imagefile: imagefile,
      );

      Navigator.pop(context); // Only pop if success
    } catch (e) {
      debugPrint("❌ Save failed: $e");
      // ignore: use_build_context_synchronously
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Failed to create TODO")),
      );
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }
}



  @override
  Widget build(BuildContext context) {
    return Scaffold(

      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        backgroundColor: Theme.of(context).primaryColorDark,
        foregroundColor: Theme.of(context).primaryColorLight,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FlutterLogo(size: 30),
            SizedBox(width: 6),
            Text(
              "flutterlaravel",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Stack(
          alignment: Alignment.topCenter,
          children: [
            Container(
            padding: const EdgeInsets.all(20),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  
                    if(imagefile != null)
                  Container(
                    alignment: Alignment.center,
                    margin: EdgeInsets.only(bottom: 8),
                    width: MediaQuery.of(context).size.width*1,
                    child: SizedBox(
                      width: MediaQuery.of(context).size.width * 0.4,
                      child: Card(
                        child: Image.file(File(imagefile!.path),fit: BoxFit.cover,),
                      )
                    ),
                  )else 
                  Container(
                    alignment: Alignment.center,
                    margin: EdgeInsets.only(bottom: 8),
                    width: MediaQuery.of(context).size.width*1,
                    child: SizedBox(
                      width: MediaQuery.of(context).size.width * 0.4,
                      child: Card(
                        child: Image.network("http://10.0.2.2:8000$_pathname",fit: BoxFit.cover,),
                      )
                    ),
                  ),
                  
                  
          
          
                  TextFormField(
                    decoration: const InputDecoration(
                      labelText: 'Title',
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(10)),
                        borderSide: BorderSide(color: Colors.grey, width: 1),
                      ),
          
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(10)),
                        borderSide: BorderSide(color: Colors.blue, width: 2),
                      ),
          
                      errorBorder:   OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(10)),
                        borderSide: BorderSide(color: Colors.red, width: 2),
                      ),
          
                      prefixIcon:  Icon(Icons.book_rounded,size: 24, color: Colors.grey),
                      hintText: 'Enter the title',
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter a title';
                      }
                      return null;
                    },
                    initialValue: _title,
                    onSaved: (value) {
                   _title = value ?? '';
  },
                  ),
                  SizedBox(height: 20),
          
                   TextFormField(
                    decoration: const InputDecoration(
                      labelText: 'created_by',
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(10)),
                        borderSide: BorderSide(color: Colors.grey, width: 1),
                      ),
          
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(10)),
                        borderSide: BorderSide(color: Colors.blue, width: 2),
                      ),
          
                      errorBorder:   OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(10)),
                        borderSide: BorderSide(color: Colors.red, width: 2),
                      ),
          
                      prefixIcon:  Icon(Icons.person,size: 24, color: Colors.grey),
                      hintText: 'Enter the creater',
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter Created By';
                      }
                      return null;
                    },
                    initialValue: _created_by,
                    onSaved: (value) {
                   _created_by = value ?? '';
  },
                  ),
                  SizedBox(height: 20),
          
          
                TextFormField(
                  maxLines: 3,
                    decoration: const InputDecoration(
                      labelText: 'description',
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(10)),
                        borderSide: BorderSide(color: Colors.grey, width: 1),
                      ),
          
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(10)),
                        borderSide: BorderSide(color: Colors.blue, width: 2),
                      ),
          
          
                      hintText: 'Enter the description',
                    ),
                    initialValue: _description,
                    onSaved: (value) {
                    _description = value ?? '';
  },
                    
                ),
                  SizedBox(height: 20),
                  
                  const SizedBox(height: 20),
                  Row( crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                    FilledButton( style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(5)
                    )
                    
                  ),
                    onPressed:(){
                      _onedit();
                    },
                  child: Text('Update',
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.white,
                    ),
                    )
                  ),
          
                  const SizedBox(width: 20,),
          
                  FilledButton( style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(5)
                    )
                  ),
                    onPressed: (){
                    imagepicker();
                     
                    }, 
                  child: Text('Change Image',
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.white,
                    ),
                    )
                  ),
          
                  ],),
                  
                  
                ],
              )
            
            ),
          ),
         if(isLoading)
            Positioned(child: CircularProgressIndicator(
              color: Colors.blue,  ),),
        ]),
      ),
    );
  }
}