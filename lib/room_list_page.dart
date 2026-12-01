
import 'package:flutter/material.dart';

class RoomListPage extends StatefulWidget {
  const RoomListPage({super.key});

  @override
  State<RoomListPage> createState() => _RoomListPageState();
}

class _RoomListPageState extends State<RoomListPage> {

  // Slider
  double maxPrice = 800;

  // Radio Button
  String roomType = 'All Rooms';

  // Checkbox
  Map<String, bool> facilities = {
    'Wi-Fi': false,
    'Breakfast': false,
    'Parking': false,
    'Swimming Pool': false,
  };

  // Expansion Panel
  List<bool> expanded = [false, false, false];

  final Color green = const Color(0xFF173D35);

  // Sample Room Data
  final List<Map<String, dynamic>> rooms = [
    {
      'name': 'Deluxe Room',
      'price': 250,
      'type': 'Deluxe',
      'description': 'A comfortable room with a queen-size bed.',
      'image':
      'https://images.unsplash.com/photo-1618773928121-c32242e63f39?w=800',
      'facilities': ['Wi-Fi', 'Parking'],
    },
    {
      'name': 'Executive Room',
      'price': 450,
      'type': 'Executive',
      'description': 'A spacious room with elegant interiors and a king-size bed.',
      'image':
      'https://images.unsplash.com/photo-1566665797739-1674de7a421a?w=800',
      'facilities': ['Wi-Fi', 'Breakfast', 'Parking'],
    },
    {
      'name': 'Luxury Suite',
      'price': 750,
      'type': 'Suite',
      'description': 'Enjoy a premium suite with luxurious amenities.',
      'image':
      'https://images.unsplash.com/photo-1582719478250-5f0c2db5e5c9?w=800',
      'facilities': [
        'Wi-Fi',
        'Breakfast',
        'Parking',
        'Swimming Pool',
      ],
    },
  ];

