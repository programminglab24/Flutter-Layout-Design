import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class BUCSE8 extends StatefulWidget {
  const BUCSE8({Key? key}) : super(key: key);

  @override
  State<BUCSE8> createState() => _BUCSE8State();
}

class _BUCSE8State extends State<BUCSE8> {
  // TextEditingController nameController = TextEditingController();
  // TextEditingController rollController = TextEditingController();
  // TextEditingController cgpaController = TextEditingController();
  String studentName = "";
  List<Map<String, dynamic>> cse_students = [
    {'name': 'Shariful', 'roll': '21CSE049', 'isFav': false, 'cgpa': 3.75},
    {'name': 'Maria', 'roll': '21CSE005', 'isFav': false, 'cgpa': 3.85},
    {'name': 'Emon', 'roll': '21CSE027', 'isFav': false, 'cgpa': 3.55},
    {'name': 'Ramisa', 'roll': '21CSE046', 'isFav': false, 'cgpa': 3.95},
    {'name': 'Tahira', 'roll': '21CSE015', 'isFav': false, 'cgpa': 3.65},
    {'name': 'Sahad', 'roll': '21CSE026', 'isFav': true, 'cgpa': 3.45},
    {'name': 'Shariful', 'roll': '21CSE049', 'isFav': false, 'cgpa': 3.75},
    {'name': 'Maria', 'roll': '21CSE005', 'isFav': false, 'cgpa': 3.85},
    {'name': 'Emon', 'roll': '21CSE027', 'isFav': false, 'cgpa': 3.55},
    {'name': 'Mosarraf', 'roll': '21CSE046', 'isFav': false, 'cgpa': 3.95},
    {'name': 'Tahira', 'roll': '21CSE015', 'isFav': false, 'cgpa': 3.65},
    {'name': 'Sahad', 'roll': '21CSE026', 'isFav': true, 'cgpa': 3.45},
    {'name': 'Shariful', 'roll': '21CSE049', 'isFav': false, 'cgpa': 3.75},
  ];
  int countFav() {
    var count = cse_students.where((student) {
      return (student['isFav'] == true);
    });
    print("count: ${count.length}");
    return count.length;
  }

  @override
  void initState() {
    // TODO: implement initState
    countFav();
    fetch_locally_saved_student();
    super.initState();
  }

  Future<String> fetch_locally_saved_student() async {
    SharedPreferences pref = await SharedPreferences.getInstance();
    var locally_saved_student = pref.getString('student_name') ?? '';
    print('Locally saved student name: $locally_saved_student');
    studentName = locally_saved_student;
    return locally_saved_student;
  }

