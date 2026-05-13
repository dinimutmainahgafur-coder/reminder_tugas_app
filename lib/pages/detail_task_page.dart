import 'package:flutter/material.dart';
import '../models/task_model.dart';

class DetailTaskPage extends StatefulWidget {

  final Task task;
  final VoidCallback onDelete;

  const DetailTaskPage({
    super.key,
    required this.task,
    required this.onDelete,
  });

  @override
  State<DetailTaskPage> createState() =>
      _DetailTaskPageState();
}

class _DetailTaskPageState
    extends State<DetailTaskPage> {

  late bool isDone;

  late TextEditingController
      titleController;

  late TextEditingController
      descController;

  @override
  void initState() {
    super.initState();

    isDone = widget.task.isDone;

    titleController =
        TextEditingController(
      text: widget.task.title,
    );

    descController =
        TextEditingController(
      text:
          widget.task.description,
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor:
            Colors.white,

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
          'Detail Tugas',

          style: TextStyle(
            color: Colors.black,
            fontWeight:
                FontWeight.bold,
          ),
        ),

        actions: const [

          Padding(
            padding:
                EdgeInsets.only(
              right: 16,
            ),

            child: Icon(
              Icons.more_vert,
              color: Colors.black,
            ),
          ),
        ],
      ),

      body: Padding(
        padding:
            const EdgeInsets.all(
          16,
        ),

        child: Column(
          children: [

            Container(
              width: double.infinity,

              padding:
                  const EdgeInsets.all(
                16,
              ),

              decoration:
                  BoxDecoration(
                border: Border.all(
                  color: Colors
                      .grey.shade300,
                ),

                borderRadius:
                    BorderRadius.circular(
                  14,
                ),
              ),

              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment
                        .start,

                children: [

                  Row(
                    children: [

                      CircleAvatar(
                        radius: 24,

                        backgroundColor:
                            Colors.grey
                                .shade200,

                        child: const Icon(
                          Icons.description,
                          color:
                              Colors.black,
                        ),
                      ),

                      const SizedBox(
                        width: 12,
                      ),

                      Expanded(
                        child: Column(
                          crossAxisAlignment:
                              CrossAxisAlignment
                                  .start,

                          children: [

                            Text(
                              widget
                                  .task.title,

                              style:
                                  const TextStyle(
                                fontWeight:
                                    FontWeight
                                        .bold,

                                fontSize:
                                    16,
                              ),
                            ),

                            const SizedBox(
                              height: 6,
                            ),

                            Container(
                              padding:
                                  const EdgeInsets
                                      .symmetric(
                                horizontal:
                                    10,
                                vertical:
                                    4,
                              ),

                              decoration:
                                  BoxDecoration(
                                borderRadius:
                                    BorderRadius
                                        .circular(
                                  20,
                                ),

                                border:
                                    Border.all(
                                  color: Colors
                                      .grey
                                      .shade400,
                                ),
                              ),

                              child: Text(
                                isDone
                                    ? 'Selesai'
                                    : 'Belum Selesai',

                                style:
                                    const TextStyle(
                                  fontSize:
                                      12,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(
                    height: 24,
                  ),

                  detailItem(
                    Icons.calendar_today,
                    'Deadline',
                    widget.task.deadline,
                  ),

                  const SizedBox(
                    height: 18,
                  ),

                  detailItem(
                    Icons.flag,
                    'Prioritas',
                    widget.task.priority,
                  ),

                  const SizedBox(
                    height: 18,
                  ),

                  detailItem(
                    Icons.description,
                    'Deskripsi',
                    widget.task.description,
                  ),
                ],
              ),
            ),

            const SizedBox(
              height: 20,
            ),

            Container(
              padding:
                  const EdgeInsets.all(
                16,
              ),

              decoration:
                  BoxDecoration(
                border: Border.all(
                  color: Colors
                      .grey.shade300,
                ),

                borderRadius:
                    BorderRadius.circular(
                  14,
                ),
              ),

              child: Row(
                mainAxisAlignment:
                    MainAxisAlignment
                        .spaceBetween,

                children: [

                  Column(
                    crossAxisAlignment:
                        CrossAxisAlignment
                            .start,

                    children: [

                      const Text(
                        'Status',

                        style: TextStyle(
                          color:
                              Colors.grey,
                        ),
                      ),

                      const SizedBox(
                        height: 4,
                      ),

                      Text(
                        isDone
                            ? 'Selesai'
                            : 'Belum Selesai',

                        style:
                            const TextStyle(
                          fontWeight:
                              FontWeight
                                  .bold,
                        ),
                      ),
                    ],
                  ),

                  Switch(
                    value: isDone,
                    onChanged: (value) {

                      setState(() {
                        isDone = value;
                        widget.task.isDone =
                            value;
                      });
                    },
                  ),
                ],
              ),
            ),

            const Spacer(),
            Row(
              children: [
                Expanded(
                  child:
                      OutlinedButton.icon(
                    onPressed: () {
                      showDialog(
                        context:
                        context,
                        builder:
                            (context) {

                          return AlertDialog(

                            title:
                                const Text(
                              'Hapus Tugas',
                            ),

                            content:
                                const Text(
                              'Apakah yakin ingin menghapus tugas ini?',
                            ),

                            actions: [

                              TextButton(
                                onPressed:
                                    () {

                                  Navigator.pop(
                                    context,
                                  );
                                },

                                child:
                                    const Text(
                                  'Batal',
                                ),
                              ),

                              ElevatedButton(
                                onPressed:
                                    () {

                                  widget
                                      .onDelete();

                                  Navigator.pop(
                                    context,
                                  );

                                  Navigator.pop(
                                    context,
                                  );
                                },

                                child:
                                    const Text(
                                  'Hapus',
                                ),
                              ),
                            ],
                          );
                        },
                      );
                    },

                    icon: const Icon(
                      Icons.delete,
                    ),

                    label: const Text(
                      'Hapus Tugas',
                    ),
                  ),
                ),

                const SizedBox(
                  width: 12,
                ),

                Expanded(
                  child:
                      ElevatedButton.icon(

                    style:
                        ElevatedButton
                            .styleFrom(
                      backgroundColor:
                          Colors.grey
                              .shade300,
                    ),

                    onPressed: () {

                      showDialog(
                        context:
                            context,

                        builder:
                            (context) {

                          return AlertDialog(

                            title:
                                const Text(
                              'Edit Tugas',
                            ),

                            content:
                                Column(
                              mainAxisSize:
                                  MainAxisSize
                                      .min,

                              children: [

                                TextField(
                                  controller:
                                      titleController,

                                  decoration:
                                      const InputDecoration(
                                    labelText:
                                        'Judul',
                                  ),
                                ),

                                const SizedBox(
                                  height:
                                      10,
                                ),

                                TextField(
                                  controller:
                                      descController,

                                  decoration:
                                      const InputDecoration(
                                    labelText:
                                        'Deskripsi',
                                  ),
                                ),
                              ],
                            ),

                            actions: [

                              TextButton(
                                onPressed:
                                    () {

                                  Navigator.pop(
                                    context,
                                  );
                                },

                                child:
                                    const Text(
                                  'Batal',
                                ),
                              ),

                              ElevatedButton(
                                onPressed:
                                    () {

                                  setState(
                                    () {

                                      widget.task.title =
                                          titleController
                                              .text;

                                      widget.task.description =
                                          descController
                                              .text;
                                    },
                                  );

                                  ScaffoldMessenger.of(
                                          context)
                                      .showSnackBar(

                                    const SnackBar(
                                      content:
                                          Text(
                                        'Tugas berhasil diubah',
                                      ),
                                    ),
                                  );

                                  Navigator.pop(
                                    context,
                                  );
                                },

                                child:
                                    const Text(
                                  'Simpan',
                                ),
                              ),
                            ],
                          );
                        },
                      );
                    },

                    icon: const Icon(
                      Icons.edit,
                      color:
                          Colors.black,
                    ),

                    label: const Text(
                      'Edit Tugas',

                      style: TextStyle(
                        color:
                            Colors.black,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget detailItem(
    IconData icon,
    String title,
    String value,
  ) {

    return Row(
      crossAxisAlignment:
          CrossAxisAlignment.start,

      children: [

        Icon(
          icon,
          color: Colors.grey,
        ),

        const SizedBox(
          width: 12,
        ),

        Expanded(
          child: Column(
            crossAxisAlignment:
                CrossAxisAlignment
                    .start,

            children: [

              Text(
                title,

                style:
                    const TextStyle(
                  color:
                      Colors.grey,
                ),
              ),

              const SizedBox(
                height: 4,
              ),

              Text(value),
            ],
          ),
        ),
      ],
    );
  }
}