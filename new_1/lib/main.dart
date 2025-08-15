import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.light,
        primaryColor: const Color(0xFFFFA07A),
        scaffoldBackgroundColor: Colors.white,
        fontFamily: 'Oswald',
        colorScheme: ColorScheme.fromSwatch().copyWith(secondary: const Color(0xFFFFA07A)),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  static const List<Widget> _widgetOptions = <Widget>[
    MePage(),
    SkillsPage(),
    ContactPage(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: _widgetOptions.elementAt(_selectedIndex),
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Me',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.code),
            label: 'Skills',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.contact_mail),
            label: 'Contact',
          ),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: const Color(0xFFFFA07A),
        onTap: _onItemTapped,
      ),
    );
  }
}

class MePage extends StatelessWidget {
  const MePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const SingleChildScrollView(
      padding: EdgeInsets.all(20.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          CircleAvatar(
            radius: 90,
            backgroundImage: AssetImage('images/My Photo.jpg'),
          ),
          SizedBox(height: 20),
          Text(
            'Varun Krishnan',
            style: TextStyle(
              fontSize: 30,
              fontFamily: 'Tektur',
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 10),
          Text(
            'Full Stack Developer',
            style: TextStyle(
              fontSize: 22,
              fontFamily: 'Oswald',
              letterSpacing: 2.5,
            ),
          ),
          SizedBox(
            height: 20,
            width: 150,
            child: Divider(
              color: Colors.grey,
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
            child: Text(
              'I started coding back in college when I took a random computer science class. What began as a curiosity quickly turned into an obsession. I love the problem-solving aspect of programming and the satisfaction of building something from scratch.\n\nOver the past few years, I\'ve worked on everything from small personal projects to larger web applications. I\'m always eager to learn new technologies and improve my skills. Currently, I\'m really into React and Node.js, but I also enjoy experimenting with Python and cloud technologies.\n',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16,
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class SkillsPage extends StatelessWidget {
  const SkillsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final skills = {
      'HTML': Icons.html,
      'CSS': Icons.css,
      'JavaScript': Icons.javascript,
      'Flutter': Icons.flutter_dash,
      'React.js': Icons.code,
      'Express.js': Icons.developer_mode,
      'MongoDB': Icons.storage,
      'Node.js': Icons.developer_board,
      'Angular.js': Icons.code,
    };

    return GridView.builder(
      padding: const EdgeInsets.all(20.0),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 20,
        mainAxisSpacing: 20,
        childAspectRatio: 1.2,
      ),
      itemCount: skills.length,
      itemBuilder: (context, index) {
        final skillName = skills.keys.elementAt(index);
        final skillIcon = skills.values.elementAt(index);
        return Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(15),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.5),
                spreadRadius: 2,
                blurRadius: 5,
                offset: const Offset(0, 3), // changes position of shadow
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Icon(skillIcon, size: 50, color: const Color(0xFFFFA07A)),
              const SizedBox(height: 15),
              Text(
                skillName,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class ContactPage extends StatelessWidget {
  const ContactPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.all(20.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          Card(
            margin: EdgeInsets.symmetric(vertical: 10.0),
            child: ListTile(
              leading: Icon(Icons.phone, size: 30),
              title: Text(
                '+91 730 653 2696',
                style: TextStyle(fontSize: 20),
              ),
            ),
          ),
          Card(
            margin: EdgeInsets.symmetric(vertical: 10.0),
            child: ListTile(
              leading: Icon(Icons.email, size: 30),
              title: Text(
                'krishnanvarun219@gmail.com',
                style: TextStyle(fontSize: 20),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
