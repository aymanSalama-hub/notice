import 'package:flutter/material.dart';
import 'package:notearb_app/model/note.dart';
import 'package:notearb_app/screens/add_note.dart';
import 'package:notearb_app/widgets/item.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    List<Note> notes = [
      Note(
        title: 'title',
        content: 'content',
        dateCreated: DateTime.now(),
        dateModified: DateTime.now(),
      ),
    ]; //
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        backgroundColor: Color.fromARGB(255, 67, 5, 64),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => AddNote()), //AddNote()),
          );
        },
        child: Icon(Icons.add),
      ),
      appBar: customAppBar(),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color.fromARGB(255, 219, 212, 219),
              Color.fromARGB(255, 159, 116, 154),
            ],
          ),
        ),
        child:
            notes.isNotEmpty
                ? ListView.separated(
                  padding: EdgeInsets.all(12),
                  itemBuilder: (context, index) => Item(),
                  separatorBuilder: (context, index) => SizedBox(height: 12),
                  itemCount: notes.length,
                )
                : Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CircleAvatar(
                        backgroundColor: Color.fromARGB(255, 152, 105, 146),
                        radius: 65,
                        child: Icon(
                          Icons.note_add_outlined,
                          size: 80,
                          color: Color.fromARGB(255, 94, 24, 84),
                        ),
                      ),
                      SizedBox(height: 20),
                      Text(
                        'لا توجد ملاحظات',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                      Text(
                        'إبدأ بإضافة ملاحظتك الأولى',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                          color: Colors.grey[700],
                        ),
                      ),
                      Text(
                        'واحتفظ بأفكارك المهمة',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                          color: Colors.grey[700],
                        ),
                      ),
                    ],
                  ),
                ),
      ),
    );
  }
}

PreferredSize customAppBar() {
  return PreferredSize(
    preferredSize: Size.fromHeight(120),
    child: ClipRRect(
      borderRadius: BorderRadius.only(
        bottomLeft: Radius.circular(20),
        bottomRight: Radius.circular(20),
      ),
      child: AppBar(
        toolbarHeight: 120,
        backgroundColor: const Color.fromARGB(255, 67, 5, 64),
        title: Container(
          width: double.infinity,

          decoration: BoxDecoration(borderRadius: BorderRadius.circular(20)),
          alignment: Alignment.centerRight,
          child: Column(
            children: [
              Text(
                'ملاحظاتي',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 8),
              TextField(
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.white,
                  hintText: 'البحث في الملاحظات',
                  hintStyle: TextStyle(color: Colors.grey[300]),
                  prefixIcon: Icon(Icons.search, color: Colors.grey[300]),

                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
