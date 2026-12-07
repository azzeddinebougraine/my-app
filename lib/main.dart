// import 'package:flutter/material.dart';

// void main() {
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Flutter Demo',
//       theme: ThemeData(
//         colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
//       ),
//       home: const MyHomePage(title: 'Flutter Demo Home Page'),
//     );
//   }
// }

// class MyHomePage extends StatefulWidget {
//   const MyHomePage({super.key, required this.title});

//   final String title;

//   @override
//   State<MyHomePage> createState() => _MyHomePageState();
// }

// class _MyHomePageState extends State<MyHomePage> {
//   int _counter = 0;

//   void _incrementCounter() {
//     setState(() {
//       _counter++;
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: Theme.of(context).colorScheme.inversePrimary,
//         title: Text(widget.title),
//       ),
//       body: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             const Text('You have pushed the button this many times:'),
//             Text(
//               '$_counter',
//               style: Theme.of(context).textTheme.headlineMedium,
//             ),
//           ],
//         ),
//       ),
//       floatingActionButton: FloatingActionButton(
//         onPressed: _incrementCounter,
//         tooltip: 'Increment',
//         child: const Icon(Icons.add),
//       ),
//     );
//   }
// }

//
//
// import 'package:flutter/material.dart';

// void main() => runApp(const MyApp());

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return const MaterialApp(
//       title: 'Flutter Demo',
//       debugShowCheckedModeBanner: false,
//       home: HomeScreen(),
//     );
//   }
// }

// class HomeScreen extends StatelessWidget {
//   const HomeScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('AppBar'),
//         backgroundColor: Colors.redAccent,
//       ),
//       body: Column(
//         children: [
//           SizedBox(height: 20),
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//             children: [
//               _box('A', Colors.red),
//               _box('B', Colors.blue),
//               _box('C', Colors.blue),
//             ],
//           ),
//           const SizedBox(height: 24),
//           Column(
//             children: [
//               _box('A', Colors.red),
//               const SizedBox(height: 12),
//               _box('B', Colors.blue),
//               SizedBox(height: 20),
//               _box('C', Colors.amber),
//               Image.asset("images/image1.png", height: 200, width: 200),
//             ],
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _box(String label, Color color) {
//     return Container(
//       width: 100,
//       height: 100,
//       color: color,
//       alignment: Alignment.center,
//       child: Text(
//         label,
//         style: const TextStyle(color: Colors.white, fontSize: 24),
//       ),
//     );
//   }
// }

//
//
// import 'package:flutter/material.dart';

// void main() => runApp(const MyApp());

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) =>
//       const MaterialApp(debugShowCheckedModeBanner: false, home: JeuClick());
// }

// class JeuClick extends StatefulWidget {
//   const JeuClick({super.key});

//   @override
//   State<JeuClick> createState() => _JeuClickState();
// }

// class _JeuClickState extends State<JeuClick> {
//   bool swapped = false;

//   void flip() => setState(() => swapped = !swapped);

//   Widget buildCard(String path) {
//     return Expanded(
//       child: GestureDetector(
//         onTap: flip,
//         child: Container(
//           margin: const EdgeInsets.all(8),
//           height: 150,
//           decoration: BoxDecoration(
//             color: Colors.teal.shade50,
//             borderRadius: BorderRadius.circular(12),
//           ),
//           child: AnimatedSwitcher(
//             duration: const Duration(milliseconds: 300),
//             child: Image.asset(path, key: ValueKey(path), fit: BoxFit.contain),
//           ),
//         ),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     final left = swapped ? 'images/image2.png' : 'images/image1.png';
//     final right = swapped ? 'images/image1.png' : 'images/image2.png';
//     final text = swapped ? 'Bravo!' : 'Essaye encore!';

//     return Scaffold(
//       backgroundColor: const Color(0xFFE6F0B0),
//       appBar: AppBar(
//         title: const Text('Jeux de Click'),
//         centerTitle: true,
//         backgroundColor: Colors.indigo.shade200,
//       ),
//       body: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           AnimatedSwitcher(
//             duration: const Duration(milliseconds: 300),
//             child: Text(
//               text,
//               key: ValueKey(text),
//               style: const TextStyle(fontSize: 18),
//             ),
//           ),
//           const SizedBox(height: 30),
//           Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 12),
//             child: Row(children: [buildCard(left), buildCard(right)]),
//           ),
//         ],
//       ),
//     );
//   }
// }

//
//
// import 'dart:math';

// import 'package:flutter/material.dart';

// void main() => runApp(const MyApp());

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return const MaterialApp(
//       title: 'Jeux de Click',
//       debugShowCheckedModeBanner: false,
//       home: HomeScreen(),
//     );
//   }
// }

// class HomeScreen extends StatefulWidget {
//   const HomeScreen({super.key});

//   @override
//   State<HomeScreen> createState() => _HomeScreenState();
// }

// class _HomeScreenState extends State<HomeScreen> {
//   final letters = ['image1', 'image2'];
//   final random = Random();

//   String left = 'image1';
//   String right = 'image1';
//   String result = 'Essaye encore!';
//   bool busy = false;

//   Future<void> _play() async {
//     if (busy) return;
//     busy = true;
//     setState(() => result = '...');

//     for (var i = 0; i < 10; i++) {
//       setState(() {
//         left = letters[random.nextInt(letters.length)];
//         right = letters[random.nextInt(letters.length)];
//       });
//       await Future.delayed(const Duration(milliseconds: 200));
//       if (!mounted) return;
//     }

//     setState(
//       () => result = left == right ? 'Same image' : 'Not the same image',
//     );
//     busy = false;
//   }

//   Widget _card(String letter) {
//     return Expanded(
//       child: InkWell(
//         onTap: _play,
//         borderRadius: BorderRadius.circular(12),
//         child: Container(
//           margin: const EdgeInsets.all(8),
//           height: 150,
//           decoration: BoxDecoration(
//             color: Colors.teal.shade50,
//             borderRadius: BorderRadius.circular(12),
//           ),
//           child: Image.asset('images/$letter.png', fit: BoxFit.contain),
//         ),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFFE6F0B0),
//       appBar: AppBar(
//         title: const Text('Jeux de Click'),
//         centerTitle: true,
//         backgroundColor: Colors.indigo.shade200,
//       ),
//       body: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Text(result, style: const TextStyle(fontSize: 18)),
//           const SizedBox(height: 30),
//           Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 12),
//             child: Row(children: [_card(left), _card(right)]),
//           ),
//         ],
//       ),
//     );
//   }
// }

//
//
// import 'dart:math';

// import 'package:flutter/material.dart';

// void main() => runApp(const MyApp());

// class AppColors {
//   static const background = Color(0xFFF5F1E8); // crème
//   static const primary = Color(0xFF1F2A44); // bleu nuit
//   static const accent = Colors.white;
//   static const card = Colors.white;
//   static const text = Color(0xFF1F2A44);
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return const MaterialApp(
//       title: 'Jeux de Click',
//       debugShowCheckedModeBanner: false,
//       home: HomeScreen(),
//     );
//   }
// }

// class HomeScreen extends StatefulWidget {
//   const HomeScreen({super.key});

//   @override
//   State<HomeScreen> createState() => _HomeScreenState();
// }

// class _HomeScreenState extends State<HomeScreen> {
//   final letters = ['image1', 'image2'];
//   final random = Random();

//   String left = 'image1';
//   String right = 'image1';
//   String result = 'Essaye encore!';
//   bool busy = false;

//   Future<void> _play() async {
//     if (busy) return;
//     busy = true;
//     setState(() => result = '...');

//     for (var i = 0; i < 10; i++) {
//       setState(() {
//         left = letters[random.nextInt(letters.length)];
//         right = letters[random.nextInt(letters.length)];
//       });
//       await Future.delayed(const Duration(milliseconds: 200));
//       if (!mounted) return;
//     }

//     setState(() {
//       result = left == right ? 'Same image' : 'Not the same image';
//       busy = false;
//     });
//   }

//   Widget _card(String letter) {
//     return Expanded(
//       child: Container(
//         margin: const EdgeInsets.all(8),
//         padding: const EdgeInsets.all(12),
//         height: 150,
//         decoration: BoxDecoration(
//           color: AppColors.card,
//           borderRadius: BorderRadius.circular(16),
//           boxShadow: [
//             BoxShadow(
//               color: AppColors.primary.withOpacity(0.15),
//               blurRadius: 12,
//               offset: const Offset(0, 6),
//             ),
//           ],
//         ),
//         child: Image.asset('images/$letter.png', fit: BoxFit.contain),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.background,
//       appBar: AppBar(
//         title: const Text(
//           'Jeux de Click',
//           style: TextStyle(
//             color: Colors.white,
//             fontWeight: FontWeight.w600,
//             letterSpacing: 1,
//           ),
//         ),
//         centerTitle: true,
//         backgroundColor: AppColors.primary,
//       ),
//       body: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Text(
//             result,
//             style: const TextStyle(
//               fontSize: 20,
//               fontWeight: FontWeight.w600,
//               color: AppColors.text,
//             ),
//           ),
//           const SizedBox(height: 30),
//           Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 12),
//             child: Row(children: [_card(left), _card(right)]),
//           ),
//           const SizedBox(height: 30),
//           ElevatedButton(
//             onPressed: busy ? null : _play,
//             style: ElevatedButton.styleFrom(
//               backgroundColor: AppColors.accent,
//               foregroundColor: AppColors.primary,
//               padding: const EdgeInsets.symmetric(horizontal: 44, vertical: 14),
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(30),
//               ),
//             ),
//             child: const Text(
//               'Jouer',
//               style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

//
//
// import 'package:flutter/material.dart';

// void main() => runApp(const MaterialApp(home: FirstApp()));

// class FirstApp extends StatefulWidget {
//   const FirstApp({super.key});
//   @override
//   State<FirstApp> createState() => _FirstAppState();
// }

// class _FirstAppState extends State<FirstApp> {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('Liste Horizontale'), centerTitle: true),
//       body: ListView(
//         scrollDirection: Axis.horizontal,
//         children: [
//           Container(width: 150, color: Colors.red[300]),
//           Container(width: 150, color: Colors.indigo[200]),
//           Container(width: 150, color: Colors.green[400]),
//           Container(width: 150, color: Colors.yellow[300]),
//           Container(width: 150, color: Colors.orange[300]),
//         ],
//       ),
//     );
//   }
// }
//

//

//
// import 'package:flutter/material.dart';

// void main() {
//   runApp(
//     MaterialApp(
//       home: Scaffold(
//         body: SafeArea(
//           child: Center(
//             child: SizedBox(
//               width: 100,
//               child: Container(height: 60, width: 200, color: Colors.red),
//             ),
//           ),
//         ),
//       ),
//     ),
//   );
// }
//
//
// import 'package:flutter/material.dart';

// void main() => runApp(const MaterialApp(home: Demo()));

// class Demo extends StatelessWidget {
//   const Demo({super.key});

//   Widget bloc(Widget box) {
//     return Column(
//       mainAxisSize: MainAxisSize.min,
//       children: [const SizedBox(height: 40), box, const SizedBox(height: 40)],
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     final box = Container(
//       width: 200,
//       height: 60,
//       decoration: BoxDecoration(
//         color: Colors.deepPurple.shade100,
//         borderRadius: BorderRadius.circular(6),
//       ),
//     );

//     return Scaffold(
//       body: Center(
//         child: Wrap(
//           spacing: 60,
//           runSpacing: 40,
//           children: [
//             bloc(box),
//             bloc(SizedBox(width: 100, child: box)),
//           ],
//         ),
//       ),
//     );
//   }
// }
//
//
// import 'package:flutter/material.dart';

// void main() => runApp(const MaterialApp(home: Demo()));

// class Demo extends StatelessWidget {
//   const Demo({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final box = Container(
//       width: 200,
//       height: 60,
//       decoration: BoxDecoration(
//         color: Colors.deepPurple.shade100,
//         borderRadius: BorderRadius.circular(6),
//       ),
//     );

//     // return Scaffold(
//     //   body: Center(
//     //     child: Wrap(
//     //       spacing: 60,
//     //       runSpacing: 40,
//     //       children: [
//     //         box,
//     //         SizedBox(width: 100, child: box),
//     //       ],
//     //     ),
//     //   ),
//     // );

//     return Scaffold(
//       body: Center(
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             box,
//             const SizedBox(height: 150),
//             SizedBox(width: 100, child: box),
//           ],
//         ),
//       ),
//     );
//   }
// }
//
//
//
//
//
// import 'package:material_ui/material_ui.dart';

// void main() {
//   runApp(
//     MaterialApp(
//       home: Scaffold(
//         body: SafeArea(child: Column(children: [Text('Nom'), Text('Filiere')])),
//       ), // Scaffold
//     ), // MaterialApp
//   );
// }
//
//
// import 'package:material_ui/material_ui.dart';

// void main() {
//   runApp(
//     MaterialApp(
//       home: Scaffold(
//         body: SafeArea(
//           child: Padding(
//             padding: const EdgeInsets.all(30.0),
//             child: Column(children: [Text('Nom'), Text('Filiere')]),
//           ),
//         ),
//       ),
//     ),
//   );
// }
//
//
// import 'package:material_ui/material_ui.dart';

// void main() {
//   runApp(
//     MaterialApp(
//       home: Scaffold(
//         body: SafeArea(
//           child: Padding(
//             padding: EdgeInsets.fromLTRB(20, 20, 20, 20),
//             child: Column(
//               children: [Text('Nom'), SizedBox(height: 30.0), Text('Filiere')],
//             ),
//           ),
//         ),
//       ),
//     ),
//   );
// }
//
//
//
// import 'package:flutter/material.dart';

// void main() {
//   runApp(
//     MaterialApp(
//       home: Scaffold(
//         backgroundColor: Colors.white,
//         body: SafeArea(
//           child: Column(
//             children: [
//               const SizedBox(height: 16),
//               const Text('Valeurs initiales'),
//               Expanded(
//                 child: Center(
//                   child: Container(
//                     width: 160,
//                     height: 150,
//                     decoration: BoxDecoration(
//                       color: Colors.grey.shade300,
//                       borderRadius: BorderRadius.circular(8),
//                     ),
//                     child: Container(
//                       margin: const EdgeInsets.all(8),
//                       padding: const EdgeInsets.all(16),
//                       decoration: BoxDecoration(
//                         color: Colors.white,
//                         borderRadius: BorderRadius.circular(6),
//                       ),
//                       child: const Text(
//                         'Profil',
//                         style: TextStyle(fontWeight: FontWeight.bold),
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     ),
//   );
// }
//
//
// import 'package:flutter/material.dart';

// void main() {
//   runApp(
//     MaterialApp(
//       home: Scaffold(
//         backgroundColor: Colors.white,
//         body: SafeArea(
//           child: Column(
//             children: [
//               const SizedBox(height: 16),
//               const Text('Marge doublée'),
//               Expanded(
//                 child: Center(
//                   child: Container(
//                     width: 160,
//                     height: 150,
//                     decoration: BoxDecoration(
//                       color: Colors.grey.shade300,
//                       borderRadius: BorderRadius.circular(8),
//                     ),
//                     child: Container(
//                       margin: const EdgeInsets.all(16),
//                       padding: const EdgeInsets.all(16),
//                       decoration: BoxDecoration(
//                         color: Colors.white,
//                         borderRadius: BorderRadius.circular(6),
//                       ),
//                       child: const Text(
//                         'Profil',
//                         style: TextStyle(fontWeight: FontWeight.bold),
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     ),
//   );
// }
//
//
// import 'package:flutter/material.dart';

// void main() {
//   runApp(
//     MaterialApp(
//       home: Scaffold(
//         backgroundColor: Colors.white,
//         body: SafeArea(
//           child: Column(
//             children: [
//               const SizedBox(height: 16),
//               const Text('Padding doublé'),
//               Expanded(
//                 child: Center(
//                   child: Container(
//                     width: 160,
//                     height: 150,
//                     decoration: BoxDecoration(
//                       color: Colors.grey.shade300,
//                       borderRadius: BorderRadius.circular(8),
//                     ),
//                     child: Container(
//                       margin: const EdgeInsets.all(8),
//                       padding: const EdgeInsets.all(32),
//                       decoration: BoxDecoration(
//                         color: Colors.white,
//                         borderRadius: BorderRadius.circular(6),
//                       ),
//                       child: const Text(
//                         'Profil',
//                         style: TextStyle(fontWeight: FontWeight.bold),
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     ),
//   );
// }
//
//
//
// import 'package:flutter/material.dart';

// void main() {
//   runApp(
//     MaterialApp(
//       home: Scaffold(
//         backgroundColor: const Color(0xFFF7F5F0),
//         body: SafeArea(
//           child: Padding(
//             padding: const EdgeInsets.all(20),
//             child: Container(
//               height: 200,
//               width: 200,
//               color: const Color(0xFF8D99AE), // gris argenté // doré
//               child: Container(
//                 margin: const EdgeInsets.all(20),
//                 color: const Color(0xFF14213D), // bleu nuit
//                 child: const Text(
//                   'Profil',
//                   style: TextStyle(color: Color(0xFFF7F5F0), fontSize: 20),
//                 ),
//               ),
//             ),
//           ),
//         ),
//       ),
//     ),
//   );
// }
//
//
//
// import 'package:flutter/material.dart';

// void main() {
//   runApp(
//     MaterialApp(
//       home: Scaffold(
//         backgroundColor: Colors.white,
//         body: SafeArea(
//           child: Column(
//             children: [
//               const SizedBox(height: 16),
//               const Text('Rayon 12'),
//               Expanded(
//                 child: Center(
//                   child: Container(
//                     width: 220,
//                     height: 70,
//                     padding: const EdgeInsets.fromLTRB(8, 20, 8, 8),
//                     decoration: BoxDecoration(
//                       color: Colors.blue.shade50,
//                       border: Border.all(color: Colors.blue),
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                     child: const Text('Text'),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     ),
//   );
// }
//
//
// import 'package:flutter/material.dart';

