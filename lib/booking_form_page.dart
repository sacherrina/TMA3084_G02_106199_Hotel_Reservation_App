import 'package:flutter/material.dart';

import 'validators.dart';
import 'room_type.dart';
import 'room_list_page.dart';

class BookingFormPage extends StatefulWidget {
  const BookingFormPage({super.key});

  @override
  State<BookingFormPage> createState() => _BookingFormPageState();
}

class _BookingFormPageState extends State<BookingFormPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();

  DateTime? _checkIn;
  double _guests = 2;
  RoomPreference _room = RoomPreference.double;

  bool _breakfast = false;
  bool _accepted = false;

  String? _dateError;
  String? _policyError;

  static const olive = Color(0xFF69734D);
  static const darkOlive = Color(0xFF454A30);
  static const cream = Color(0xFFE8E5D9);

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();

    final picked = await showDatePicker(
      context: context,
      initialDate: _checkIn ?? now,
      firstDate: DateTime(now.year, now.month, now.day),
      lastDate: now.add(const Duration(days: 365)),
    );

    if (!mounted || picked == null) return;

    setState(() {
      _checkIn = picked;
      _dateError = null;
    });
  }

  void _submit() {
    final formIsValid = _formKey.currentState!.validate();

    final dateError = validateCheckIn(_checkIn);
    final policyError = validateAgreement(_accepted);

    setState(() {
      _dateError = dateError;
      _policyError = policyError;
    });

    if (!formIsValid ||
        dateError != null ||
        policyError != null) {
      return;
    }

    final guest = _nameController.text.trim();

    final checkInText =
        MaterialLocalizations.of(context).formatShortDate(_checkIn!);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Booking saved for $guest'),
        backgroundColor: darkOlive,
      ),
    );

    Navigator.push(
      context,
      MaterialPageRoute<void>(
        builder: (_) => RoomListPage(
          preferred: _room,
          guests: _guests.round(),
          checkIn: checkInText,
        ),
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 17,
          fontWeight: FontWeight.w700,
          color: darkOlive,
        ),
      ),
    );
  }

  Widget _buildTextField({
    required String label,
    required IconData icon,
    required TextEditingController controller,
    required String? Function(String?) validator,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      validator: validator,
      decoration: InputDecoration(
        prefixIcon: Icon(icon, color: olive),
        labelText: label,
        filled: true,
        fillColor: const Color(0xFFF5F3EC),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: Colors.red),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(
            color: olive,
            width: 1.5,
          ),
        ),
      ),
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

          // DARK OVERLAY
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withValues(alpha: 0.48),
                    Colors.black.withValues(alpha: 0.30),
                    Colors.black.withValues(alpha: 0.58),
                  ],
                ),
              ),
            ),
          ),

          // MAIN BOOKING CONTENT
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 30),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // TOP NAVIGATION
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.15),
                          shape: BoxShape.circle,
                        ),
                        child: IconButton(
                          onPressed: () {},
                          icon: const Icon(
                            Icons.menu,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      const Text(
                        'EDEN',
                        style: TextStyle(
                          letterSpacing: 4,
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                      const CircleAvatar(
                        backgroundColor: olive,
                        child: Icon(
                          Icons.person,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 38),

                  // WELCOME HEADING
                  const Text(
                    'WELCOME TO',
                    style: TextStyle(
                      color: cream,
                      letterSpacing: 3,
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  const SizedBox(height: 8),

                  const Text(
                    'EDEN HOTEL',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 34,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 2,
                    ),
                  ),

                  const SizedBox(height: 8),

                  const Text(
                    'Your private escape awaits.',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 14,
                    ),
                  ),

                  const SizedBox(height: 28),

                  const Text(
                    'YOUR STAY, YOUR WAY',
                    style: TextStyle(
                      color: cream,
                      letterSpacing: 2.5,
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                    ),
                  ),

                  const SizedBox(height: 6),

                  const Text(
                    'Reserve your stay',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),

                  const SizedBox(height: 18),

                  // BOOKING FORM CARD
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: cream.withValues(alpha: 0.94),
                      borderRadius: BorderRadius.circular(28),
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.3),
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.20),
                          blurRadius: 25,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: Form(
                      key: _formKey,
                      autovalidateMode:
                          AutovalidateMode.onUserInteraction,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _sectionTitle('Guest information'),

                          _buildTextField(
                            label: 'Guest name',
                            icon: Icons.person_outline,
                            controller: _nameController,
                            validator: validateName,
                          ),

                          const SizedBox(height: 16),

                          _buildTextField(
                            label: 'Phone number',
                            icon: Icons.phone_outlined,
                            controller: _phoneController,
                            keyboardType: TextInputType.phone,
                            validator: validatePhone,
                          ),

                          const SizedBox(height: 24),

                          _sectionTitle('Your reservation'),

                          OutlinedButton.icon(
                            onPressed: _pickDate,
                            icon: const Icon(
                              Icons.calendar_month,
                              color: olive,
                            ),
                            label: Text(
                              _checkIn == null
                                  ? 'Choose check-in date'
                                  : MaterialLocalizations.of(context)
                                      .formatShortDate(_checkIn!),
                              style: const TextStyle(
                                color: darkOlive,
                              ),
                            ),
                            style: OutlinedButton.styleFrom(
                              minimumSize: const Size(
                                double.infinity,
                                52,
                              ),
                              alignment: Alignment.centerLeft,
                              side: BorderSide(
                                color: olive.withValues(alpha: 0.3),
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                            ),
                          ),

                          if (_dateError != null)
                            Padding(
                              padding: const EdgeInsets.only(
                                top: 6,
                                left: 12,
                              ),
                              child: Text(
                                _dateError!,
                                style: const TextStyle(
                                  color: Colors.red,
                                  fontSize: 12,
                                ),
                              ),
                            ),

                          const SizedBox(height: 20),

                          Text(
                            'Guests: ${_guests.round()}',
                            style: const TextStyle(
                              fontWeight: FontWeight.w600,
                              color: darkOlive,
                            ),
                          ),

                          Slider(
                            value: _guests,
                            min: 1,
                            max: 6,
                            divisions: 5,
                            label: _guests.round().toString(),
                            activeColor: olive,
                            onChanged: (value) {
                              setState(() => _guests = value);
                            },
                          ),

                          const SizedBox(height: 12),

                          _sectionTitle('Preferred room'),

                          SegmentedButton<RoomPreference>(
                            segments: const [
                              ButtonSegment(
                                value: RoomPreference.single,
                                label: Text('Single'),
                              ),
                              ButtonSegment(
                                value: RoomPreference.double,
                                label: Text('Double'),
                              ),
                              ButtonSegment(
                                value: RoomPreference.family,
                                label: Text('Family'),
                              ),
                            ],
                            selected: {_room},
                            showSelectedIcon: false,
                            onSelectionChanged: (selection) {
                              setState(() {
                                _room = selection.first;
                              });
                            },
                          ),

                          const SizedBox(height: 16),

                          // BREAKFAST OPTION
                          Material(
                            color: Colors.transparent,
                            child: SwitchListTile(
                              contentPadding: EdgeInsets.zero,
                              title: const Text(
                                'Include breakfast',
                                style: TextStyle(
                                  color: darkOlive,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              secondary: const Icon(
                                Icons.free_breakfast_outlined,
                                color: olive,
                              ),
                              value: _breakfast,
                              activeThumbColor: olive,
                              onChanged: (value) {
                                setState(() {
                                  _breakfast = value;
                                });
                              },
                            ),
                          ),

                          // HOTEL POLICY OPTION
                          Material(
                            color: Colors.transparent,
                            child: CheckboxListTile(
                              contentPadding: EdgeInsets.zero,
                              controlAffinity:
                                  ListTileControlAffinity.leading,
                              title: const Text(
                                'I accept the hotel policy',
                                style: TextStyle(
                                  color: darkOlive,
                                  fontSize: 13,
                                ),
                              ),
                              value: _accepted,
                              activeColor: olive,
                              onChanged: (value) {
                                setState(() {
                                  _accepted = value ?? false;
                                  _policyError = null;
                                });
                              },
                            ),
                          ),

                          if (_policyError != null)
                            Padding(
                              padding: const EdgeInsets.only(left: 12),
                              child: Text(
                                _policyError!,
                                style: const TextStyle(
                                  color: Colors.red,
                                  fontSize: 12,
                                ),
                              ),
                            ),

                          const SizedBox(height: 18),

                          // RESERVE BUTTON
                          SizedBox(
                            width: double.infinity,
                            height: 56,
                            child: FilledButton(
                              onPressed: _submit,
                              style: FilledButton.styleFrom(
                                backgroundColor: darkOlive,
                                foregroundColor: Colors.white,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(18),
                                ),
                              ),
                              child: const Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    'Reserve your stay',
                                    style: TextStyle(
                                      fontWeight: FontWeight.w600,
                                      fontSize: 15,
                                    ),
                                  ),
                                  SizedBox(width: 10),
                                  Icon(
                                    Icons.arrow_forward,
                                    size: 18,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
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