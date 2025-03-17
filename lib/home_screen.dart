import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:fl_chart/fl_chart.dart'; // Importing fl_chart for graphs
import 'community.dart';
import 'view_livestock.dart';
import 'market.dart';
import 'settings.dart';
import 'add_livestock.dart';
import 'chatbot.dart';
import 'insurance.dart';
import 'inventory.dart';
import 'scheme.dart';
import 'finddoctor.dart';
import 'package:pie_chart/pie_chart.dart' as pc;

class HomeScreens extends StatefulWidget {
  const HomeScreens({Key? key}) : super(key: key);

  @override
  _HomeScreensState createState() => _HomeScreensState();
}

class _HomeScreensState extends State<HomeScreens> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  DateTime currentDate = DateTime(2025, 1, 1);
  int currentBoxIndex = 0;
  int selectedIndex = 0;
  bool feedChecked = false;
  bool vaccinationChecked = false;
  bool checkupChecked = false;

  final List<String> boxes = [
    "Livestock 1",
    "Livestock 2",
    "Insights 3",
    "Insights 4"
  ];
  final List<String> boxImages = [
    'assets/livestock1.jpeg',
    'assets/livestock2.jpeg',
    'assets/livestock3.jpeg',
    'assets/livestock4.jpeg',
  ];

  late PageController _pageController;

  int totalLivestock = 75 + 50 + 100 + 20 + 40 + 30 + 20 + 2;

  // Sample data for Heart Rate and Temperature
  final List<double> heartRates = [78, 82, 80, 85, 76, 79, 82];
  final List<double> temperatures = [39.5, 39.7, 39.6, 39.8, 39.4, 39.5, 39.6];
  final List<String> days = ["Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"];

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    _startBoxRotation();
  }

  void _startBoxRotation() {
    Future.delayed(Duration(seconds: 5), () {
      setState(() {
        currentBoxIndex =
            (currentBoxIndex < boxes.length - 1) ? currentBoxIndex + 1 : 0;
      });
      _pageController.animateToPage(
        currentBoxIndex,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
      _startBoxRotation();
    });
  }

  void _updateCurrentDate(int days) {
    setState(() {
      currentDate = currentDate.add(Duration(days: days));
    });
  }

  void _showAddTaskDialog() {
    String taskName = '';
    DateTime selectedDate = DateTime.now();

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Add a New Task"),
              IconButton(
                icon: Icon(Icons.close),
                onPressed: () {
                  Navigator.of(context).pop();
                },
              ),
            ],
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  decoration: InputDecoration(labelText: "Task Name"),
                  onChanged: (value) {
                    taskName = value;
                  },
                ),
                ListTile(
                  title: Text(
                      "Select Date: ${DateFormat('yMd').format(selectedDate)}"),
                  onTap: () async {
                    DateTime? pickedDate = await showDatePicker(
                      context: context,
                      initialDate: selectedDate,
                      firstDate: DateTime(2020),
                      lastDate: DateTime(2101),
                    );

                    if (pickedDate != null && pickedDate != selectedDate) {
                      setState(() {
                        selectedDate = pickedDate;
                      });
                    }
                  },
                ),
              ],
            ),
          ),
          actions: [
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text("Submit"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      appBar: AppBar(
        title: const Text("Home"),
        backgroundColor: const Color(0xFF4CAF50),
        leading: IconButton(
          icon: const Icon(Icons.menu),
          onPressed: () {
            _scaffoldKey.currentState?.openDrawer();
          },
        ),
        actions: [
          IconButton(icon: const Icon(Icons.notifications), onPressed: () {}),
          PopupMenuButton<String>(
            icon: const Icon(Icons.language),
            itemBuilder: (BuildContext context) {
              return {'English', 'Hindi', 'Tamil', 'Telugu'}
                  .map((String choice) {
                return PopupMenuItem<String>(
                  value: choice,
                  child: Text(choice),
                );
              }).toList();
            },
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: PopupMenuButton(
              icon: CircleAvatar(
                backgroundImage:
                    NetworkImage('https://via.placeholder.com/150'),
              ),
              itemBuilder: (BuildContext context) {
                return [
                  PopupMenuItem(
                    child: Row(
                      children: [
                        Icon(Icons.edit),
                        SizedBox(width: 8),
                        Text("Edit Profile"),
                      ],
                    ),
                    value: 'edit_profile',
                  ),
                  PopupMenuItem(
                    child: Text("Billing & Payment"),
                    value: 'billing_payment',
                  ),
                ];
              },
              onSelected: (value) {
                // Handle onSelected actions here if needed
              },
            ),
          ),
        ],
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: <Widget>[
            DrawerHeader(
              child: Text(
                'Menu',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                ),
              ),
              decoration: BoxDecoration(
                color: Color(0xFF4CAF50),
              ),
            ),
            ListTile(
              leading: Icon(Icons.inventory),
              title: Text('Inventory'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => InventoryScreen()),
                );
              },
            ),
            ListTile(
              leading: Icon(Icons.local_hospital),
              title: Text('Insurance'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => InsuranceScreen()),
                );
              },
            ),
            ListTile(
              leading: Icon(Icons.list),
              title: Text('Subsidy and Schemes'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => SchemesScreen()),
                );
              },
            ),
            ListTile(
              leading: Icon(Icons.local_hospital),
              title: Text('Find Doctor'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => FindDoctorScreen()),
                );
              },
            ),
            ListTile(
              leading: Icon(Icons.help),
              title: Text('Help'),
              onTap: () {
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: Icon(Icons.contact_mail),
              title: Text('Contact Us'),
              onTap: () {
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Daily Insights",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              SizedBox(
                height: 200,
                child: PageView.builder(
                  controller: _pageController,
                  onPageChanged: (index) {
                    setState(() {
                      currentBoxIndex = index;
                    });
                  },
                  itemCount: boxes.length,
                  itemBuilder: (context, index) {
                    return Container(
                      margin: EdgeInsets.symmetric(horizontal: 8),
                      decoration: BoxDecoration(
                        color: Colors.blueAccent,
                        borderRadius: BorderRadius.circular(5),
                      ),
                      child: Center(
                        child: Image.asset(
                          index == 0
                              ? 'assets/livestock1.jpeg'
                              : boxImages[index],
                          height: 200,
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),
                      ),
                    );
                  },
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(boxes.length, (index) {
                  return Container(
                    margin: const EdgeInsets.all(4),
                    width: 10,
                    height: 10,
                    decoration: BoxDecoration(
                      color:
                          currentBoxIndex == index ? Colors.green : Colors.grey,
                      shape: BoxShape.circle,
                    ),
                  );
                }),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8.0),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        decoration: InputDecoration(
                          hintText: 'Search...',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                          prefixIcon: Icon(Icons.search),
                          contentPadding:
                              const EdgeInsets.symmetric(horizontal: 10),
                        ),
                      ),
                    ),
                    IconButton(
                      icon: Icon(Icons.filter_list),
                      onPressed: () {
                        // Handle filter button press
                      },
                    ),
                  ],
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Column(
                    children: [
                      Icon(Icons.money, size: 32),
                      Text('Expenses'),
                    ],
                  ),
                  GestureDetector(
                    onTap: () {
                      // Logic for Newborn screen can be added here if needed
                    },
                    child: Column(
                      children: [
                        Icon(Icons.baby_changing_station, size: 32),
                        Text('Newborn'),
                      ],
                    ),
                  ),
                  Column(
                    children: [
                      Icon(Icons.local_hospital, size: 32),
                      Text('Vaccination'),
                    ],
                  ),
                  Column(
                    children: [
                      Icon(Icons.science, size: 32),
                      Text('Insemination'),
                    ],
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8.0),
                child: Center(
                  child: Text(
                    DateFormat('MMMM yyyy').format(currentDate),
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
              Container(
                color: Colors.black,
                height: 80,
                child: Row(
                  children: [
                    IconButton(
                      icon: Icon(Icons.arrow_back, color: Colors.white),
                      onPressed: () {
                        _updateCurrentDate(-1);
                      },
                    ),
                    Expanded(
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: 31,
                        itemBuilder: (context, index) {
                          DateTime date = DateTime(2025, 1, index + 1);
                          bool isHighlighted = date.day == 11;
                          return Container(
                            margin: EdgeInsets.symmetric(horizontal: 5),
                            decoration: BoxDecoration(
                              color: isHighlighted
                                  ? Colors.yellow
                                  : Colors.transparent,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            padding: EdgeInsets.all(8),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  DateFormat('EEE').format(date),
                                  style: TextStyle(
                                    color: isHighlighted
                                        ? Colors.white
                                        : Colors.yellow,
                                  ),
                                ),
                                Text(
                                  date.day.toString(),
                                  style: TextStyle(
                                    color: isHighlighted
                                        ? Colors.white
                                        : Colors.yellow,
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                    IconButton(
                      icon: Icon(Icons.arrow_forward, color: Colors.white),
                      onPressed: () {
                        _updateCurrentDate(1);
                      },
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.schedule, color: Colors.black),
                        SizedBox(width: 8),
                        Text(
                          "Today's Schedule",
                          style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.black),
                        ),
                      ],
                    ),
                    IconButton(
                      icon: Icon(Icons.add, color: Colors.green),
                      onPressed: _showAddTaskDialog,
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 8.0),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Icon(Icons.check_circle, color: Colors.green),
                        SizedBox(width: 8),
                        Text(
                          "Check your tasks for today!",
                          style: TextStyle(fontSize: 16),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _taskBox("Buy feed for livestock", Icons.shopping_cart,
                        feedChecked, (bool? value) {
                      setState(() {
                        feedChecked = value!;
                      });
                    }),
                    _taskBox(
                        "Vaccination date for livestock ID 001",
                        Icons.local_hospital,
                        vaccinationChecked, (bool? value) {
                      setState(() {
                        vaccinationChecked = value!;
                      });
                    }),
                    _taskBox("General checkup for livestock",
                        Icons.health_and_safety, checkupChecked, (bool? value) {
                      setState(() {
                        checkupChecked = value!;
                      });
                    }),
                    Padding(
                      padding: const EdgeInsets.only(top: 16.0),
                      child: Align(
                        alignment: Alignment.centerRight,
                        child: ElevatedButton.icon(
                          onPressed: () {
                            setState(() {
                              feedChecked = true;
                              vaccinationChecked = true;
                              checkupChecked = true;
                            });
                          },
                          icon: Icon(
                            Icons.check,
                            color: Colors.white,
                          ),
                          label: Text("All Tasks Done"),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.green,
                            textStyle: TextStyle(fontSize: 16),
                            padding: EdgeInsets.symmetric(horizontal: 20),
                          ),
                        ),
                      ),
                    ),
                    Center(
                      child: Text(
                        "Heart Rate and Temperature for Livestock ID: 001",
                        style: TextStyle(
                            fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(top: 16.0),
                      child: SizedBox(
                        height: 200,
                        child: pc.PieChart(
                          dataMap: {
                            "Cows": 75.0,
                            "Goats": 50.0,
                            "Chickens": 100.0,
                            "Male Cows": 20.0,
                            "Roosters": 40.0,
                            "Male Goats": 30.0,
                            "Ducks": 20.0,
                            "Horses": 2.0,
                          },
                          animationDuration: Duration(milliseconds: 800),
                          chartRadius: MediaQuery.of(context).size.width / 3.2,
                          colorList: [
                            Colors.blue,
                            Colors.green,
                            Colors.yellow,
                            Colors.red,
                            Colors.purple,
                            Colors.orange,
                            Colors.cyan,
                            Colors.grey,
                          ],
                          initialAngleInDegree: 0,
                          chartType: pc.ChartType.ring,
                          centerText: "Livestock",
                          legendOptions: pc.LegendOptions(
                            legendPosition: pc.LegendPosition.right,
                            showLegendsInRow: false,
                          ),
                          chartValuesOptions: pc.ChartValuesOptions(
                            showChartValueBackground: false,
                            showChartValues: true,
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(top: 8.0),
                      child: Center(
                        child: Text(
                          "Total Livestock: $totalLivestock",
                          style: TextStyle(
                              fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                    SizedBox(height: 16),
                    Center(
                      child: Text(
                        "Diseases and Pregnancy Livestock",
                        style: TextStyle(
                            fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                    ),
                    SizedBox(height: 16),
                    Center(
                      child: Text(
                        "Livestock ID: 001",
                        style: TextStyle(
                            fontSize: 16, fontWeight: FontWeight.w600),
                      ),
                    ),
                    SizedBox(height: 16),
                    // New section for displaying temperature and heart rate
                    Center(
                      child: Text(
                        "Temperature and Heart Rate",
                        style: TextStyle(
                            fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                    ),
                    SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Column(
                          children: [
                            Text(
                              "Temperature",
                              style: TextStyle(fontSize: 16),
                            ),
                            SizedBox(height: 8),
                            Text(
                              "60 °C", // Fixed temperature value
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        Column(
                          children: [
                            Text(
                              "Heart Rate",
                              style: TextStyle(fontSize: 16),
                            ),
                            SizedBox(height: 8),
                            Text(
                              "88 bpm", // Fixed heart rate value
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomAppBar(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            IconButton(
              icon: Icon(
                Icons.home,
                color: selectedIndex == 0 ? Color(0xFF23ED11) : Colors.black,
              ),
              onPressed: () {
                setState(() {
                  selectedIndex = 0;
                });
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => HomeScreens()),
                );
              },
            ),
            IconButton(
              icon: Icon(
                Icons.group,
                color: selectedIndex == 1 ? Color(0xFF23ED11) : Colors.black,
              ),
              onPressed: () {
                setState(() {
                  selectedIndex = 1;
                });
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                      builder: (context) => CommunityScreenss()), // Update this
                );
              },
            ),
            IconButton(
              icon: Icon(
                Icons.pets,
                color: selectedIndex == 2 ? Color(0xFF23ED11) : Colors.black,
              ),
              onPressed: () {
                setState(() {
                  selectedIndex = 2;
                });
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                      builder: (context) =>
                          ViewLivestockScreenss()), // Update this
                );
              },
            ),
            IconButton(
              icon: Icon(
                Icons.shop,
                color: selectedIndex == 3 ? Color(0xFF23ED11) : Colors.black,
              ),
              onPressed: () {
                setState(() {
                  selectedIndex = 3;
                });
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => MarketScreen()),
                );
              },
            ),
            IconButton(
              icon: Icon(
                Icons.settings,
                color: selectedIndex == 4 ? Color(0xFF23ED11) : Colors.black,
              ),
              onPressed: () {
                setState(() {
                  selectedIndex = 4;
                });
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => SettingsScreen()),
                );
              },
            ),
          ],
        ),
      ),
      floatingActionButton: Stack(
        alignment: Alignment.bottomRight,
        children: [
          FloatingActionButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => ChatbotScreen()),
              );
            },
            child: Icon(Icons.chat),
            backgroundColor: Colors.blue,
            tooltip: 'Chatbot',
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 70),
            child: FloatingActionButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => AddLivestockScreen()),
                );
              },
              child: Icon(Icons.add),
              backgroundColor: Colors.green,
              tooltip: 'Add Livestock',
            ),
          ),
        ],
      ),
    );
  }

  Widget _taskBox(
      String task, IconData icon, bool isChecked, Function(bool?) onChanged) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 4),
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(5),
        border: Border.all(color: Colors.grey),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Icon(icon, color: Colors.blue),
              SizedBox(width: 8),
              Text(task),
            ],
          ),
          Checkbox(
            value: isChecked,
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }
}
