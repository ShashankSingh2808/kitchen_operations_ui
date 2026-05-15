
import 'package:flutter/material.dart';

import '../widgets/custom_header.dart';
import '../widgets/custom_tabs.dart';
import '../widgets/order_card.dart';
import '../widgets/inventory_card.dart';

class LiveOrdersScreen extends StatelessWidget{
  const LiveOrdersScreen({super.key});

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
              const  CustomTabs(
                selectedIndex: 1,
              ),
              const SizedBox(height: 20),

              Padding(padding:
              const EdgeInsets.symmetric(horizontal: 40),

                child: Row(
                  children: [
                    Column(
                      children: [

                        Text(
                          "Running Orders",
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 16,
                            color: Colors.black87
                          ),
                        ),
                        const SizedBox(height: 6),

                        Container(
                          width: 120,
                          height: 3,
                          color: Colors.black87,
                        )
                      ],
                    ),

                    const SizedBox(width: 24),

                    Text(
                      "Ala Carte Menu",
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey,
                        fontWeight: FontWeight.w500

                      ),
                    )
                  ],
                ),
              ),
              const SizedBox(height: 20),

              Expanded(
                  child: ListView(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    children: [
                      const OrderCard(),

                      const SizedBox(height: 20),

                      const OrderCard(),

                      const SizedBox(height: 20),

                      const InventoryCard(
                        isAvailable: true,
                      ),


                      const SizedBox(height: 24),

                      const InventoryCard(
                        isRequired: true,
                      ),


                      const SizedBox(height: 100),

                    ],
                  )
              ),
            ],
          )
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



}