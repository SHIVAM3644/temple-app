// import 'package:flutter/material.dart';
// import 'package:flutter/rendering.dart';
// import 'package:google_fonts/google_fonts.dart';
// import '../VisitorInformation.dart';

// class TempleScreen extends StatelessWidget {
//   const TempleScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: AppBar(surfaceTintColor: Colors.white,
//         backgroundColor: Colors.white,
//         title: Text("Kashi Vishwanath Temple",
//             style:
//                 GoogleFonts.inter(fontWeight: FontWeight.w500, fontSize: 18)),
//         actions: [
//           Container(
//             height: 35,
//             width: 35,
//             decoration:
//                const BoxDecoration(shape: BoxShape.circle, color: Color(0xFFFF6F27)),
//             child: Image.asset('assets/pencil.png',color: Colors.white,),
//           ),
//           const SizedBox(width: 8),
//           Container(height: 35,
//             width: 35,
//             decoration:
//             const BoxDecoration(shape: BoxShape.circle, color: Color(0xFFFF0707)),
//             child: Image.asset('assets/delete.png',color: Colors.white,),),
//           const SizedBox(width: 10),
//         ],
//       ),
//       body: SingleChildScrollView(
//         child: Column(
//           children: [
//             Container(
//               margin: const EdgeInsets.only(left: 20),
//               width: MediaQuery.of(context).size.width,
//               height: 200,
//               decoration: const BoxDecoration(
//                 //color: Colors.brown,
//                 borderRadius: BorderRadius.all(Radius.circular(12)),
//                 image: DecorationImage(
//                     fit: BoxFit.cover,
//                     image: AssetImage('assets/G.png')
//                 ),
//               ),
//             ),
//             Container(
//               margin: const EdgeInsets.only(left: 20,right: 20),
//               child: Column(
//                 children: [
//                   const SizedBox(
//                     height: 15,
//                   ),
//                   Row(
//                     children: [
//                       Container(
//                         height: 50,
//                         width: 290,
//                         decoration: BoxDecoration(
//                             color: const Color(0xFFFF6F27),
//                             borderRadius: BorderRadius.circular(12)),
//                         child: const Row(
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           children: [
//                             Icon(
//                               Icons.add,
//                               size: 15,
//                               color: Colors.white,
//                             ),
//                             Text(
//                               "Add more images",
//                               style: TextStyle(
//                                   color: Colors.white,
//                                   fontSize: 15,
//                                   fontWeight: FontWeight.w600),
//                             ),
//                           ],
//                         ),
//                       ),
//                       const SizedBox(
//                         width: 10,
//                       ),
//                       Container(
//                         height: 50,
//                         width: 50,
//                         decoration: const BoxDecoration(
//                             color: Color(0xFFFF6F27), shape: BoxShape.circle),
//                         child: Image.asset(
//                           'assets/share.png',
//                           color: Colors.white,
//                         ),
//                       )
//                     ],
//                   ),
//                   const SizedBox(
//                     height: 10,
//                   ),
//                   Container(
//                     width: 480, height: 80,
//                     //color: Colors.deepOrangeAccent,
//                     child: Stack(
//                       children: [
//                         Container(
//                           //color: Colors.red,
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Row(
//                                 children: [
//                                   Text("Shri Kashi Vishwanath Temple",
//                                       style: GoogleFonts.inter(
//                                           fontWeight: FontWeight.w700,
//                                           fontSize: 14)),
//                                   Text(
//                                     "(श्री काशी विश्वनाथ मंदिर)",
//                                     style: GoogleFonts.inter(
//                                         color: Color(0xFF606267), fontSize: 13),
//                                   )
//                                 ],
//                               ),
//                               const SizedBox(
//                                 height: 10,
//                               ),
//                               const Row(
//                                 children: [
//                                   Text(
//                                     "Primary Deity: ",
//                                     style: TextStyle(fontSize: 13),
//                                   ),
//                                   Text(
//                                     "Lord Shiva (Jyotirlinga)",
//                                     style: TextStyle(
//                                         fontSize: 13, color: Colors.grey),
//                                   ),
//                                 ],
//                               ),
//                               Row(
//                                 children: [
//                                   Container(
//                                     height: 13,
//                                     width: 13,
//                                     child: Image.asset('assets/mappin.png',color: Color(0xFFFF6F27),),
//                                   ),
//                                   const SizedBox(width: 5),
//                                   const Text(
//                                     "Varanasi, UP",
//                                     style: TextStyle(
//                                         fontSize: 13, color: Colors.grey),
//                                   ),
//                                 ],
//                               )
//                             ],
//                           ),
//                         ),
//                         Positioned(
//                           bottom: 0,
//                           right: 0,
//                           child: Container(
//                             height: 35,
//                             width: 110,
//                             //color: Colors.black,
//                             decoration: BoxDecoration(
//                                 borderRadius:
//                                     const BorderRadius.all(Radius.circular(8)),
//                                 border:
//                                     Border.all(color: const Color(0xFFFF6F27))),
//                             child: Row(
//                               mainAxisAlignment: MainAxisAlignment.center,
//                               children: [
//                                 Container(
//                                   height: 15,
//                                   width: 15,
//                                   child: Image.asset('assets/playcircle.png',color: const Color(0xFFFF6F27),),
//                                 ),
//                                 const SizedBox(
//                                   width: 5,
//                                 ),
//                                 const Text(
//                                   "Live darshan",
//                                   style: TextStyle(
//                                       color: Color(0xFFFF6F27),
//                                       fontWeight: FontWeight.w600),
//                                 )
//                               ],
//                             ),
//                           ),
//                         )
//                       ],
//                     ),
//                   ),
//                   const SizedBox(
//                     height: 15,
//                   ),
//                   const VisitorInformation(),
//                   const SizedBox(
//                     height: 15,
//                   ),
//                   // Container(
//                   //   width: 480,
//                   //   height: 110,
//                   //   color: Colors.amber,
//                   //   child: const Column(
//                   //     crossAxisAlignment: CrossAxisAlignment.start,
//                   //     children: [
//                   //       Text(
//                   //         "Dive into Divinity",
//                   //         style: TextStyle(
//                   //             fontSize: 17, fontWeight: FontWeight.w400),
//                   //       ),
//                   //       SizedBox(
//                   //         height: 10,
//                   //       ),
//                   //       Row(
//                   //         crossAxisAlignment: CrossAxisAlignment.center,
//                   //         mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                   //         children: [
//                   //           Column(mainAxisAlignment: MainAxisAlignment.center,
//                   //             children: [
//                   //               CircleAvatar(
//                   //                   radius: 25,
//                   //                   backgroundColor: Colors.white,
//                   //                   backgroundImage:
//                   //                       AssetImage('assets/image1.png')),
//                   //               SizedBox(
//                   //                 height: 5,
//                   //               ),
//                   //               Text(
//                   //                 "Shiva Bhajans",
//                   //                 style: TextStyle(
//                   //                     fontSize: 10,
//                   //                     color: Color(0xFF505864),
//                   //                     fontWeight: FontWeight.w400),
//                   //               )
//                   //             ],
//                   //           ),
//                   //           Column(
//                   //             mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                   //             children: [
//                   //               CircleAvatar(
//                   //                 backgroundColor: Colors.white,
//                   //                 backgroundImage:
//                   //                     AssetImage('assets/i.png'),
//                   //                 radius: 25,
//                   //               ),
//                   //               SizedBox(
//                   //                 height: 5,
//                   //               ),
//                   //               Text(
//                   //                 "Powerful Mantras",
//                   //                 style: TextStyle(
//                   //                     fontSize: 10,
//                   //                     color: Color(0xFF505864),
//                   //                     fontWeight: FontWeight.w400),
//                   //               )
//                   //             ],
//                   //           ),
//                   //           Column(mainAxisAlignment: MainAxisAlignment.center,
//                   //             children: [
//                   //               CircleAvatar(
//                   //                 radius: 25,backgroundColor: Colors.white,
//                   //                 backgroundImage:
//                   //                     AssetImage('assets/image3.png'),
//                   //               ),
//                   //               SizedBox(
//                   //                 height: 5,
//                   //               ),
//                   //               Text(
//                   //                 "Morning Spirituality",
//                   //                 style: TextStyle(
//                   //                     fontSize: 10,
//                   //                     color: Color(0xFF505864),
//                   //                     fontWeight: FontWeight.w400),
//                   //               )
//                   //             ],
//                   //           ),
//                   //           Column(
//                   //             mainAxisAlignment: MainAxisAlignment.center,
//                   //             children: [
//                   //               CircleAvatar(
//                   //                 backgroundColor: Colors.white,
//                   //                 backgroundImage:
//                   //                     AssetImage('assets/image4.png'),
//                   //                 radius: 25,
//                   //               ),
//                   //               SizedBox(
//                   //                 height: 5,
//                   //               ),
//                   //               Text(
//                   //                 "Meditation",
//                   //                 style: TextStyle(
//                   //                     fontSize: 10,
//                   //                     color: Color(0xFF505864),
//                   //                     fontWeight: FontWeight.w400),
//                   //               )
//                   //             ],
//                   //           ),
//                   //         ],
//                   //       )
//                   //     ],
//                   //   ),
//                   // ),
//               Container(
//               padding: const EdgeInsets.only(left: 1, top: 8),
//               child: SizedBox(
//                 width: 480,
//                 height: 110,
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                         "Dive into Divinity",
//                         style: GoogleFonts.inter(
//                           // Updated to Inter
//                           fontSize: 15,
//                           fontWeight: FontWeight.w600,
//                           color: Color.fromARGB(255, 16, 24, 40),
//                         ),
//                     ),
//                     const SizedBox(height: 15),
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                       children: [
//                         Column(
//                           children: [
//                             Container(
//                               decoration: BoxDecoration(
//                                 borderRadius: BorderRadius.circular(21),
//                                 color: const Color.fromRGBO(255, 111, 39, 0.08),
//                               ),
//                               height: 45,
//                               width: 45,
//                               child: Center(
//                                 child: Image.asset(
//                                   'assets/music.png',
//                                   width: 34,
//                                   height: 34,
//                                 ),
//                               ),
//                             ),
//                             const SizedBox(height: 5),
//                             Text(
//                               "Shiva Bhajans",
//                               style: GoogleFonts.inter(fontSize: 8), // Updated
//                             ),
//                           ],
//                         ),
//                         Column(
//                           children: [
//                             Container(
//                               decoration: BoxDecoration(
//                                 borderRadius: BorderRadius.circular(21),
//                                 color: Color.fromRGBO(255, 111, 39, 0.08),
//                               ),
//                               height: 45,
//                               width: 45,

//                               child: Center(
//                                 child: Image.asset(
//                                   'assets/prayer.png',

//                                   width: 34,
//                                   height: 34,
//                                 ),
//                               ),
//                             ),
//                             SizedBox(height: 5),
//                             Text(
//                               "Powerful Mantras",
//                               style: GoogleFonts.inter(fontSize: 8), // Updated
//                             ),
//                           ],
//                         ),
//                         Column(
//                           children: [
//                             Container(
//                               decoration: BoxDecoration(
//                                 borderRadius: BorderRadius.circular(21),
//                                 color: Color.fromRGBO(255, 111, 39, 0.08),
//                               ),
//                               height: 45,
//                               width: 45,

//                               child: Center(
//                                 child: Image.asset(
//                                   'assets/sun.png',

//                                   width: 34,
//                                   height: 34,
//                                 ),
//                               ),
//                             ),
//                             SizedBox(height: 5),
//                             Text(
//                               "Morning Spirituality",
//                               style: GoogleFonts.inter(fontSize: 8), // Updated
//                             ),
//                           ],
//                         ),
//                         Column(
//                           children: [
//                             Container(
//                               decoration: BoxDecoration(
//                                 borderRadius: BorderRadius.circular(21),
//                                 color: Color.fromRGBO(255, 111, 39, 0.08),
//                               ),
//                               height: 45,
//                               width: 45,
//                               child: Center(
//                                 child: Image.asset(
//                                   'assets/meditation.png',

//                                   width: 34,
//                                   height: 34,
//                                 ),
//                               ),
//                             ),
//                             SizedBox(height: 5),
//                             Text(
//                               "Meditation",
//                               style: GoogleFonts.inter(fontSize: 8), // Updated
//                             ),
//                           ],
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//             )
//                 ],
//               ),
//             ),
//             Container(
//               width: MediaQuery.of(context).size.width,
//               //color: Colors.red,
//               height: 230,
//               child: Image.asset('assets/map.png'),
//             ),
//             Padding(
//               padding: const EdgeInsets.all(15.0),
//               child: Container(
//                 width: 480,
//                 decoration: BoxDecoration(
//                   borderRadius: BorderRadius.circular(12),
//                   border: Border.all(
//                     width: 1,
//                     color: const Color.fromARGB(255, 234, 236, 240),
//                   ),
//                 ),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Container(
//                       decoration: const BoxDecoration(
//                         color: Color.fromARGB(255, 249, 250, 251),
//                         border: Border(
//                           bottom: BorderSide(
//                             color: Color.fromARGB(255, 234, 236, 240),
//                           ),
//                         ),
//                         borderRadius: BorderRadius.only(
//                           topRight: Radius.circular(10),
//                           topLeft: Radius.circular(10),
//                         ),
//                       ),
//                       width: 480,
//                       child: Padding(
//                         padding: const EdgeInsets.all(8.0),
//                         child: Text(
//                           "Major Festivals & Events",
//                           style: GoogleFonts.inter(
//                             fontSize: 14,
//                             fontWeight: FontWeight.w500,
//                             color: const Color.fromARGB(255, 16, 24, 40),
//                           ), // Updated
//                         ),
//                       ),
//                     ),
//                     const SizedBox(height: 10),
//                     Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Container(
//                           margin: const EdgeInsets.only(
//                               left: 10, right: 10, top: 5, bottom: 5),
//                           padding: const EdgeInsets.only(left: 8),
//                           child: Column(
//                             children: [
//                               Row(
//                                 children: [
//                                   const Text('• '),
//                                   Text(
//                                     "Maha Shivarati: Grand rituals, overnight chanting",
//                                     style: GoogleFonts.inter(
//                                       fontSize: 11,
//                                     ), // Updated
//                                   ),
//                                 ],
//                               ),
//                               Row(
//                                 children: [
//                                   const Text('• '),
//                                   Text(
//                                     "Ganga Aarti: Daily sacred rituals at Dashashwameth Ghat",
//                                     style: GoogleFonts.inter(
//                                       fontSize: 11,
//                                     ), // Updated
//                                   ),
//                                 ],
//                               ),
//                             ],
//                           ),
//                         ),
//                         const SizedBox(height: 10),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//             Container(
//               margin: const EdgeInsets.only(left: 15, right: 15),
//               child: Column(
//                 children: [
//                   ExpansionTile(
//                       title: Text(
//                     "Historical Background",
//                     style: GoogleFonts.inter(fontWeight: FontWeight.w400),
//                   )),
//                   const Divider(
//                     indent: 10,
//                     endIndent: 10,
//                   ),
//                   ExpansionTile(
//                       title: Text(
//                     "Mythological Story",
//                     style: GoogleFonts.inter(fontWeight: FontWeight.w400),
//                   )),
//                   const Divider(indent: 10, endIndent: 10),
//                   ExpansionTile(
//                       title: Text(
//                     "Spiritual Significance",
//                     style: GoogleFonts.inter(fontWeight: FontWeight.w400),
//                   )),
//                 ],
//               ),
//             ),
//             Container(
//               height: 250,
//               margin: const EdgeInsets.all(15),
//               child: GridView.builder(
//                 itemBuilder: (context, index) {
//                   return Container(
//                     decoration: const BoxDecoration(
//                       image: DecorationImage(
//                         fit: BoxFit.fill,
//                         image: AssetImage('assets/image5.png'),
//                       ),
//                       color: Colors.red,
//                       borderRadius: BorderRadius.all(
//                         Radius.circular(12),
//                       ),
//                     ),
//                   );
//                 },
//                 itemCount: 4,
//                 gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//                     crossAxisCount: 2,
//                     childAspectRatio: 3 / 2,
//                     mainAxisSpacing: 10,
//                     crossAxisSpacing: 10),
//                 shrinkWrap: true,
//               ),
//             ),
//             Container(
//               //color: Colors.red,
//               padding: const EdgeInsets.only(right: 220, bottom: 8),
//               child: Text(
//                 "Devotee reviews",
//                 style: GoogleFonts.inter(
//                   fontWeight: FontWeight.w600,
//                   color: const Color.fromARGB(255, 16, 24, 40),
//                   fontSize: 16,
//                 ),
//               ),
//             ),
//             reviewCard(
//                 "Rodger Struck",
//                 "https://s3-alpha-sig.figma.com/img/f222/4ed0/b27c43da452b651a683eeaedcc024183?Expires=1745798400&Key-Pair-Id=APKAQ4GOSFWCW27IBOMQ&Signature=b0V3kEV7SFj7DJhGEwba9yng0v3msFfv8n4LMOC0zkxL2jmFNLc8XLirf8v5mJsCKDb1iZ4WLqik0S-QOspnta3h44H36mpQD9TGPYvj4CGCz4OeooN36bJxUO6~K9dhCu4W5lDMzbkbRuYuHK3WDYCTAX43irNfvZWZWwU6rtVjpKAsoBdv4Ooz5NuGSdwjqiDGVNbjjt33FVjEpmwq0XuEdiBoJDYni7ObfVhlQVWffITc5poT17sEKy7Tr99ka7GtuWCuexsGbZKabOmJDXXkL45z-LCP07CrvpobdtdcHxa2rq1v~uucsZfWUg2C77dEHgGbERBIrOtIkSD0-Q__",
//                 "Kashi Vishwanath Temple  is one of the holiest Hindu temples dedicated to Lord Shiva, located in Varanasi, Uttar Pradesh, India."),
//           ],
//         ),
//       ),
//     );
//   }
// }

// Widget reviewCard(String text, String image, String description) {
//   return ListView.builder(
//     shrinkWrap: true,
//     itemCount: 2,
//     itemBuilder: (context, index) {
//       return Padding(
//         padding: const EdgeInsets.only(left: 15, right: 15),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Row(
//               children: [
//                 Container(
//                   width: 50,
//                   height: 50,
//                   decoration: BoxDecoration(
//                       shape: BoxShape.circle,
//                       border: Border.all(width: 3, color: Colors.white),
//                       image: DecorationImage(
//                           fit: BoxFit.fill, image: NetworkImage(image))),
//                 ),
//                 const SizedBox(width: 10),
//                 Text(
//                   text,
//                   style: GoogleFonts.inter(
//                     fontSize: 14,
//                     fontWeight: FontWeight.w500,
//                     color: const Color.fromARGB(255, 16, 24, 40),
//                   ), // Updated
//                 ),
//               ],
//             ),
//             Padding(
//               padding: const EdgeInsets.only(left: 5.0, top: 5),
//               child: Text(
//                 description,
//                 style: GoogleFonts.inter(
//                   fontWeight: FontWeight.w400,
//                   fontSize: 12,
//                   color: const Color(0xFF667085),
//                 ), // Updated
//               ),
//             ),
//             const SizedBox(
//               height: 10,
//             ),
//           ],
//         ),
//       );
//     },
//   );
// }
