import 'package:flutter/material.dart';
import 'package:jiffy/jiffy.dart';
import 'package:page_transition/page_transition.dart';
import 'package:provider/provider.dart';
import 'package:todoapp/createscreen.dart';
import 'package:todoapp/model/todo.dart';
import 'package:todoapp/provider/TodoProvider.dart';
import 'package:todoapp/updatescreen.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});


  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {

 @override
 void initState() {
  
   Future.microtask(()=> {
     Provider.of<Todoprovider>(context, listen: false).gettodolist()
   });
    super.initState();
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
            FlutterLogo(
              size: 30,
            ),
          
            Text("flutterlaravel",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
      
     body: RefreshIndicator(onRefresh:() async {
       await Provider.of<Todoprovider>(context, listen: false).gettodolist();
     },
       child: Consumer<Todoprovider>(builder: (BuildContext context ,Todoprovider todoprovider,widget) {
          return ListView.builder(itemCount: todoprovider.todos.length,itemBuilder: (BuildContext context , int  index) {
            Todo todo = todoprovider.todos[index];
            return Card(
              elevation: 2,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
       
                  Container(
                    width: MediaQuery.of(context).size.width * 0.25,
                    // height: MediaQuery.of(context).size.height * 0.15,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.only(topLeft: Radius.circular(10), bottomLeft: Radius.circular(10)),
                      color: Colors.grey.shade200,
                    ),
                    child: Container(decoration: BoxDecoration(border: Border.all() ),
                      child: Image.network("http://10.0.2.2:8000${todo.path_name}",
                      fit: BoxFit.cover, ),
                    )
                  ),
                  Container(
                    width: MediaQuery.of(context).size.width * 0.65,
                    padding: EdgeInsets.all(6),
                    child: Column(  crossAxisAlignment: CrossAxisAlignment.start,
                      children: [ 
                      Text("${todo.title}",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          
                        ),
                        maxLines: 1,
                       
                      ),
              
                      SizedBox(height: 5,),
                      Text(todo.description ?? "No description provided",
                        style: TextStyle(
                          fontSize: 14,
                        ),
                        maxLines: 3,
                      ),
                      SizedBox(height: 5,),
                      // ignore: valid_regexps
                      Text("${todo.created_by}.${Jiffy.parseFromDateTime(todo.created_at).fromNow().replaceFirst(RegExp(r'(^an)|(^a)'), "1")}",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w300
                        ),
                        maxLines: 1,
                      ),
                     
                    ],),
                  ),
                  Container(
                    width: MediaQuery.of(context).size.width * 0.05,
                  alignment: Alignment.center,
                    child: PopupMenuButton<void Function()>(itemBuilder: (context) {
                      return [
                        PopupMenuItem(
                          child: ListTile(
                            titleTextStyle: TextStyle(
                              fontSize: 18, color: Colors.black,
                            ),
                            leading: Icon(Icons.edit),
                            title: Text("Update"),
                         
                          ),
                          onTap: () {
                            Future.delayed(const Duration(milliseconds: 500), () {
            Navigator.push(context,PageTransition(type: PageTransitionType.rightToLeft,
             child: Updatescreen(todo: todo), duration: const Duration(milliseconds: 700))
              
            );
          });
                          },
         
                      ),
                      PopupMenuDivider(),
                    PopupMenuItem(
                          child: ListTile(
                            titleTextStyle: TextStyle(
                              fontSize: 18, color: const Color.fromARGB(255, 208, 11, 11),
                            ),
                            leading: Icon(Icons.delete, color: const Color.fromARGB(255, 208, 11, 11),),
                            title: Text("Delete"),
                         
                          ),
                          onTap: () {
                            showDeleteConfirmDialog(todo.id!);
                            
                          },
         
                      ),
                      
                      ];
                    }),
                    )
                    ,
                    
                
                ],
         
              ),
         
            );
             
          });
       }
       
       ),
     ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Future.delayed(const Duration(milliseconds: 500), () {
            Navigator.push(context,PageTransition(type: PageTransitionType.bottomToTop,
             child: const Mycreate(), duration: const Duration(milliseconds: 700))
              
            );
          });
        },
        tooltip: 'Increment',
        child: const Icon(Icons.add),
        backgroundColor: Colors.lightBlue,

        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(40),
        ),)
    );

    
  }
  Future<void> showDeleteConfirmDialog(int id) async {
  return showDialog<void>(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        title: Text('Confirm Delete'),
        content: Text('Are you sure you want to delete this todo?'),
        actions: <Widget>[
          TextButton(
            child: Text('Cancel'),
            onPressed: () => Navigator.of(context).pop(),
          ),
          TextButton(
            child: Text('Delete', style: TextStyle(color: Colors.red)),
            onPressed: () {
              context.read<Todoprovider>().deletetodolist(id).whenComplete(() {
                Navigator.of(context).pop(); // Close dialog
              });
              // Close dialog
             // Call the delete action
            },
          ),
        ],
      );
    },
  );
}


  
}