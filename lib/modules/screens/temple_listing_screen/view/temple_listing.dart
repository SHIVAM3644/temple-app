import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart'; // Add this import
import 'package:lazy_load_scrollview/lazy_load_scrollview.dart';
import 'package:provider/provider.dart';
import 'package:temple_app/MODEL/templelistingmodel.dart';
import 'package:temple_app/modules/screens/temple_listing_screen/controller/temple.controller.dart';
import 'package:temple_app/modules/screens/temple_profile_screen/view/temple_screen.dart';

class TempleListingScreen extends StatefulWidget {
  @override
  State<TempleListingScreen> createState() => _TempleListingScreenState();
}

class _TempleListingScreenState extends State<TempleListingScreen> {
  int page = 1;
  bool loading = true;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((a) async {
      page = 1;
      context.read<TempleController>().temples = [];
      await loadMore();
      setState(() {
        loading = false;
      });
    });
  }

  loadMore() async {
    await context.read<TempleController>().getTemples(page: page);
    page++;
  }

  @override
  Widget build(BuildContext context) {
    final temples = context.select((TempleController obj) => obj.temples);
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        centerTitle: false,
        leadingWidth: 36,

        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        leading: Padding(
          padding: const EdgeInsets.only(left: 20),
          child: GestureDetector(
            onTap: () {
              Navigator.pop(context);
            },
            child: Icon(Icons.arrow_back, size: 20),
          ),
        ),
        title: Text(
          'Temple Listing',
          style: GoogleFonts.inter(
            // Updated to Inter
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Color.fromARGB(255, 16, 24, 40),
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 15.0),
            child: Container(
              height: 39,
              width: 101,

              decoration: BoxDecoration(
                border: Border.all(color: Color.fromARGB(255, 234, 236, 240)),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(width: 15),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 3.0),
                    child: Icon(
                      Icons.filter_list,
                      size: 17,
                      weight: 11,
                      fill: 1,
                      color: Color.fromARGB(255, 52, 64, 84),
                    ),
                  ),
                  SizedBox(width: 11),
                  Padding(
                    padding: const EdgeInsets.only(right: 8.0),
                    child: Text(
                      "Filters",
                      style: GoogleFonts.inter(
                        color: Color.fromARGB(255, 52, 64, 84),
                        fontWeight: FontWeight.w600,
                        fontSize: 13,
                      ), // Updated to Inter
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      body:
          loading == true
              ? Center(child: CircularProgressIndicator())
              : Column(
                children: [
                  RowCard(),
                  Expanded(
                    child: LazyLoadScrollView(
                      onEndOfPage: () => loadMore(),
                      child: ListView.builder(
                        padding: const EdgeInsets.all(20),
                        itemCount: temples.length,
                        itemBuilder: (context, index) {
                          return templecard(context, temples[index]);
                        },
                      ),
                    ),
                  ),
                ],
              ),
    );
  }
}

Widget RowCard() {
  final List<String> imageUrls = [
    'https://m.media-amazon.com/images/I/71IwtOtHsmL._AC_UF1000,1000_QL80_.jpg',
    'https://rukminim2.flixcart.com/image/850/1000/xif0q/painting/x/t/r/11-5-1-shiva-01-sagar-original-imagtuaheh5fhgnv.jpeg?q=90&crop=false',
    'https://5.imimg.com/data5/SELLER/Default/2022/11/GL/OU/RE/138083958/vishnu-scc.jpg',
    'https://m.media-amazon.com/images/I/91+l+RS6vLL.jpg',
    'https://images.meesho.com/images/products/436576356/jsnjz_512.jpg',
    'https://m.media-amazon.com/images/I/71IwtOtHsmL._AC_UF1000,1000_QL80_.jpg',
    'https://rukminim2.flixcart.com/image/850/1000/xif0q/painting/x/t/r/11-5-1-shiva-01-sagar-original-imagtuaheh5fhgnv.jpeg?q=90&crop=false',
    'https://5.imimg.com/data5/SELLER/Default/2022/11/GL/OU/RE/138083958/vishnu-scc.jpg',
    'https://m.media-amazon.com/images/I/91+l+RS6vLL.jpg',
    'https://images.meesho.com/images/products/436576356/jsnjz_512.jpg',
  ];

  return SizedBox(
    height: 80,
    child: ListView.builder(
      scrollDirection: Axis.horizontal,
      itemCount: imageUrls.length,
      itemBuilder: (context, index) {
        return Padding(
          padding: const EdgeInsets.all(8.0),
          child: Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(width: 2, color: Colors.white),
            ),
            child: ClipOval(
              child: Image.network(
                imageUrls[index],
                fit: BoxFit.cover,
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress == null) return child;
                  return Center(
                    child: CircularProgressIndicator(
                      value:
                          loadingProgress.expectedTotalBytes != null
                              ? loadingProgress.cumulativeBytesLoaded /
                                  loadingProgress.expectedTotalBytes!
                              : null,
                    ),
                  );
                },
                errorBuilder: (context, error, stackTrace) {
                  return const Icon(Icons.error);
                },
              ),
            ),
          ),
        );
      },
    ),
  );
}

Widget templecard(BuildContext context, TempleModel temple) {
  return InkWell(
    onTap: () {
      context.read<TempleController>().selectedTemple = temple;
      Navigator.push(
        context,
        CupertinoPageRoute(builder: (context) => TempleScreen()),
      );
    },
    child: Card(
      margin: const EdgeInsets.only(bottom: 10),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.network(
              temple.templeImageUrl?.firstOrNull ?? '',
              height: 200,
              width: double.maxFinite,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return SizedBox(
                  height: 200,
                  width: double.maxFinite,
                  child: Center(
                    child: Icon(Icons.broken_image, color: Colors.black),
                  ),
                );
              },
            ),
          ),
          Container(
            height: 200,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              gradient: LinearGradient(
                begin: Alignment.bottomCenter,
                end: Alignment.topCenter,
                colors: [Colors.black.withOpacity(0.6), Colors.transparent],
              ),
            ),
          ),
          Positioned(
            top: -1,
            left: 0,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  bottomRight: Radius.circular(8),
                  topLeft: Radius.circular(11.12),
                ),
              ),
              child: Row(
                children: [
                  SizedBox(
                    height: 11,
                    width: 11,
                    child: Image.asset(
                      "assets/images/map-pin-range-line.png",
                      color: const Color.fromARGB(255, 255, 111, 39),
                    ),
                  ),
                  const SizedBox(width: 3),
                  Text(
                    temple.templeLocation ?? 'location not Found',
                    style: TextStyle(
                      fontFamily: 'Inter', // Added Inter font
                    ),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            bottom: 20,
            left: 10,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  temple.name ?? ' Temple Name not Found',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Inter', // Added Inter font
                  ),
                ),
                SizedBox(height: 5),
                Row(
                  children: [
                    Icon(Icons.access_time, color: Colors.orange, size: 16),
                    SizedBox(width: 5),
                    Text(
                      "6:00 AM - 9:00 PM",
                      style: TextStyle(
                        color: Colors.white,
                        fontFamily: 'Inter', // Added Inter font
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}
