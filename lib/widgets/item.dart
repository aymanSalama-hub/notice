import 'package:flutter/material.dart';

class Item extends StatelessWidget {
  const Item({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () async {
        await bottomSheet(context);
      },
      child: Container(
        width: double.infinity,
        height: 100,
        padding: EdgeInsets.symmetric(vertical: 4),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ListTile(
              leading: Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: Colors.purple,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(Icons.note, color: Colors.white, size: 25),
              ),
              title: Text(
                'Test',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              subtitle: Text(
                '22:26',
                style: TextStyle(fontSize: 14, color: Colors.grey[700]),
              ),
              trailing: IconButton(
                onPressed: () async {
                  await dialog(context);
                },
                icon: Icon(Icons.more_vert, color: Colors.grey[700]),
              ),
            ),
            //SizedBox(height: 5),
            Padding(
              padding: const EdgeInsets.only(left: 14),
              child: Text(
                'This is a test note.',
                style: TextStyle(fontSize: 14, color: Colors.grey[800]),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

Future<dynamic> bottomSheet(BuildContext context) {
  return showModalBottomSheet(
    context: context,
    builder:
        (context) => Container(
          padding: EdgeInsets.all(16),
          height: 200,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20),
            ),
          ),
          child: Column(
            children: [
              Container(
                width: 50,
                height: 5,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              SizedBox(height: 20),
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 161, 215, 213),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: ListTile(
                  leading: Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: Color.fromARGB(255, 88, 130, 128),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(
                      Icons.edit_outlined,
                      color: const Color.fromARGB(255, 13, 74, 81),
                      size: 25,
                    ),
                  ),
                  title: Text(
                    'تعديل الملاحظة',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: const Color.fromARGB(255, 13, 74, 81),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 20),
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 205, 137, 131),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: ListTile(
                  leading: Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: Color.fromARGB(255, 212, 73, 65),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(
                      Icons.delete_outline,
                      color: const Color.fromARGB(255, 152, 17, 17),
                      size: 25,
                    ),
                  ),
                  title: Text(
                    'حذف الملاحظة',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: const Color.fromARGB(255, 152, 17, 17),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
  );
}

Future dialog(BuildContext context) {
  return showDialog(
    context: context,
    builder:
        (context) => AlertDialog(
          title: Column(
            children: [
              Row(
                children: [
                  Icon(Icons.warning_outlined, color: Colors.red),
                  SizedBox(width: 10),
                  Text('تأكيد الحذف', style: TextStyle(color: Colors.red)),
                ],
              ),
              SizedBox(height: 10),
              Text(
                'هل أنت متأكد من حذف هذه الملاحظة؟',
                style: TextStyle(fontSize: 14),
              ),
              Text(
                'لا يمكن التراجع عن هذا الإجراء.',
                style: TextStyle(fontSize: 14),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text('إلغاء'),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text('حذف', style: TextStyle(color: Colors.red)),
            ),
          ],
        ),
  );
}
