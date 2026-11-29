import 'package:flutter/material.dart';
import 'room_type.dart';

class RoomListPage extends StatefulWidget {
  final RoomPreference preferred;
  final int guests;
  final String checkIn;

  const RoomListPage({
    super.key,
    required this.preferred,
    required this.guests,
    required this.checkIn,
  });

  @override
  State<RoomListPage> createState() => _RoomListPageState();
}

class _RoomListPageState extends State<RoomListPage> {
  static const olive = Color(0xFF69734D);
  static const darkOlive = Color(0xFF454A30);
  static const cream = Color(0xFFE8E5D9);

  late final List<RoomType> _rooms;

  @override
  void initState() {
    super.initState();

    _rooms = [
      RoomType(
        preference: RoomPreference.single,
        name: 'Single Room',
        description:
            'A cosy retreat for solo travellers. '
            'One comfortable single bed with a peaceful atmosphere.',
        imageUrl:
            'https://images.unsplash.com/photo-1611892440504-42a792e24d32?w=800',
        price: 120,
        isExpanded: widget.preferred == RoomPreference.single,
      ),
      RoomType(
        preference: RoomPreference.double,
        name: 'Double Room',
        description:
            'Two guests, one comfortable double bed. '
            'Enjoy a spacious room with elegant interiors.',
        imageUrl:
            'https://images.unsplash.com/photo-1616594039964-ae9021a400a0?w=800',
        price: 180,
        isExpanded: widget.preferred == RoomPreference.double,
      ),
      RoomType(
        preference: RoomPreference.family,
        name: 'Family Room',
        description:
            'Four guests, two beds and a spacious living area. '
            'Perfect for a relaxing family getaway.',
        imageUrl:
            'https://images.unsplash.com/photo-1616486338812-3dadae4b4ace?w=800',
        price: 260,
        isExpanded: widget.preferred == RoomPreference.family,
      ),
    ];
  }

  Widget _buildRoomImage(String imageUrl) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(18),
      child: Image.network(
        imageUrl,
        height: 165,
        width: double.infinity,
        fit: BoxFit.cover,
        errorBuilder: (_, _, _) {
          return Container(
            height: 165,
            color: olive.withValues(alpha: 0.12),
            child: const Icon(
              Icons.hotel,
              size: 55,
              color: darkOlive,
            ),
          );
        },
      ),
    );
  }

  Widget _buildRoomList() {
    return ExpansionPanelList(
      elevation: 0,
      expandedHeaderPadding: EdgeInsets.zero,
      expansionCallback: (index, isExpanded) {
        setState(() {
          _rooms[index].isExpanded = !isExpanded;
        });
      },
      children: _rooms.map((room) {
        return ExpansionPanel(
          canTapOnHeader: true,
          isExpanded: room.isExpanded,
          backgroundColor: cream.withValues(alpha: 0.96),
          headerBuilder: (context, isExpanded) {
            return ListTile(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 8,
              ),
              leading: CircleAvatar(
                backgroundColor: olive.withValues(alpha: 0.15),
                child: const Icon(
                  Icons.bed_outlined,
                  color: darkOlive,
                ),
              ),
              title: Text(
                room.name,
                style: const TextStyle(
                  fontWeight: FontWeight.w700,
                  color: darkOlive,
                ),
              ),
              subtitle: Text(
                'RM ${room.price} / night',
                style: const TextStyle(
                  color: olive,
                  fontWeight: FontWeight.w600,
                ),
              ),
            );
          },
          body: Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildRoomImage(room.imageUrl),

                const SizedBox(height: 14),

                Text(
                  room.description,
                  style: const TextStyle(
                    color: Color(0xFF6E6B5E),
                    height: 1.5,
                    fontSize: 13,
                  ),
                ),

                const SizedBox(height: 14),

                Row(
                  children: [
                    const Icon(
                      Icons.people_outline,
                      size: 18,
                      color: olive,
                    ),
                    const SizedBox(width: 5),
                    Text(
                      room.preference == RoomPreference.family
                          ? 'Up to 4 guests'
                          : room.preference == RoomPreference.double
                              ? 'Up to 2 guests'
                              : '1 guest',
                      style: const TextStyle(
                        color: darkOlive,
                        fontSize: 12,
                      ),
                    ),
                    const Spacer(),
                    const Icon(
                      Icons.wifi,
                      size: 18,
                      color: olive,
                    ),
                    const SizedBox(width: 5),
                    const Text(
                      'Free Wi-Fi',
                      style: TextStyle(
                        color: darkOlive,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 16),

                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('${room.name} selected!'),
                          backgroundColor: darkOlive,
                        ),
                      );
                    },
                    style: FilledButton.styleFrom(
                      backgroundColor: darkOlive,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                        vertical: 14,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    child: const Text('Select this room'),
                  ),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: darkOlive,
      body: Stack(
        children: [
          // FULL-SCREEN HOTEL BACKGROUND
          Positioned.fill(
            child: Image.network(
              'https://images.unsplash.com/photo-1611892440504-42a792e24d32?w=1600',
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) {
                return Container(color: darkOlive);
              },
            ),
          ),

          // DARK OVERLAY FOR READABILITY
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withValues(alpha: 0.45),
                    Colors.black.withValues(alpha: 0.30),
                    Colors.black.withValues(alpha: 0.58),
                  ],
                ),
              ),
            ),
          ),

          // MAIN CONTENT
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 30),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // NAVIGATION AND BRANDING
                  Row(
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.15),
                          shape: BoxShape.circle,
                        ),
                        child: IconButton(
                          onPressed: () => Navigator.pop(context),
                          icon: const Icon(
                            Icons.arrow_back,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      const Spacer(),
                      const Text(
                        'EDEN',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          letterSpacing: 4,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const Spacer(),
                      const SizedBox(width: 48),
                    ],
                  ),

                  const SizedBox(height: 38),

                  // PAGE HEADING
                  const Text(
                    'YOUR RESERVATION',
                    style: TextStyle(
                      color: Color(0xFFE8E5D9),
                      letterSpacing: 3,
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                    ),
                  ),

                  const SizedBox(height: 8),

                  const Text(
                    'Choose Your Room',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 30,
                      fontWeight: FontWeight.w700,
                    ),
                  ),

                  const SizedBox(height: 6),

                  const Text(
                    'Find the perfect space for your escape.',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 13,
                    ),
                  ),

                  const SizedBox(height: 24),

                  // BOOKING SUMMARY CARD
                  Container(
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: darkOlive.withValues(alpha: 0.88),
                      borderRadius: BorderRadius.circular(22),
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.18),
                      ),
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.calendar_month,
                          color: cream,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'CHECK-IN',
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 10,
                                  letterSpacing: 1.5,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                widget.checkIn,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const Icon(
                          Icons.people_outline,
                          color: cream,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          '${widget.guests} guests',
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 30),

                  // ROOM SECTION HEADING
                  const Text(
                    'AVAILABLE ACCOMMODATIONS',
                    style: TextStyle(
                      color: cream,
                      letterSpacing: 2,
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                    ),
                  ),

                  const SizedBox(height: 12),

                  // TRANSLUCENT ROOM CARDS
                  Container(
                    decoration: BoxDecoration(
                      color: cream.withValues(alpha: 0.93),
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.18),
                          blurRadius: 24,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(24),
                      child: _buildRoomList(),
                    ),
                  ),

                  const SizedBox(height: 28),

                  // FOOTER
                  const Center(
                    child: Text(
                      'EDEN HOTEL  •  A LITTLE ESCAPE, A LOT OF COMFORT.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 9,
                        letterSpacing: 1.5,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}