// void main() {
//   runApp(
//     MaterialApp(
//       home: Scaffold(
//         backgroundColor: Colors.white,
//         body: SafeArea(
//           child: Column(
//             children: [
//               const SizedBox(height: 16),
//               const Text('Rayon 24 avec padding'),
//               Expanded(
//                 child: Center(
//                   child: Container(
//                     width: 220,
//                     height: 70,
//                     padding: const EdgeInsets.fromLTRB(20, 20, 8, 8),
//                     decoration: BoxDecoration(
//                       color: Colors.blue.shade50,
//                       border: Border.all(color: Colors.blue),
//                       borderRadius: BorderRadius.circular(24),
//                     ),
//                     child: const Text('Text'),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     ),
//   );
// }
//
//
//
// import 'package:flutter/material.dart';

// void main() {
//   runApp(
//     MaterialApp(
//       home: Scaffold(
//         backgroundColor: Colors.white,
//         body: SafeArea(
//           child: Column(
//             children: [
//               const SizedBox(height: 16),
//               const Text('Center'),
//               Expanded(
//                 child: Center(
//                   child: Container(
//                     width: 240,
//                     height: 160,
//                     decoration: BoxDecoration(
//                       color: Colors.blue.shade50,
//                       border: Border.all(color: Colors.blue),
//                       borderRadius: BorderRadius.circular(8),
//                     ),
//                     child: const Center(
//                       child: Icon(Icons.star, color: Colors.orange),
//                     ),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     ),
//   );
// }
//
//
// import 'package:flutter/material.dart';

// void main() {
//   runApp(
//     MaterialApp(
//       home: Scaffold(
//         backgroundColor: Colors.white,
//         body: SafeArea(
//           child: Column(
//             children: [
//               const SizedBox(height: 16),
//               const Text('Align'),
//               Expanded(
//                 child: Center(
//                   child: Container(
//                     width: 240,
//                     height: 160,
//                     decoration: BoxDecoration(
//                       color: Colors.blue.shade50,
//                       border: Border.all(color: Colors.blue),
//                       borderRadius: BorderRadius.circular(8),
//                     ),
//                     child: const Align(
//                       alignment: Alignment.bottomRight,
//                       child: Icon(Icons.star, color: Colors.orange),
//                     ),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     ),
//   );
// }
//
//
import 'package:flutter/material.dart';

void main() {
  runApp(
    MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 16),
              const Text('Align'),
              Expanded(
                child: Center(
                  child: Container(
                    width: 240,
                    height: 160,
                    decoration: BoxDecoration(
                      color: Colors.blue.shade50,
                      border: Border.all(color: Colors.blue),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Align(
                      alignment: Alignment.topLeft,
                      child: Icon(Icons.star, color: Colors.orange),
                    ),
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
