import 'package:flutter/material.dart';

class InventoryCard extends StatelessWidget {

  final bool isAvailable;
  final bool isRequired;

  const InventoryCard({
    super.key,
    this.isAvailable = false,
    this.isRequired = false,
  });

  @override
  Widget build(BuildContext context) {

    return Container(
      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(10),

        border: Border.all(
          color: Colors.grey.shade200,
        ),

        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 4,
            offset: Offset(0, 2),
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [

          const Text(
            "Breakfast Menu & Quantity",

            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
            ),
          ),

          const SizedBox(height: 18),

          Row(
            children: [

              buildTab(
                title: "Prepare",
                isSelected: false,
              ),

              const SizedBox(width: 10),

              buildTab(
                title: "Available",
                isSelected: isAvailable,
              ),

              const SizedBox(width: 10),

              buildTab(
                title: "Required",
                isSelected: isRequired,
              ),

            ],
          ),

          const SizedBox(height: 24),

          Row(
            children: [

              const Expanded(
                flex: 3,
                child: Text(
                  "Item Name",

                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 12,
                  ),
                ),
              ),

              Expanded(
                flex: 2,
                child: Text(
                  isRequired
                      ? "Required\nQuantity"
                      : "Available\nQuantity",

                  style: const TextStyle(
                    color: Colors.grey,
                    fontSize: 12,
                  ),
                ),
              ),

              const Expanded(
                flex: 2,
                child: Text(
                  "Updated by",

                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 12,
                  ),
                ),
              ),

            ],
          ),

          const SizedBox(height: 18),

          inventoryRow(isRequired),

          const SizedBox(height: 16),

          inventoryRow(isRequired),

          const SizedBox(height: 16),

          inventoryRow(isRequired),

          const SizedBox(height: 24),

          Align(
            alignment: Alignment.centerRight,

            child:

            isRequired

                ? ElevatedButton(
              onPressed: () {},

              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.black87,
                fixedSize: const Size(80, 36),
              ),

              child: const Text(
                "Save",

                style: TextStyle(
                  color: Colors.white,
                ),
              ),
            )

                : OutlinedButton(
              onPressed: () {},

              child: const Text("Edit"),
            ),
          ),

        ],
      ),
    );
  }

  Widget buildTab({
    required String title,
    required bool isSelected,
  }) {

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 6,
      ),

      decoration: BoxDecoration(
        color:
        isSelected
            ? Colors.black87
            : Colors.grey.shade200,

        borderRadius: BorderRadius.circular(20),
      ),

      child: Text(
        title,

        style: TextStyle(
          color:
          isSelected
              ? Colors.white
              : Colors.black87,

          fontSize: 12,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  Widget inventoryRow(bool isRequired) {

    return Row(
      children: [

        const Expanded(
          flex: 3,
          child: Text(
            "Beef Steak",

            style: TextStyle(
              fontSize: 14,
            ),
          ),
        ),

        Expanded(
          flex: 2,

          child:

          isRequired

              ? Row(
            children: [

              Container(
                width: 40,
                height: 24,

                alignment: Alignment.center,

                decoration: BoxDecoration(
                  border: Border.all(
                    color: Colors.grey.shade400,
                  ),
                ),

                child: const Text(
                  "50",
                  style: TextStyle(fontSize: 12),
                ),
              ),

              Container(
                width: 40,
                height: 24,

                alignment: Alignment.center,

                decoration: BoxDecoration(
                  border: Border.all(
                    color: Colors.grey.shade400,
                  ),
                ),

                child: const Text(
                  "kg",
                  style: TextStyle(fontSize: 10),
                ),
              ),

            ],
          )

              : const Text(
            "100kg",

            style: TextStyle(
              fontSize: 14,
            ),
          ),
        ),

        Expanded(
          flex: 2,

          child: Text(
            "Rahul K.",

            style: TextStyle(
              fontSize: 13,
              color: Colors.green.shade700,
            ),
          ),
        ),

      ],
    );
  }
}