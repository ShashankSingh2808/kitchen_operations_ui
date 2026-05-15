import 'package:flutter/material.dart';

import '../widgets/custom_header.dart';
import '../widgets/custom_tabs.dart';

class ScheduleScreen extends StatelessWidget {
  ScheduleScreen({super.key});

  final List<String> timeSlots = [
    '6am',
    '7am',
    '8am',
    '9am',
    '10am',
    '11am',
    '12pm',
    '1pm',
    '2pm',
    '3pm',
    '4pm',
    '5pm',
    '6pm',
    '7pm',
    '8pm',
    '9pm',
    '10pm',
  ];

  final double labelWidth = 88;
  final double cellWidth = 72;

  @override
  Widget build(BuildContext context) {

    final double timelineWidth = timeSlots.length * cellWidth;

    return Scaffold(
      backgroundColor: const Color(0xFFF7F7F7),

      body: SafeArea(
        child: Column(
          children: [

            const CustomHeader(),

            const SizedBox(height: 10),

            const CustomTabs(
              selectedIndex: 0,
            ),

            const SizedBox(height: 14),

            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [

                    Container(
                      margin: const EdgeInsets.symmetric(horizontal: 16),

                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: Colors.grey.shade300,
                        ),
                      ),

                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,

                        child: SizedBox(
                          width: labelWidth + timelineWidth,

                          child: Column(
                            children: [

                              SizedBox(
                                height: 44,

                                child: Row(
                                  children: [

                                    SizedBox(
                                      width: labelWidth,
                                    ),

                                    ...timeSlots.asMap().entries.map(
                                          (entry) {

                                        final int index = entry.key;

                                        return Container(
                                          width: cellWidth,
                                          alignment: Alignment.center,

                                          decoration: BoxDecoration(
                                            border: Border(
                                              left: BorderSide(
                                                color: Colors.grey.shade300,
                                              ),
                                            ),
                                          ),

                                          child: index == 0
                                              ? Container(
                                            width: 44,
                                            height: 28,

                                            decoration: BoxDecoration(
                                              color: Colors.black87,
                                              borderRadius: BorderRadius.circular(4),
                                            ),

                                            alignment: Alignment.center,

                                            child: const Text(
                                              "06:43\nAM",
                                              textAlign: TextAlign.center,

                                              style: TextStyle(
                                                color: Colors.white,
                                                fontSize: 8,
                                                fontWeight: FontWeight.w600,
                                                height: 1.2,
                                              ),
                                            ),
                                          )
                                              : Text(
                                            entry.value,

                                            style: const TextStyle(
                                              fontSize: 11,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                        );
                                      },
                                    ),
                                  ],
                                ),
                              ),

                              Divider(
                                height: 1,
                                color: Colors.grey.shade300,
                              ),

                              scheduleRow(
                                timelineWidth: timelineWidth,
                                title: "Guest\nBuffet",
                                subTitle: "Guest List",

                                sections: [

                                  ScheduleSection(
                                    title: "Break Fast",
                                    startIndex: 1,
                                    span: 4,

                                    cards: [
                                      ScheduleCardData(
                                        title: "Preparation Time",
                                        time: "6:00 AM - 8:30 AM",
                                        action: "Menu",
                                      ),

                                      ScheduleCardData(
                                        title: "Serve Time",
                                        time: "8:30 AM - 11:00 AM",
                                        action: "Live Counter",
                                      ),
                                    ],
                                  ),

                                  ScheduleSection(
                                    title: "Lunch",
                                    startIndex: 5,
                                    span: 4,

                                    cards: [
                                      ScheduleCardData(
                                        title: "Preparation Time",
                                        time: "11:00 AM - 12:30 PM",
                                        action: "Menu",
                                      ),

                                      ScheduleCardData(
                                        title: "Serve Time",
                                        time: "12:30 PM - 03:00 PM",
                                        action: "Live Counter",
                                      ),
                                    ],
                                  ),

                                  ScheduleSection(
                                    title: "Dinner",
                                    startIndex: 10,
                                    span: 4,

                                    cards: [
                                      ScheduleCardData(
                                        title: "Preparation Time",
                                        time: "05:00 PM - 07:30 PM",
                                        action: "Menu",
                                      ),

                                      ScheduleCardData(
                                        title: "Serve Time",
                                        time: "07:30 PM - 10:00 PM",
                                        action: "Live Counter",
                                      ),
                                    ],
                                  ),
                                ],
                              ),

                              Divider(
                                height: 1,
                                color: Colors.grey.shade300,
                              ),

                              scheduleRow(
                                timelineWidth: timelineWidth,
                                title: "Event\nBuffet",
                                subTitle: "Details",

                                sections: [

                                  ScheduleSection(
                                    title: "N/A",
                                    startIndex: 1,
                                    span: 2,
                                    isEmpty: true,
                                  ),

                                  ScheduleSection(
                                    title: "Lunch",
                                    startIndex: 5,
                                    span: 4,

                                    cards: [
                                      ScheduleCardData(
                                        title: "Event Name 1",
                                        subtitle: "Preparation Time",
                                        time: "10:00 AM - 12:00 PM",
                                        action: "Menu",
                                      ),

                                      ScheduleCardData(
                                        title: "Event Name 1",
                                        subtitle: "Serve Time",
                                        time: "12:00 PM - 02:30 PM",
                                        action: "Live Counter",
                                      ),
                                    ],
                                  ),

                                  ScheduleSection(
                                    title: "Dinner",
                                    startIndex: 10,
                                    span: 4,

                                    cards: [
                                      ScheduleCardData(
                                        title: "Event Name 2",
                                        subtitle: "Preparation Time",
                                        time: "05:00 PM - 07:00 PM",
                                        action: "Menu",
                                      ),

                                      ScheduleCardData(
                                        title: "Event Name 2",
                                        subtitle: "Serve Time",
                                        time: "07:00 PM - 09:30 PM",
                                        action: "Live Counter",
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 18),

                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),

                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,

                        child: SizedBox(
                          width: labelWidth + timelineWidth,

                          child: Column(
                            children: [

                              shiftBar(
                                left: cellWidth * 0.5,
                                width: cellWidth * 4.5,
                                yellow: false,
                              ),

                              const SizedBox(height: 8),

                              shiftBar(
                                left: cellWidth * 2,
                                width: cellWidth * 4,
                                yellow: true,
                              ),

                              const SizedBox(height: 8),

                              shiftBar(
                                left: cellWidth * 4.5,
                                width: cellWidth * 4.5,
                                yellow: false,
                              ),

                              const SizedBox(height: 8),

                              shiftBar(
                                left: cellWidth * 6.5,
                                width: cellWidth * 5,
                                yellow: false,
                              ),

                              const SizedBox(height: 8),

                              shiftBar(
                                left: cellWidth * 0.5,
                                width: cellWidth * 4.5,
                                yellow: false,
                              ),

                              const SizedBox(height: 8),

                              shiftBar(
                                left: cellWidth * 2,
                                width: cellWidth * 4,
                                yellow: true,
                              ),

                              const SizedBox(height: 8),

                              shiftBar(
                                left: cellWidth * 4.5,
                                width: cellWidth * 4.5,
                                yellow: false,
                              ),

                              const SizedBox(height: 8),

                              shiftBar(
                                left: cellWidth * 6.5,
                                width: cellWidth * 5,
                                yellow: false,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 3,
        type: BottomNavigationBarType.fixed,

        selectedItemColor: Colors.black87,
        unselectedItemColor: Colors.grey,

        selectedFontSize: 11,
        unselectedFontSize: 10,

        items: [

          BottomNavigationBarItem(
            icon: Image.asset(
              "assets/icons/Dashboard.png",
              width: 22,
              height: 22,
            ),
            label: "Dashboard",
          ),

          BottomNavigationBarItem(
            icon: Image.asset(
              "assets/icons/Layer_1.png",
              width: 22,
              height: 22,
            ),
            label: "Take Orders",
          ),

          BottomNavigationBarItem(
            icon: Image.asset(
              "assets/icons/Group.png",
              width: 22,
              height: 22,
            ),
            label: "Prepare Order",
          ),

          BottomNavigationBarItem(
            icon: Image.asset(
              "assets/icons/Vector.png",
              width: 22,
              height: 22,
            ),
            label: "Kitchen Operation",
          ),
        ],
      ),
    );
  }

  Widget scheduleRow({
    required double timelineWidth,
    required String title,
    required String subTitle,
    required List<ScheduleSection> sections,
  }) {

    return SizedBox(
      height: 122,

      child: Row(
        children: [

          Container(
            width: labelWidth,

            padding: const EdgeInsets.only(
              left: 8,
              top: 12,
            ),

            decoration: BoxDecoration(
              border: Border(
                right: BorderSide(
                  color: Colors.grey.shade300,
                ),
              ),
            ),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Text(
                  title,

                  style: const TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w500,
                    height: 1.2,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  subTitle,

                  style: const TextStyle(
                    fontSize: 7,
                    color: Color(0xFF009688),
                    decoration: TextDecoration.underline,
                  ),
                ),
              ],
            ),
          ),

          SizedBox(
            width: timelineWidth,

            child: Row(
              children: List.generate(
                timeSlots.length,
                    (index) {

                  final section = sections.where(
                        (item) => item.startIndex == index,
                  ).toList();

                  if (section.isNotEmpty) {

                    final item = section.first;

                    return buildSection(item);
                  }

                  final alreadyCovered = sections.any(
                        (item) =>
                    index > item.startIndex &&
                        index < item.startIndex + item.span,
                  );

                  if (alreadyCovered) {
                    return const SizedBox.shrink();
                  }

                  return emptyCell();
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildSection(ScheduleSection section) {

    return Container(
      width: cellWidth * section.span,
      height: 122,

      decoration: BoxDecoration(
        border: Border(
          right: BorderSide(
            color: Colors.grey.shade300,
          ),
        ),
      ),

      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 6,
          vertical: 8,
        ),

        child: section.isEmpty
            ? const Center(
          child: Text(
            "N/A",

            style: TextStyle(
              fontSize: 10,
              color: Colors.black54,
            ),
          ),
        )
            : Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Text(
              section.title,

              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
              ),
            ),

            const SizedBox(height: 10),

            Expanded(
              child: Row(
                children: section.cards.map((card) {

                  return Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(right: 4),

                      child: sectionCard(card),
                    ),
                  );
                }).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget sectionCard(ScheduleCardData data) {

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 4),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [

          Text(
            data.title,
            textAlign: TextAlign.center,

            style: const TextStyle(
              fontSize: 7,
              fontWeight: FontWeight.w600,
              height: 1.2,
            ),
          ),

          if (data.subtitle != null) ...[
            const SizedBox(height: 2),

            Text(
              data.subtitle!,
              textAlign: TextAlign.center,

              style: const TextStyle(
                fontSize: 6,
                color: Colors.black54,
              ),
            ),
          ],

          const SizedBox(height: 2),

          Text(
            data.time,
            textAlign: TextAlign.center,

            style: const TextStyle(
              fontSize: 6,
              color: Colors.black54,
              height: 1.2,
            ),
          ),

          const SizedBox(height: 4),

          Text(
            data.action,
            textAlign: TextAlign.center,

            style: const TextStyle(
              fontSize: 7,
              color: Color(0xFF009688),
              decoration: TextDecoration.underline,
            ),
          ),
        ],
      ),
    );
  }

  Widget emptyCell() {

    return Container(
      width: cellWidth,
      height: 122,

      decoration: BoxDecoration(
        border: Border(
          right: BorderSide(
            color: Colors.grey.shade300,
          ),
        ),
      ),
    );
  }

  Widget shiftBar({
    required double left,
    required double width,
    required bool yellow,
  }) {

    final Color bgColor =
    yellow
        ? const Color(0xFFFFF7D6)
        : const Color(0xFFDDF5EA);

    final Color textColor =
    yellow
        ? const Color(0xFFB89C00)
        : const Color(0xFF009966);

    return Align(
      alignment: Alignment.centerLeft,

      child: Padding(
        padding: EdgeInsets.only(left: labelWidth + left),

        child: Container(
          width: width,
          height: 30,

          padding: const EdgeInsets.symmetric(horizontal: 10),

          decoration: BoxDecoration(
            color: bgColor,
            borderRadius: BorderRadius.circular(4),
          ),

          child: Row(
            children: [

              Expanded(
                child: Text(
                  "3:45/8hour",
                  overflow: TextOverflow.ellipsis,

                  style: TextStyle(
                    fontSize: 8,
                    color: textColor,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),

              Expanded(
                child: Text(
                  "Rajeev Singh",
                  overflow: TextOverflow.ellipsis,

                  style: TextStyle(
                    fontSize: 8,
                    color: textColor,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),

              Container(
                width: 1,
                height: 14,
                color: textColor,
              ),

              const SizedBox(width: 6),

              Expanded(
                child: Text(
                  "Head Chef",
                  overflow: TextOverflow.ellipsis,

                  style: TextStyle(
                    fontSize: 8,
                    color: textColor,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ScheduleSection {

  final String title;
  final int startIndex;
  final int span;
  final bool isEmpty;
  final List<ScheduleCardData> cards;

  ScheduleSection({
    required this.title,
    required this.startIndex,
    required this.span,
    this.isEmpty = false,
    this.cards = const [],
  });
}

class ScheduleCardData {

  final String title;
  final String? subtitle;
  final String time;
  final String action;

  ScheduleCardData({
    required this.title,
    this.subtitle,
    required this.time,
    required this.action,
  });
}