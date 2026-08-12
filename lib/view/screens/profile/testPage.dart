import 'package:flutter/material.dart';
import 'package:soundapplication/model/img_model.dart';

class TestPage extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    return _TestPage();
  }
}

class _TestPage extends State<TestPage> {
  TextEditingController search = TextEditingController();
  bool selectedIndex = false;
  List<Map<String, String>> products = [
    {
      "img": "assets/images/shopsirl.png",
      "title": "Women's Jacket",
      "price": "₹1,299",
    },
    {
      "img": "assets/images/shopsirl.png",
      "title": "Casual T-Shirt",
      "price": "₹799",
    },
    {
      "img": "assets/images/shopsirl.png",
      "title": "Denim Jeans",
      "price": "₹1,499",
    },
    {
      "img": "assets/images/shopsirl.png",
      "title": "Sneakers",
      "price": "₹2,199",
    },
    {
      "img": "assets/images/shopFashionGirl.png",
      "title": "Hoodie",
      "price": "₹999",
    },
    {
      "img": "assets/images/shopFashionGirl.png",
      "title": "Summer Dress",
      "price": "₹1,799",
    },
    {
      "img": "assets/images/shopFashionGirl.png",
      "title": "Hand Bag",
      "price": "₹2,499",
    },
    {
      "img": "assets/images/shopFashionGirl.png",
      "title": "Watch",
      "price": "₹3,999",
    },
  ];

  List<Map<String, String>> items = [
    {"img": "assets/images/fashion.png", "title": "All"},
    {"img": "assets/images/fashion.png", "title": "Fashion"},
    {"img": "assets/images/fashion.png", "title": "Electronics"},
    {"img": "assets/images/fashion.png", "title": "Beauty"},
    {"img": "assets/images/fashion.png", "title": "Sports"},
    {"img": "assets/images/fashion.png", "title": "Home"},
    {"img": "assets/images/fashion.png", "title": "Toys"},
    {"img": "assets/images/fashion.png", "title": "Books"},
    {"img": "assets/images/fashion.png", "title": "More"},
  ];
  List<ImgModel> img = [
    ImgModel(img: "assets/images/shopsale.png"),
    ImgModel(img: "assets/images/shopsale.png"),
    ImgModel(img: "assets/images/shopSalesinmart.png"),
    ImgModel(img: "assets/images/shopsale.png"),
  ];

  Widget IconList(BuildContext context) {
    return SizedBox(
      height: 95,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: items.length,
        itemBuilder: (context, index) {
          return GestureDetector(
            onTap: () {
              setState(() {
                selectedIndex = true;
              });
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Column(
                children: [
                  Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      color: selectedIndex == false
                          ? Colors.red
                          : Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Center(
                      child: Image.asset(
                        items[index]["img"]!,
                        width: 30,
                        height: 30,
                      ),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    items[index]["title"]!,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight(400),
                      fontSize: 13
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget SearchBox(TextEditingController search, BuildContext context) {
    return SizedBox(
      width: 350,
      height: 48,

      child: TextField(
        controller: search,
        textAlignVertical: TextAlignVertical.center,
        decoration: InputDecoration(
          filled: true,
          fillColor: Colors.white,

          hintText: "Search anything",
          hintStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
            fontSize: 19,
            fontWeight: FontWeight.w400,
            color: const Color(0xFF8A9A9D),
          ),

          prefixIcon: Padding(
            padding: const EdgeInsets.all(10),
            child: Image.asset(
              "assets/images/searchicon.png",
              width: 18,
              height: 18,
            ),
          ),
          suffixIcon: Padding(
            padding: const EdgeInsets.all(10),
            child: Image.asset(
              "assets/images/searchicon.png",
              width: 18,
              height: 18,
            ),
          ),

          prefixIconConstraints: const BoxConstraints(
            minWidth: 40,
            minHeight: 38,
          ),

          contentPadding: const EdgeInsets.symmetric(
            vertical: 0,
            horizontal: 10,
          ),

          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(25),
            borderSide: BorderSide.none,
          ),

          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(25),
            borderSide: BorderSide.none,
          ),

          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(25),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }

  Widget Top_Row(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        SizedBox(height: 40),
        GestureDetector(
          onTap: () {},
          child: Image.asset(
            "assets/images/shopIconmenu.png",
            width: 35,
            height: 35,
          ),
        ),
        SizedBox(width: 8),
        Column(
          children: [
            Text(
              "Good Morning",
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontSize: 16,
                fontWeight: FontWeight(400),
                color: Colors.white,
              ),
            ),
            Text(
              "Vikas Chandra",
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontSize: 20,
                fontWeight: FontWeight(600),
                color: Colors.white,
              ),
            ),
          ],
        ),
        Spacer(),
        Align(
          alignment: Alignment.topRight,
          child: IconButton(
            onPressed: () {},
            icon: Image.asset(
              "assets/images/shopIconmenu.png",
               width: 35,
            height: 35,
            ),
          ),
        ),
      ],
    );
  }

  Widget Top_container(double width) {
    return Container(
      width: width,
      height: 200,
      decoration: BoxDecoration(
        color: Colors.red,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: EdgeInsetsGeometry.all(20),
        child: Column(
          children: [
            SizedBox(height: 50),
            Top_Row(context),
            SizedBox(height: 10),

            SearchBox(search, context),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
        final height = MediaQuery.of(context).size.height;

    return Scaffold(
      body:
      Container(
        width: width,
        height: height  ,
        decoration: BoxDecoration(
          color: Colors.white
        ),

      child:
       SingleChildScrollView(
        child: Column(
          children: [
            Top_container(width),

            const SizedBox(height: 10),

            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  SizedBox(
                    width: width,
                    height: 180,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: img.length,
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                          child: Container(
  decoration: BoxDecoration(
    borderRadius: BorderRadius.circular(20),
    boxShadow: [
      BoxShadow(
        color: Colors.black.withOpacity(0.12), // halki shadow
        blurRadius: 10,
        spreadRadius: 1,
        offset: const Offset(0, 4),
      ),
    ],
  ),
  child: ClipRRect(
    borderRadius: BorderRadius.circular(20),
    child: Image.asset(
      img[index].img,
      width: width * 0.85,
      fit: BoxFit.cover,
    ),
  ),
)
                        );
                      },
                    ),
                  ),

                  const SizedBox(height: 20),

                  IconList(context),

              

                  Custom_ScrollableGrid(),
                ],
              ),
            ),
          ],
        ),
      ),
      ),
     floatingActionButton: FloatingActionButton(
  onPressed: () {},
  backgroundColor: Colors.red,
  shape: const CircleBorder(),
  child: Image.asset(
    "assets/images/shopbagicon.png", // Apni image ka path
    width: 28,
    height: 28,
    fit: BoxFit.contain,
  ),
),
  floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      
      bottomNavigationBar:Container(
  decoration: const BoxDecoration(
    color: Colors.white,
    boxShadow: [
      BoxShadow(
        color: Colors.black12,
        blurRadius: 10,
        offset: Offset(0, -2), // shadow upar ki taraf
      ),
    ],
  ),child:CustomBottom() 
    ));
  }
Widget CustomBottom() {
  return Material(
  elevation: 15,
  shadowColor: Colors.black26,
  child:
  BottomAppBar(
    color: Colors.white,
     elevation: 15,
    shape: const CircularNotchedRectangle(),
    notchMargin: 8,
    height: 70,
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        IconButton(
          onPressed: () {},
          icon: const Icon(Icons.home),
        ),
        IconButton(
          onPressed: () {},
          icon: const Icon(Icons.favorite),
        ),

        const SizedBox(width: 40), // FAB ke liye space

        IconButton(
          onPressed: () {},
          icon: const Icon(Icons.shopping_cart),
        ),
        IconButton(
          onPressed: () {},
          icon: const Icon(Icons.person),
        ),
      ],
    ),
  ));
}

