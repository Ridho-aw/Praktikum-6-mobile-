import 'package:flutter/material.dart';
import 'package:jurnal_modul_6/tech_model.dart';

class MyWidget extends StatefulWidget {
  const new({super.key});

  @override
  State<MyWidget> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<MyWidget> {
  List<TechModel> dataTech = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: dataTech.isEmpty ? Container(): ListView.builder(
        itemCount: dataTech.length,
        itemBuilder: (context, index) {
          TechModel item = dataTech[index];
          return ListTile(
            leading: CircleAvatar(backgroundColor: Color(item.color!)),
            title: Text("Platform: ${item.name}"),
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text("${item.name} Clicked"),
                  duration: Duration(seconds: 2), 
                ),
              );
            },
            subtitle: Column(
              children: [
                Text("Platform: ${item.platform} | Lang: ${item.lang}"),
                Text("${item.date?.day}/${item.date?.month}/${item.date?.year}"),
              ],
            ),
          );
        },
      ),

      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.accessible_forward),
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text("FAB Clicked"),
              action: SnackBarAction(
                label: "Add",
                onPressed: () {
                  _showAddFormDialog(context);
                },
              ),
              duration: Duration(seconds: 3),
            ),
          );
        },
      ),
    );
  }

  void _showAddFormDialog(BuildContext context) {
    final nameController = TextEditingController();
    final platformController = TextEditingController();
    final langController = TextEditingController();

    DateTime? selectedDate = null;
    int? selectedColors = null;

    List<Color> _listWarna = [
      Colors.red,
      Colors.deepPurple,
      Colors.blue,
      Colors.green,
      Colors.greenAccent,
      Colors.black,
      Colors.indigo,
    ];

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return Dialog(
              backgroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  Text("Add New Tech"),
                  TextField(
                    controller: nameController,
                    decoration: InputDecoration(hintText: "Tech Name"),
                  ),

                  TextField(
                    controller: platformController,
                    decoration: InputDecoration(hintText: "Platform"),
                  ),

                  TextField(
                    controller: langController,
                    decoration: InputDecoration(hintText: "Lang"),
                  ),

                  Row(
                    children: [
                      Text(
                        selectedDate == null
                            ? "No Date Selected"
                            : "${selectedDate?.day}/${selectedDate?.month}/${selectedDate?.year}",
                      ),
                      OutlinedButton(
                        onPressed: () async {
                          final DateTime? picked = await showDatePicker(
                            context: context,
                            initialDate: DateTime.now(),
                            firstDate: DateTime(999),
                            lastDate: DateTime(9999),
                          );
                          if (picked != null) {
                            setDialogState(() {
                              selectedDate = picked;
                            });
                          }
                        },
                        child: Text("Select Date"),
                      ),
                    ],
                  ),

                  DropdownButtonFormField<Color>(
                    items: _listWarna.map((Color color) {
                      return DropdownMenuItem<Color>(
                        value: color,
                        child: Row(
                          children: [
                            Container(
                              width: 20,
                              height: 20,
                              decoration: BoxDecoration(color: color),
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                    onChanged: (color) {
                      setDialogState(() {
                        selectedColors = color?.value;
                      });
                    },
                  ),

                  Row(
                    children: [
                      TextButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        child: Text("Cancel"),
                      ),

                      FilledButton(
                        onPressed: () {
                          if (nameController.text.isEmpty) {
                            return;
                          }
                          if (langController.text.isEmpty) {
                            return;
                          }
                          if (platformController.text.isEmpty) {
                            return;
                          }
                          if (selectedColors == null) {
                            return;
                          }
                          if (selectedDate == null) {
                            return;
                          }

                          setState(() {
                            dataTech.add(
                              TechModel(
                                name: nameController.text,
                                platform: platformController.text,
                                lang: langController.text,
                                date: selectedDate,
                                color: selectedColors,
                              ),
                            );
                          });
                          Navigator.pop(context);
                        },
                        child: Text("Save"),
                      ),
                    ],
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}
