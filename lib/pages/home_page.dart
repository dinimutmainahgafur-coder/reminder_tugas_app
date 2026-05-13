import 'package:flutter/material.dart';
import 'add_task_page.dart';
import 'detail_task_page.dart';
import '../models/task_model.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() =>
      _HomePageState();
}

class _HomePageState
    extends State<HomePage> {

  List<Task> tasks = [

    Task(
      title:'Tugas Pemrograman Flutter',
      description:'Membuat aplikasi Reminder Tugas',
      deadline:'25 Mei 2026 23:59',
      priority: 'Tinggi',
      isDone: false,
    ),

    Task(
      title: 'Tugas Basis Data',
      description:'Membuat ERD dan normalisasi',
      deadline:'20 Mei 2026 23:59',
      priority: 'Sedang',
      isDone: true,
    ),

    Task(
      title:'Tugas Jaringan Komputer',
      description:'Membuat laporan topologi jaringan',
      deadline:'30 Mei 2026 23:59',
      priority: 'Rendah',
      isDone: false,
    ),

    Task(
      title:'Tugas UI/UX',
      description:'Membuat desain aplikasi mobile',
      deadline:'18 Mei 2026 23:59',
      priority: 'Sedang',
      isDone: true,
    ),
  ];

  String selectedFilter = 'Semua';

  @override
  Widget build(BuildContext context) {
    List<Task> filteredTasks;

    if (selectedFilter ==
        'Belum Selesai') {filteredTasks = tasks.where((task) =>task.isDone ==false,).toList();
    } 
    else if (selectedFilter =='Selesai') {
      filteredTasks =tasks.where((task) =>task.isDone ==true,).toList();
    } 
    else {filteredTasks = tasks;}

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,

        leading: const Icon(
          Icons.menu,
          color: Colors.black,
        ),

        centerTitle: true,

        title: const Text(
          'Reminder Tugas',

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
              Icons.search,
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
          crossAxisAlignment:
              CrossAxisAlignment
                  .start,

          children: [

            const Text(
              'Halo, Mahasiswa!',

              style: TextStyle(
                fontSize: 24,
                fontWeight:
                    FontWeight.bold,
              ),
            ),

            const SizedBox(
              height: 4,
            ),

            const Text(
              'Jangan lupa selesaikan tugas hari ini',

              style: TextStyle(
                color:
                    Color.fromARGB(194, 0, 0, 0),
              ),
            ),

            const SizedBox(
              height: 20,
            ),

            Row(
              children: [

                Expanded(
                  child:
                      filterButton(
                    'Semua',
                  ),
                ),

                const SizedBox(
                  width: 8,
                ),

                Expanded(
                  child:
                      filterButton(
                    'Belum Selesai',
                  ),
                ),

                const SizedBox(
                  width: 8,
                ),

                Expanded(
                  child:
                      filterButton(
                    'Selesai',
                  ),
                ),
              ],
            ),

            const SizedBox(
              height: 20,
            ),

            Expanded(
              child:
                  ListView.builder(
                itemCount:
                    filteredTasks
                        .length,

                itemBuilder:
                    (
                  context,
                  index,
                ) {

                  final task =
                      filteredTasks[
                          index];

                  return GestureDetector(

                    onTap: () {

                      Navigator.push(
                        context,

                        MaterialPageRoute(

                          builder:(_) => DetailTaskPage(
                            task:task,

                            onDelete:() {
                              setState(() {
                                  tasks.remove(
                                    task,
                                  );
                                },
                              );
                            },
                          ),
                        ),
                      ).then((_) {

                        setState(() {});
                      });
                    },

                    child: Container(
                      margin:
                          const EdgeInsets.only(
                        bottom: 14,
                      ),

                      padding:
                          const EdgeInsets.all(
                        14,
                      ),

                      decoration:
                          BoxDecoration(
                        border:
                            Border.all(
                          color: Colors
                              .grey
                              .shade300,
                        ),

                        borderRadius:
                            BorderRadius.circular(
                          14,
                        ),
                      ),

                      child: Row(
                        crossAxisAlignment:
                            CrossAxisAlignment
                                .start,

                        children: [

                          Icon(
                            task.isDone
                                ? Icons.check_circle
                                : Icons.radio_button_unchecked,

                            size: 28,

                            color:
                                Colors
                                    .black54,
                          ),

                          const SizedBox(
                            width: 12,
                          ),

                          Expanded(
                            child:
                                Column(
                              crossAxisAlignment:
                                  CrossAxisAlignment
                                      .start,

                              children: [

                                Text(
                                  task.title,

                                  style:
                                      const TextStyle(
                                    fontWeight:
                                        FontWeight
                                            .bold,

                                    fontSize:
                                        15,
                                  ),
                                ),

                                const SizedBox(
                                  height:
                                      4,
                                ),

                                Text(
                                  task.description,

                                  style:
                                      const TextStyle(
                                    color:
                                        Colors.black54,

                                    fontSize:
                                        13,
                                  ),
                                ),

                                const SizedBox(
                                  height:
                                      10,
                                ),

                                Row(
                                  children: [

                                    const Icon(
                                      Icons
                                          .calendar_today,

                                      size:
                                          16,

                                      color:
                                          Colors.black,
                                    ),

                                    const SizedBox(
                                      width:
                                          5,
                                    ),

                                    Text(
                                      task.deadline,

                                      style:
                                          const TextStyle(
                                        color:
                                            Colors.black,

                                        fontSize:
                                            12,
                                      ),
                                    ),
                                  ],
                                ),

                                const SizedBox(
                                  height:
                                      7,
                                ),

                                Container(
                                  padding:
                                      const EdgeInsets.symmetric(
                                    horizontal:6,
                                  ),

                                  decoration:
                                      BoxDecoration(
                                    color:
                                        Colors.grey
                                            .shade200,

                                    borderRadius:
                                        BorderRadius.circular(
                                      20,
                                    ),
                                  ),

                                  child: Text(
                                    task.priority,

                                    style:
                                        const TextStyle(
                                      fontSize:
                                          12,
                                      fontWeight:
                                          FontWeight.w500,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),

                          const Icon(
                            Icons
                                .arrow_forward_ios,

                            size: 16,

                            color:
                                Colors
                                    .black54,
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),

      floatingActionButton:
          FloatingActionButton(
        backgroundColor:
            Colors.grey.shade300,

        onPressed: () {

          Navigator.push(
            context,
            MaterialPageRoute(
              builder:
                  (_) =>
                      AddTaskPage(

                onAddTask:
                    (newTask) {setState(() {

                    tasks.add(
                      newTask,
                    );
                  });
                },
              ),
            ),
          );
        },

        child: const Icon(
          Icons.add,
          color: Colors.black,
          size: 32,
        ),
      ),
    );
  }

  Widget filterButton(
    String title,
  ) {

    bool isSelected =
        selectedFilter == title;

    return GestureDetector(

      onTap: () {

        setState(() {

          selectedFilter =
              title;
        });
      },

      child: Container(
        padding:
            const EdgeInsets.symmetric(
          vertical: 10,
        ),

        decoration:
            BoxDecoration(

          color: isSelected
              ? Colors
                  .grey.shade300
              : Colors.white,

          borderRadius:
              BorderRadius.circular(
            10,
          ),

          border: Border.all(
            color: Colors
                .grey.shade400,
          ),
        ),

        child: Center(
          child: Text(
            title,

            style:
                const TextStyle(
              fontSize: 12,
            ),
          ),
        ),
      ),
    );
  }
}