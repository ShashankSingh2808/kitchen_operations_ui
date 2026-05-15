import 'package:flutter/material.dart';

import '../widgets/custom_header.dart';
import '../widgets/custom_tabs.dart';

class ShelfLifeScreen extends StatelessWidget {
  const ShelfLifeScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: const Color(0xFFF7F7F7),

      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            const CustomHeader(),

            const SizedBox(height: 10),

            const CustomTabs(
              selectedIndex: 2,
            ),

            const SizedBox(height: 20),

            Expanded(
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,

                child: SingleChildScrollView(

                  child: Padding(
                    padding: const EdgeInsets.all(16),

                    child: Column(
                      children: [

                        tableHeader(),

                        tableRow(
                          itemName: "Tomato",
                          itemType: "Vegetables",
                          preservation: "Refrigerator",
                          location: "Location 1",
                          totalQty: "8 kg",
                          shelfLife: "2 Days",
                          availableQty: "2 kg",
                        ),

                        tableRow(
                          itemName: "Cheese",
                          itemType: "Dairy",
                          preservation: "Deep Freeze",
                          location: "Location 2",
                          totalQty: "5 kg",
                          shelfLife: "3 Days",
                          availableQty: "3 kg",
                        ),

                        tableRow(
                          itemName: "Rice",
                          itemType: "Grocery",
                          preservation: "Dry",
                          location: "Location 1",
                          totalQty: "20 kg",
                          shelfLife: "5 Days",
                          availableQty: "5 kg",
                        ),

                        tableRow(
                          itemName: "Tomato",
                          itemType: "Vegetables",
                          preservation: "Refrigerator",
                          location: "Location 2",
                          totalQty: "8 kg",
                          shelfLife: "6 Days",
                          availableQty: "7 kg",
                        ),

                        tableRow(
                          itemName: "Tomato",
                          itemType: "Vegetables",
                          preservation: "Refrigerator",
                          location: "Location 1",
                          totalQty: "8 kg",
                          shelfLife: "2 Days",
                          availableQty: "4 kg",
                        ),

                        tableRow(
                          itemName: "Tomato",
                          itemType: "Vegetables",
                          preservation: "Refrigerator",
                          location: "Location 2",
                          totalQty: "8 kg",
                          shelfLife: "2 Days",
                          availableQty: "7 kg",
                        ),

                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),

      // Bottom Navigation Bar
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 3,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.black87,
        unselectedItemColor: Colors.grey,

        selectedFontSize: 12,
        unselectedFontSize: 11,

        items: [

          BottomNavigationBarItem(
              icon: Image.asset(
                "assets/icons/Dashboard.png",
                width: 24,
                height: 24,
              ),
              label: "Dashboard"
          ),
          BottomNavigationBarItem(
              icon: Image.asset(
                  "assets/icons/Layer_1.png"
              ),
              label: "Take Order"
          ),

          BottomNavigationBarItem(
            icon: Image.asset(
                "assets/icons/Group.png"
            ),
            label: "Prepare Order",
          ),
          BottomNavigationBarItem(
              icon: Image.asset(
                  "assets/icons/Vector.png"
              ),
              label: "Kitchen Operation"
          )


        ],
      ),

    );
  }

  Widget tableHeader() {

    return Container(
      padding: const EdgeInsets.symmetric(
        vertical: 14,
        horizontal: 10,
      ),

      decoration: BoxDecoration(
        color: Colors.white,

        border: Border(
          bottom: BorderSide(
            color: Colors.grey.shade300,
          ),
        ),
      ),

      child: Row(
        children: [

          headerCell("Item ID", 80),

          headerCell("Item Name", 120),

          headerCell("Item Type", 120),

          headerCell("Preservation Method", 170),

          headerCell("Storage Location", 140),

          headerCell("Total Available\nQuantity", 150),

          headerCell("Days Left\nTo Shelf Life", 140),

          headerCell("Available", 100),

          headerCell("Action", 320),

        ],
      ),
    );
  }

  Widget tableRow({
    required String itemName,
    required String itemType,
    required String preservation,
    required String location,
    required String totalQty,
    required String shelfLife,
    required String availableQty,
  }) {

    return Container(
      padding: const EdgeInsets.symmetric(
        vertical: 14,
        horizontal: 10,
      ),

      decoration: BoxDecoration(
        color: Colors.white,

        border: Border(
          bottom: BorderSide(
            color: Colors.grey.shade200,
          ),
        ),
      ),

      child: Row(
        children: [

          dataCell("IN01", 80),

          dataCell(itemName, 120),

          dataCell(itemType, 120),

          dataCell(preservation, 170),

          dataCell(location, 140),

          dataCell(totalQty, 150),

          warningCell(shelfLife, 140),

          dataCell(availableQty, 100),

          SizedBox(
            width: 320,

            child: Row(
              children: [

                ElevatedButton(
                  onPressed: () {},

                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black87,
                    minimumSize: const Size(130, 32),
                  ),

                  child: const Text(
                    "Set Discount Offer",

                    style: TextStyle(
                      fontSize: 10,
                      color: Colors.white,
                    ),
                  ),
                ),

                const SizedBox(width: 12),

                OutlinedButton(
                  onPressed: () {},

                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size(160, 32),
                  ),

                  child: const Text(
                    "Remove From Watchlist",

                    style: TextStyle(
                      fontSize: 10,
                    ),
                  ),
                ),

              ],
            ),
          ),

        ],
      ),
    );
  }

  Widget headerCell(String text, double width) {

    return SizedBox(
      width: width,

      child: Text(
        text,

        style: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: Colors.black87,
        ),
      ),
    );
  }

  Widget dataCell(String text, double width) {

    return SizedBox(
      width: width,

      child: Text(
        text,

        style: const TextStyle(
          fontSize: 12,
        ),
      ),
    );
  }

  Widget warningCell(String text, double width) {

    return SizedBox(
      width: width,

      child: Text(
        text,

        style: const TextStyle(
          fontSize: 12,
          color: Colors.red,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}