  Widget Custom_ScrollableGrid() {
    return GridView.builder(
      shrinkWrap: true,
        padding: EdgeInsets.symmetric(vertical: 20),
      physics: const NeverScrollableScrollPhysics(),
 
      itemCount: products.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 15,
        mainAxisSpacing: 2,
        mainAxisExtent: 240, // Ca
      ),
      itemBuilder: (context, index) {
        return Column(
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                ClipPath(
                  clipper: BottomClipper(),
                  child:Container(
  decoration: BoxDecoration(
    borderRadius: BorderRadius.circular(12),
    boxShadow: [
      BoxShadow(
        color: Colors.black12,
        blurRadius: 10,
        offset: Offset(0, 3),
      ),
    ],
  ),
  child: ClipRRect(
    borderRadius: BorderRadius.circular(12),
    child: Image.asset(
      products[index]["img"]!,
      height: 170,
      width: double.infinity,
      fit: BoxFit.cover,
    ),
  ),
)
                ),
                Positioned(
                  top:5,
                  right:-110,
                  left:0,
                  child: CircleAvatar(
                    radius: 15,
                    backgroundColor: Colors.black54,
                    child: Image.asset(
                      "assets/images/heart.png",
                      width: 12,
                    ),
                  ),),

                Positioned(
                  bottom: -16,
                  left: 0,
                  right: 0,
                  child: CircleAvatar(
                    radius: 15,
                    backgroundColor: Colors.black54,
                    child: Image.asset(
                      "assets/images/shopbagicon.png",
                      width: 12,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            Text(
              products[index]["title"]!,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 5),

            Text(
              products[index]["price"]!,
              style: const TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        );
      },
    );
    
  }
}

class BottomClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path = Path();

    path.moveTo(0, 0);

    path.lineTo(0, size.height);

   
    path.lineTo(size.width / 2 - 30, size.height);

   
    path.cubicTo(
      size.width / 2 - 15,
      size.height,
      size.width / 2 - 15,
      size.height - 20,
      size.width / 2,
      size.height - 20,
    );

    // Right curve
    path.cubicTo(
      size.width / 2 + 15,
      size.height - 20,
      size.width / 2 + 15,
      size.height,
      size.width / 2 + 30,
      size.height,
    );

    // Bottom Right
    path.lineTo(size.width, size.height);

    // Top Right
    path.lineTo(size.width, 0);

    path.close();

    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;

  
}