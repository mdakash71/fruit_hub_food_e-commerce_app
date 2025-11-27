import 'package:flutter/material.dart';
import 'package:fruit_hub/screen/order_list.dart';

class HomeScreenOne extends StatefulWidget {
  const HomeScreenOne({super.key});

  @override
  State<HomeScreenOne> createState() => _HomeScreenOneState();
}

class _HomeScreenOneState extends State<HomeScreenOne> {
  final List<String> categories = [
    "Hottest",
    "Popular",
    "New combo",
    "Top",
  ];

  int selectedIndex = 0;

  // Recommended Data
  final List<Map<String, String>> recommended = [
    {
      'title': 'Honey lime combo',
      'price': '2,000',
      'image': 'assets/images/Honey_lime_combo.png'
    },
    {
      'title': 'Berry mango combo',
      'price': '8,000',
      'image': 'assets/images/Berry_mango_combo.png'
    },
  ];

  // Hottest Data
  final List<Map<String, String>> hottest = [
    {
      'title': 'Quinoa fruit salad',
      'price': '10,000',
      'image': 'assets/images/Quinoa_fruit_salad.png'
    },
    {
      'title': 'Tropical fruit salad',
      'price': '2,000',
      'image': 'assets/images/Tropical_fruit_salad.png'
    },
    {
      'title': 'Berry mango combo',
      'price': '8,000',
      'image': 'assets/images/Berry_mango_combo.png'
    },
  ];

  // New Combo
  final List<Map<String, String>> newCombo = [
    {
      'title': 'Orange special salad',
      'price': '6,000',
      'image': 'assets/images/Berry_mango_combo.png'
    },
    {
      'title': 'Melon fresh combo',
      'price': '7,500',
      'image': 'assets/images/Honey_lime_combo.png'
    },
  ];

  // Top
  final List<Map<String, String>> topItems = [
    {
      'title': 'Avocado mix salad',
      'price': '12,000',
      'image': 'assets/images/Quinoa_fruit_salad.png'
    },
    {
      'title': 'Dragon fruit boost',
      'price': '11,500',
      'image': 'assets/images/Berry_mango_combo.png'
    },
  ];

  // Card Widget
  Widget fruitCard(Map<String, String> item) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Align(
              alignment: Alignment.topRight,
              child: Icon(Icons.favorite_border, color: Colors.orange),
            ),
            CircleAvatar(
              radius: 38,
              backgroundImage: AssetImage(item['image']!),
              backgroundColor: Colors.grey.shade200,
            ),
            Text(item['title']!, textAlign: TextAlign.center),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('₦ ${item['price']!}',
                    style: TextStyle(color: Colors.orange.shade700, fontWeight: FontWeight.bold)),
                Container(
                  width: 32,
                  height: 32,
                  decoration: const BoxDecoration(
                      color: Color(0xFFFFF1E6), shape: BoxShape.circle),
                  child: const Icon(Icons.add, color: Colors.orange),
                )
              ],
            )
          ],
        ),
      ),
    );
  }

  List<Map<String, String>> getSelectedList() {
    if (selectedIndex == 0) return hottest;
    if (selectedIndex == 1) return recommended;
    if (selectedIndex == 2) return newCombo;
    return topItems;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 20),

                // Menu
                Row(
                  children: [
                    IconButton(
                      icon: Icon(Icons.menu),
                      onPressed: () {

                      },
                    ),
                    Spacer(),
                    IconButton(
                      icon: Icon(Icons.favorite, color: Color(0XFFFFA451)),
                      onPressed: () {

                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => OrderList()),
                        );
                      },
                    ),
                    SizedBox(width: 16),
                    IconButton(
                      icon: Icon(Icons.shopping_basket, color: Color(0XFFFFA451)),
                      onPressed: () {

                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => OrderList()),
                        );
                      },
                    ),
                  ],
                ),


                const SizedBox(height: 24),
                const Text("Hello Tony, What fruit salad \ncombo do you want today?",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500)),

                const SizedBox(height: 24),
                // Search
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        height: 60,
                        decoration: BoxDecoration(
                            color: const Color(0XFFF3F4F9),
                            borderRadius: BorderRadius.circular(15)),
                        child: const TextField(
                          decoration: InputDecoration(
                              hintText: "Search for fruit salad combos",
                              prefixIcon: Icon(Icons.search_rounded, color: Color(0XFF86869E)),
                              border: InputBorder.none),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    const Icon(Icons.tune, size: 45),
                  ],
                ),

                const SizedBox(height: 35),
                const Text("Recommended Combo",
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.w500)),
                const SizedBox(height: 12),

                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: recommended.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2, mainAxisExtent: 200, crossAxisSpacing: 12, mainAxisSpacing: 12),
                  itemBuilder: (context, index) => fruitCard(recommended[index]),
                ),

                const SizedBox(height: 40),

                // Category Chips
                SizedBox(
                  height: 45,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: categories.length,
                    itemBuilder: (context, index) {
                      final selected = selectedIndex == index;
                      return Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: ChoiceChip(
                          label: Text(categories[index]),
                          selected: selected,
                          showCheckmark: false,
                          selectedColor: Colors.orange.shade100,
                          onSelected: (_) => setState(() => selectedIndex = index),
                        ),
                      );
                    },
                  ),
                ),

                const SizedBox(height: 15),

                // Horizontal Items
                SizedBox(
                  height: 205,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: getSelectedList().length,
                    itemBuilder: (context, index) =>
                        SizedBox(width: 160, child: fruitCard(getSelectedList()[index])),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
