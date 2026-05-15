import 'package:flutter/material.dart';

class OrderCard extends StatelessWidget{
  const OrderCard({super.key});
  @override
  Widget build(BuildContext context) {

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 8,
      ),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),

        border: Border.all(
          color: Colors.grey.shade300
        )
      ),
      child: Column(
        children: [

          Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            infoColumn("Order Id", "10098"),

          divider(),

          infoColumn("Room", "A-101"),

          divider(),

          infoColumn("Order Status", "Preaparing"),

          divider(),

          infoColumn("Timer", "29.38"),

        ],
      ),

       SizedBox(height: 10),

      // TAble Header

      Row(
        children: [
           Expanded(
             flex: 3,
               child: Text(
                 "Item Name",
                 style: TextStyle(
                   fontSize: 12,
                   color: Colors.grey,
                 ),
               )
           ),

          Expanded(
              flex: 2,
              child: Text(
                "Quantity",
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey,
                ),
              )
          ),
          Expanded(
              flex: 2,
              child: Text(
                "Assigned",
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey,
                ),
              )
          ),
          Expanded(
              flex: 2,
              child: Text(
                "Status",
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey,
                ),
              )
          ),

        ],
      ),

      const SizedBox(height: 12),

      orderItemRow(
        assigned: "Rahul K.",
        actionText: "Cancel",
      ),
       const SizedBox(height: 10),

          orderItemRow(
            assigned: "Rahul K.",
            actionText: "Cancel",
          ),

      const SizedBox(height: 10),

          orderItemRow(
            assigned: "Assign",
            actionText: "Prepared",
            assignGreen: true
          ),


      const SizedBox(height: 10),

      Divider(
        color: Colors.grey.shade300,
      ),

      const SizedBox(height: 6),

      Align(
        alignment: Alignment.centerRight,

        child: OutlinedButton(
            onPressed: (){},
            style: OutlinedButton.styleFrom(
              side: BorderSide(
                color: Colors.red.shade300
              )
            ),
            child: const Text(
              "Cancel All",
              style: TextStyle(
                color: Colors.red
              ),
            )
        ),
      ),
        ],
      ),
    );
  }

  Widget infoColumn(String title, String value){

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        Text(
          title,
          style: const TextStyle(
            fontSize: 11,
            color: Colors.grey
          ),
        ),

        const SizedBox(height: 4),

        Text(
          value,
          style: const TextStyle(
            fontSize: 14,
              fontWeight: FontWeight.w600
          ),
        ),
      ],
    );
  }

  Widget divider(){

    return Container(
      width: 1,
      height: 34,
      color: Colors.grey.shade300,
    );
  }

  Widget orderItemRow({
    required String assigned,
    required String actionText,
    bool assignGreen = false,
}){

    return Row(
      children: [

        const Expanded(
          flex: 3,
            child: Text(
              "Butter\nChicken",
              style: TextStyle(
                fontSize: 13,
              ),
            )
        ),

        const Expanded(
            flex: 3,
            child: Text(
              "2 x 500g",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700
              ),
            )
        ),
        Expanded(
          flex: 2,
            
            child: Text(
              assigned,
              style: TextStyle(
                fontSize: 13,
                color: assignGreen
                  ? Colors.green
                    : Colors.black87,

                decoration: assignGreen
                  ? TextDecoration.underline
                   : TextDecoration.none,
              ),
            )
        ),

        SizedBox(
          width: 72,

          child: actionText == "Prepared"

              ? const Text(
            "Prepared",
            style: TextStyle(
              fontSize: 13,
            ),
          )

              : OutlinedButton(
            onPressed: () {},

            style: OutlinedButton.styleFrom(
              fixedSize: const Size(72, 30),

              padding: EdgeInsets.zero,

              side: BorderSide(
                color: Colors.red.shade300,
              ),
            ),

            child: Text(
              actionText,

              style: const TextStyle(
                fontSize: 11,
                color: Colors.red,
              ),
            ),
          ),
        ),

      ],
    );
  }
}