import 'package:flutter/material.dart';
import '../models/task_model.dart';

class AddTaskPage extends StatefulWidget {

  final Function(Task) onAddTask;

  const AddTaskPage({
    super.key,
    required this.onAddTask,
  });

  @override
  State<AddTaskPage> createState() =>
      _AddTaskPageState();
}

class _AddTaskPageState
    extends State<AddTaskPage> {

  String priority = 'Pilih prioritas';

  final TextEditingController
      titleController =
      TextEditingController();

  final TextEditingController
      descController =
      TextEditingController();

  final TextEditingController
      deadlineController =
      TextEditingController();

  Future<void> selectDateTime() async {

    DateTime? pickedDate =
        await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2024),
      lastDate: DateTime(2030),
    );

    if (pickedDate != null) {

      TimeOfDay? pickedTime =
          await showTimePicker(
        context: context,
        initialTime: TimeOfDay.now(),
      );

      if (pickedTime != null) {

        setState(() {

          deadlineController.text =
              '${pickedDate.day}/${pickedDate.month}/${pickedDate.year} '
              '${pickedTime.hour}:${pickedTime.minute}';
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,

        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },

          icon: const Icon(
            Icons.arrow_back,
            color: Colors.black,
          ),
        ),

        centerTitle: true,

        title: const Text(
          'Tambah Tugas',

          style: TextStyle(
            color: Colors.black,
            fontWeight:
                FontWeight.bold,
          ),
        ),
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding:
              const EdgeInsets.all(
            16,
          ),

          child: Column(
            crossAxisAlignment:
                CrossAxisAlignment
                    .start,

            children: [

              const Text(
                'Judul Tugas',

                style: TextStyle(
                  fontWeight:
                      FontWeight.bold,
                ),
              ),

              const SizedBox(
                height: 8,
              ),

              TextField(
                controller:
                    titleController,

                decoration:
                    InputDecoration(
                  hintText:
                      'Masukkan judul tugas',

                  border:
                      OutlineInputBorder(
                    borderRadius:
                        BorderRadius.circular(
                      10,
                    ),
                  ),
                ),
              ),

              const SizedBox(
                height: 20,
              ),

              const Text(
                'Deskripsi',

                style: TextStyle(
                  fontWeight:
                      FontWeight.bold,
                ),
              ),

              const SizedBox(
                height: 8,
              ),

              TextField(
                controller:
                    descController,

                maxLines: 5,

                decoration:
                    InputDecoration(
                  hintText:
                      'Masukkan deskripsi tugas',

                  border:
                      OutlineInputBorder(
                    borderRadius:
                        BorderRadius.circular(
                      10,
                    ),
                  ),
                ),
              ),

              const SizedBox(
                height: 20,
              ),

              const Text(
                'Deadline',

                style: TextStyle(
                  fontWeight:
                      FontWeight.bold,
                ),
              ),

              const SizedBox(
                height: 8,
              ),

              TextField(
                controller:
                    deadlineController,

                readOnly: true,

                onTap: () {
                  selectDateTime();
                },

                decoration:
                    InputDecoration(
                  hintText:
                      'Pilih tanggal & waktu',

                  suffixIcon:
                      const Icon(
                    Icons.calendar_today,
                  ),

                  border:
                      OutlineInputBorder(
                    borderRadius:
                        BorderRadius.circular(
                      10,
                    ),
                  ),
                ),
              ),

              const SizedBox(
                height: 20,
              ),

              const Text(
                'Prioritas',

                style: TextStyle(
                  fontWeight:
                      FontWeight.bold,
                ),
              ),

              const SizedBox(
                height: 8,
              ),

              DropdownButtonFormField(
                value: priority,

                items: [
                  'Pilih prioritas',
                  'Tinggi',
                  'Sedang',
                  'Rendah'
                ]
                    .map(
                      (e) =>
                          DropdownMenuItem(
                        value: e,
                        child: Text(e),
                      ),
                    )
                    .toList(),

                onChanged: (value) {

                  setState(() {
                    priority = value!;
                  });
                },

                decoration:
                    InputDecoration(
                  border:
                      OutlineInputBorder(
                    borderRadius:
                        BorderRadius.circular(
                      10,
                    ),
                  ),
                ),
              ),

              const SizedBox(
                height: 30,
              ),

              SizedBox(
                width: double.infinity,
                height: 50,

                child: ElevatedButton(
                  style:
                      ElevatedButton
                          .styleFrom(
                    backgroundColor:
                        Colors.grey
                            .shade300,
                  ),

                  onPressed: () {

                    if (titleController
                        .text
                        .isEmpty) {

                      ScaffoldMessenger.of(
                              context)
                          .showSnackBar(

                        const SnackBar(
                          content: Text(
                            'Judul tugas tidak boleh kosong',
                          ),
                        ),
                      );

                      return;
                    }

                    if (deadlineController
                        .text
                        .isEmpty) {

                      ScaffoldMessenger.of(
                              context)
                          .showSnackBar(

                        const SnackBar(
                          content: Text(
                            'Deadline harus diisi',
                          ),
                        ),
                      );

                      return;
                    }

                    Task newTask =Task(
                      title:titleController.text,
                      description:descController.text,
                      deadline:deadlineController.text,
                      priority:priority,
                      isDone: false,
                    );

                    widget.onAddTask(newTask,);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(
                          'Tugas berhasil ditambahkan',
                        ),
                      ),
                    );

                    Navigator.pop(context,);
                  },

                  child: const Text(
                    'Simpan Tugas',

                    style: TextStyle(
                      color:Colors.black,
                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}