  @override
  Widget build(BuildContext context) {

    // Filter rooms
    final filteredRooms = rooms.where((room) {
      final matchesPrice = room['price'] <= maxPrice;

      final matchesType =
          roomType == 'All Rooms' || room['type'] == roomType;

      final matchesFacilities = facilities.entries
          .where((item) => item.value)
          .every((item) =>
          (room['facilities'] as List).contains(item.key));

      return matchesPrice &&
          matchesType &&
          matchesFacilities;
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Available Rooms'),
        backgroundColor: green,
        foregroundColor: Colors.white,
      ),

      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [

          Text(
            'Find Your Perfect Room',
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
              color: green,
            ),
          ),

          const SizedBox(height: 8),

          const Text(
            'Customize your stay according to your preferences.',
            style: TextStyle(color: Colors.grey),
          ),

          const SizedBox(height: 20),

          // Filter Section
          Card(
            color: Colors.white,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  Row(
                    children: [
                      Icon(Icons.tune, color: green),
                      const SizedBox(width: 8),
                      Text(
                        'Room Preferences',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: green,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  // SLIDER
                  Text(
                    'Maximum Price: RM ${maxPrice.toInt()} / night',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  Slider(
                    value: maxPrice,
                    min: 100,
                    max: 1000,
                    divisions: 18,
                    activeColor: green,
                    label: 'RM ${maxPrice.toInt()}',
                    onChanged: (double value) {
                      setState(() {
                        maxPrice = value;
                      });
                    },
                  ),

                  const Row(
                    mainAxisAlignment:
                    MainAxisAlignment.spaceBetween,
                    children: [
                      Text('RM 100'),
                      Text('RM 1000'),
                    ],
                  ),

                  const Divider(height: 35),

                  // RADIO BUTTONS
                  Text(
                    'Room Type',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: green,
                    ),
                  ),

                  ...[
                    'All Rooms',
                    'Deluxe',
                    'Executive',
                    'Suite',
                  ].map((type) {
                    return RadioListTile<String>(
                      title: Text(type),
                      value: type,
                      groupValue: roomType,
                      activeColor: green,
                      dense: true,
                      contentPadding: EdgeInsets.zero,
                      onChanged: (String? value) {
                        setState(() {
                          roomType = value!;
                        });
                      },
                    );
                  }),

                  const Divider(height: 25),

                  // CHECKBOXES
                  Text(
                    'Additional Facilities',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: green,
                    ),
                  ),

                  ...facilities.keys.map((facility) {
                    return CheckboxListTile(
                      title: Text(facility),
                      value: facilities[facility],
                      activeColor: green,
                      dense: true,
                      contentPadding: EdgeInsets.zero,
                      controlAffinity:
                      ListTileControlAffinity.leading,
                      onChanged: (bool? value) {
                        setState(() {
                          facilities[facility] = value!;
                        });
                      },
                    );
                  }),

                  const SizedBox(height: 10),

                  // Reset Filter
                  OutlinedButton.icon(
                    onPressed: () {
                      setState(() {
                        maxPrice = 800;
                        roomType = 'All Rooms';

                        facilities.updateAll(
                              (key, value) => false,
                        );
                      });
                    },
                    icon: const Icon(Icons.refresh),
                    label: const Text('Reset Filters'),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 25),

          // Room List Heading
          Text(
            '${filteredRooms.length} Rooms Available',
            style: TextStyle(
              fontSize: 23,
              fontWeight: FontWeight.bold,
              color: green,
            ),
          ),

          const SizedBox(height: 15),

          if (filteredRooms.isEmpty)
            const Padding(
              padding: EdgeInsets.all(30),
              child: Center(
                child: Text(
                  'No rooms match your preferences.',
                ),
              ),
            ),

          // ROOM CARDS
          ...filteredRooms.map((room) {
            final index = rooms.indexOf(room);
            return roomCard(room, index);
          }),
        ],
      ),
    );
  }

  // Room Card Widget
  Widget roomCard(
      Map<String, dynamic> room,
      int index,
      ) {
    return Card(
      color: Colors.white,
      margin: const EdgeInsets.only(bottom: 20),
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          // Room Image
          Image.network(
            room['image'],
            height: 200,
            width: double.infinity,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return Container(
                height: 200,
                color: green,
                child: const Center(
                  child: Icon(
                    Icons.bed,
                    size: 75,
                    color: Colors.white,
                  ),
                ),
              );
            },
          ),

          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Text(
                  room['name'],
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: green,
                  ),
                ),

                const SizedBox(height: 8),

                Text(room['description']),

                const SizedBox(height: 12),

                Text(
                  'RM ${room['price']} / night',
                  style: TextStyle(
                    fontSize: 20,
                    color: green,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 10),

                // EXPANSION PANEL
                ExpansionPanelList(
                  elevation: 0,
                  expansionCallback: (panelIndex, isExpanded) {
                    setState(() {
                      expanded[index] = !expanded[index];
                    });
                  },
                  children: [
                    ExpansionPanel(
                      canTapOnHeader: true,
                      isExpanded: expanded[index],
                      headerBuilder: (context, isExpanded) {
                        return const ListTile(
                          leading: Icon(Icons.info_outline),
                          title: Text('Room Information'),
                        );
                      },
                      body: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment:
                          CrossAxisAlignment.start,
                          children: [

                            Text(
                              'Room Type: ${room['type']}',
                            ),

                            const SizedBox(height: 10),

                            const Text(
                              'Facilities:',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            const SizedBox(height: 8),

                            ...(room['facilities'] as List)
                                .map((facility) {
                              return Padding(
                                padding: const EdgeInsets.only(
                                  bottom: 8,
                                ),
                                child: Row(
                                  children: [
                                    Icon(
                                      Icons.check_circle,
                                      color: green,
                                      size: 18,
                                    ),
                                    const SizedBox(width: 8),
                                    Text(facility.toString()),
                                  ],
                                ),
                              );
                            }),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
