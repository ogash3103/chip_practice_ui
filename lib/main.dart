import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Chips',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true, fontFamily: 'Roboto'),
      home: const ChipsScreen(),
    );
  }
}

class ChipsScreen extends StatefulWidget {
  const ChipsScreen({super.key});

  @override
  State<ChipsScreen> createState() => _ChipsScreenState();
}

class _ChipsScreenState extends State<ChipsScreen> {
  // Filter chips state
  final Set<int> _selectedFilters = {0, 2};

  // Input chips state
  final List<String> _inputChips = ['Filter 1', 'Filter 2', 'Filter 3'];

  // Suggestion chips state
  int? _selectedSuggestion;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F7),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF5F5F7),
        elevation: 0,
        leading: const Icon(Icons.arrow_back, color: Colors.black),
        title: const Text(
          'Chips',
          style: TextStyle(
              color: Colors.black, fontSize: 20, fontWeight: FontWeight.w600),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // ── Single chip examples ─────────────────────────────────────
            const SizedBox(height: 8),

            // Input chip (with icon + delete)
            InputChip(
              avatar: const Icon(Icons.accessibility_new,
                  size: 18, color: Colors.blue),
              label: const Text('Input'),
              deleteIcon:
              const Icon(Icons.cancel, size: 18, color: Colors.black54),
              onDeleted: () {},
              backgroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
                side: BorderSide.none,
              ),
              padding:
              const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
            ),
            const SizedBox(height: 8),

            // Choice chip
            ChoiceChip(
              label: const Text('Choice'),
              selected: false,
              onSelected: (_) {},
              backgroundColor: const Color(0xFFE0E0E0),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
              ),
              side: BorderSide.none,
              padding:
              const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            ),
            const SizedBox(height: 8),

            // Filter chip (checked)
            FilterChip(
              label: const Text('Filter'),
              selected: true,
              onSelected: (_) {},
              selectedColor: const Color(0xFFE0E0E0),
              checkmarkColor: Colors.black,
              backgroundColor: const Color(0xFFE0E0E0),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
              ),
              side: BorderSide.none,
              padding:
              const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            ),
            const SizedBox(height: 8),

            // Chip with avatar icon
            Chip(
              avatar: const Icon(Icons.palette, size: 18, color: Colors.blue),
              label: const Text('Chip'),
              backgroundColor: const Color(0xFFE0E0E0),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
              ),
              side: BorderSide.none,
              padding:
              const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
            ),
            const SizedBox(height: 8),

            // Chip with icon + delete (outlined)
            Chip(
              avatar: const Icon(Icons.accessibility_new,
                  size: 18, color: Colors.blue),
              label: const Text('Chip'),
              deleteIcon:
              const Icon(Icons.close, size: 18, color: Colors.black54),
              onDeleted: () {},
              backgroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
                side: const BorderSide(color: Colors.black26),
              ),
              padding:
              const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
            ),
            const SizedBox(height: 8),

            // Disabled chip
            Chip(
              avatar: Icon(Icons.accessibility_new,
                  size: 18, color: Colors.black.withOpacity(0.3)),
              label: Text('Disable',
                  style:
                  TextStyle(color: Colors.black.withOpacity(0.3))),
              deleteIcon: Icon(Icons.close,
                  size: 18, color: Colors.black.withOpacity(0.3)),
              onDeleted: null,
              backgroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
                side:
                BorderSide(color: Colors.black.withOpacity(0.2)),
              ),
              padding:
              const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
            ),

            const SizedBox(height: 24),
            const Divider(color: Colors.black12),
            const SizedBox(height: 20),

            // ── Filter chip group ────────────────────────────────────────
            const Text('Filter chip',
                style: TextStyle(fontSize: 14, color: Colors.black54)),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: List.generate(3, (i) {
                final isSelected = _selectedFilters.contains(i);
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: FilterChip(
                    label: Text('Filter ${i + 1}'),
                    selected: isSelected,
                    onSelected: (val) {
                      setState(() {
                        if (val) {
                          _selectedFilters.add(i);
                        } else {
                          _selectedFilters.remove(i);
                        }
                      });
                    },
                    selectedColor: const Color(0xFFDDE3F8),
                    backgroundColor: Colors.white,
                    checkmarkColor: const Color(0xFF3D5AFE),
                    labelStyle: TextStyle(
                      color: isSelected
                          ? const Color(0xFF3D5AFE)
                          : Colors.black87,
                      fontWeight: isSelected
                          ? FontWeight.w600
                          : FontWeight.w400,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                      side: BorderSide(
                        color: isSelected
                            ? const Color(0xFF3D5AFE)
                            : Colors.black26,
                      ),
                    ),
                    showCheckmark: isSelected,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 8, vertical: 4),
                  ),
                );
              }),
            ),

            const SizedBox(height: 28),

            // ── Input chip group ─────────────────────────────────────────
            const Text('Input chip',
                style: TextStyle(fontSize: 14, color: Colors.black54)),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: _inputChips.map((chip) {
                return InputChip(
                  label: Text(chip),
                  deleteIcon: const Icon(Icons.close,
                      size: 16, color: Colors.black54),
                  onDeleted: () {
                    setState(() => _inputChips.remove(chip));
                  },
                  backgroundColor: Colors.white,
                  labelStyle: const TextStyle(color: Colors.black87),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                    side: const BorderSide(color: Colors.black26),
                  ),
                  padding: const EdgeInsets.symmetric(
                      horizontal: 4, vertical: 4),
                );
              }).toList(),
            ),

            const SizedBox(height: 28),

            // ── Suggestion chip group ────────────────────────────────────
            const Text('Suggestion chip',
                style: TextStyle(fontSize: 14, color: Colors.black54)),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: List.generate(3, (i) {
                final isSelected = _selectedSuggestion == i;
                return ChoiceChip(
                  label: Text('Suggestion ${i + 1}'),
                  selected: isSelected,
                  onSelected: (_) {
                    setState(() {
                      _selectedSuggestion = isSelected ? null : i;
                    });
                  },
                  selectedColor: const Color(0xFFDDE3F8),
                  backgroundColor: Colors.white,
                  labelStyle: TextStyle(
                    color: isSelected
                        ? const Color(0xFF3D5AFE)
                        : Colors.black87,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                    side: BorderSide(
                      color: isSelected
                          ? const Color(0xFF3D5AFE)
                          : Colors.black26,
                    ),
                  ),
                  showCheckmark: false,
                  padding: const EdgeInsets.symmetric(
                      horizontal: 8, vertical: 4),
                );
              }),
            ),

            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}