  TextEditingController _nameController = TextEditingController();
  TextEditingController _rollController = TextEditingController();
  TextEditingController _cgpaController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
            floatingActionButton: FloatingActionButton(
              onPressed: () {
                //show add student bottom sheet here
                showModalBottomSheet(
                    useSafeArea: true,
                    isScrollControlled: true,
                    context: context,
                    builder: (BuildContext context) {
                      return Container(
                        padding: EdgeInsets.all(16),
                        // height: 200, // Set your desired height
                        child: Column(
                          children: [
                            SizedBox(
                              height: 20,
                            ),
                            TextFormField(
                              onChanged: (value) {
                                print("Name changed: $value");
                              },
                              // initialValue: studentName,
                              controller: _nameController,
                              decoration: InputDecoration(
                                hintText: 'Name',
                                prefixIcon: Icon(Icons.person),
                              ),
                            ),
                            SizedBox(
                              height: 20,
                            ),
                            TextFormField(
                              // initialValue:
                              //     studentCGPA.toString(),
                              controller: _cgpaController,
                              onChanged: (value) {
                                print("CGPA changed: $value");
                              },
                              decoration: InputDecoration(
                                hintText: 'CGPA',
                                prefixIcon: Icon(Icons.calculate),
                              ),
                            ),
                            SizedBox(
                              height: 20,
                            ),
                            TextFormField(
                              // initialValue: studentRoll,
                              controller: _rollController,
                              onChanged: (value) {
                                print("Roll changed: $value");
                              },
                              decoration: InputDecoration(
                                hintText: 'Roll',
                                prefixIcon: Icon(Icons.abc),
                              ),
                            ),
                            SizedBox(
                              height: 20,
                            ),
                            Container(
                              width: double.infinity,
                              child: ElevatedButton(
                                  style: ButtonStyle(
                                      backgroundColor: MaterialStatePropertyAll(
                                          Colors.green)),
                                  onPressed: () async {
                                    SharedPreferences prefs =
                                        await SharedPreferences.getInstance();
                                    prefs.setString(
                                        'student_name', _nameController.text);
                                    prefs.setString(
                                        'student_roll', _rollController.text);
                                    fetch_locally_saved_student();
                                    print('Saved ValueS:');
                                    print(
                                        'Name: ${prefs.getString('student_name')}');
                                    print('Roll: ${_rollController.text}');
                                    setState(() {
                                      cse_students.add({
                                        'name': _nameController.text,
                                        'roll': _rollController.text,
                                        'isFav': false,
                                        'cgpa': double.tryParse(
                                                _cgpaController.text) ??
                                            0.0
                                      });
                                    });
                                    Navigator.of(context).pop();
                                  },
                                  child: Text(
                                    "Add Student",
                                    style: TextStyle(color: Colors.white),
                                  )),
                            )
                          ],
                        ),
                      );
                    });
                // setState(() {
                //   cse_students.add({
                //     'name': 'New Student',
                //     'roll': '21CSE000',
                //     'isFav': false,
                //     'cgpa': 0.0
                //   });
                // });
              },
              child: Icon(Icons.add),
            ),
            body: Container(
                // color: Colors.red,
                // width: double.infinity,
                child: Column(
              children: [
                Text("Total favs: ${countFav()}"),
                Text("Last added student: ${studentName}"),
                SizedBox(
                  height: 10,
                ),
                Expanded(
                  child: ListView.builder(
                      itemCount: cse_students.length,
                      itemBuilder: (_, index) {
                        var nameFirstChar =
                            cse_students[index]['name']?[0].toUpperCase();
                        var studentName = cse_students[index]['name'];
                        var studentRoll = cse_students[index]['roll'];
                        var studentCGPA = cse_students[index]['cgpa'];
                        TextEditingController nameController =
                            TextEditingController(text: studentName);
                        TextEditingController rollController =
                            TextEditingController(text: studentRoll);
                        TextEditingController cgpaController =
                            TextEditingController(text: studentCGPA.toString());
                        return Column(
                          children: [
                            InkWell(
                              onTap: () {
                                setState(() {
                                  cse_students[index]['isFav'] =
                                      !cse_students[index]['isFav'];
                                });
                                print(
                                    "your fav is ${cse_students[index]['isFav']}");
                              },
                              child: ListTile(
                                tileColor: Colors.green[50],
                                leading: CircleAvatar(
                                    child: Text("${nameFirstChar}")),
                                title: Container(
                                    // color: Colors.green,
                                    child: Text(
                                  "${studentName}",
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                )),
                                subtitle: Text("${studentRoll}"),
                                trailing: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    TextButton.icon(
                                        onPressed: () {
                                          showModalBottomSheet(
                                            context: context,
                                            builder: (BuildContext context) {
                                              return Container(
                                                padding: EdgeInsets.all(16),
                                                // height: 200, // Set your desired height
                                                child: Column(
                                                  children: [
                                                    SizedBox(
                                                      height: 20,
                                                    ),
                                                    TextFormField(
                                                      // initialValue: studentName,
                                                      controller:
                                                          nameController,
                                                      decoration:
                                                          InputDecoration(
                                                        hintText: 'Edit Name',
                                                        prefixIcon:
                                                            Icon(Icons.person),
                                                      ),
                                                    ),
                                                    SizedBox(
                                                      height: 20,
                                                    ),
                                                    TextFormField(
                                                      // initialValue:
                                                      //     studentCGPA.toString(),
                                                      controller:
                                                          cgpaController,
                                                      onChanged: (value) {
                                                        print(
                                                            "CGPA changed: $value");
                                                      },
                                                      decoration:
                                                          InputDecoration(
                                                        hintText: 'CGPA',
                                                        prefixIcon: Icon(
                                                            Icons.calculate),
                                                      ),
                                                    ),
                                                    SizedBox(
                                                      height: 20,
                                                    ),
                                                    TextFormField(
                                                      // initialValue: studentRoll,
                                                      controller:
                                                          rollController,
                                                      onChanged: (value) {
                                                        print(
                                                            "Roll changed: $value");
                                                      },
                                                      decoration:
                                                          InputDecoration(
                                                        hintText: 'Roll',
                                                        prefixIcon:
                                                            Icon(Icons.abc),
                                                      ),
                                                    ),
                                                    SizedBox(
                                                      height: 20,
                                                    ),
                                                    Container(
                                                      width: double.infinity,
                                                      child: ElevatedButton(
                                                          style: ButtonStyle(
                                                              backgroundColor:
                                                                  MaterialStatePropertyAll(
                                                                      Colors
                                                                          .green)),
                                                          onPressed: () {
                                                            setState(() {
                                                              cse_students[
                                                                          index]
                                                                      ['name'] =
                                                                  nameController
                                                                      .text;
                                                              cse_students[
                                                                          index]
                                                                      ['roll'] =
                                                                  rollController
                                                                      .text;
                                                              cse_students[
                                                                          index]
                                                                      ['cgpa'] =
                                                                  double.tryParse(
                                                                          cgpaController
                                                                              .text) ??
                                                                      0.0;
                                                            });
                                                            Navigator.of(
                                                                    context)
                                                                .pop();
                                                            print(
                                                                "Name: ${nameController.text}, Roll: ${rollController.text}, CGPA: ${cgpaController.text}");
                                                          },
                                                          child: Text(
                                                            "Update",
                                                            style: TextStyle(
                                                                color: Colors
                                                                    .white),
                                                          )),
                                                    )
                                                    // Text('Your Name is:${studentName}'),
                                                  ],
                                                ),
                                              );
                                            },
                                          );
                                        },
                                        label: Text("Edit"),
                                        icon: Icon(
                                          Icons.edit,
                                        )),
                                    TextButton.icon(
                                        onPressed: () {
                                          showDialog(
                                              context: context,
                                              builder: (_) {
                                                return AlertDialog(
                                                  // To display the title it is optional
                                                  title: Text('${studentName}'),
                                                  // Message which will be pop up on the screen
                                                  content: Text(
                                                      'Do you want to delete?'),
                                                  actions: [
                                                    TextButton(
                                                      onPressed: () {
                                                        Navigator.of(context)
                                                            .pop();
                                                      },
                                                      child: Text('CANCEL'),
                                                    ),
                                                    TextButton(
                                                      onPressed: () {
                                                        setState(() {
                                                          cse_students
                                                              .removeAt(index);
                                                        });
                                                        Navigator.of(context)
                                                            .pop();
                                                      },
                                                      child: Text('Delete'),
                                                    ),
                                                  ],
                                                );
                                              });
                                        },
                                        label: Text("Delete"),
                                        icon: Icon(
                                          Icons.delete,
                                          color: Colors.red,
                                        )),
                                    Icon(
                                      Icons.star,
                                      color:
                                          cse_students[index]['isFav'] == true
                                              ? Colors.amber[900]
                                              : Colors.grey,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            SizedBox(
                              height: 10,
                            )
                          ],
                        );
                      }),
                ),
              ],
            ))));
  }
}
