
import 'package:flutter/material.dart';

class MoodItem {
  final String emotion;
  final Color color;

  const MoodItem({
    required this.emotion,
    required this.color,
  });
}

class MoodSelector extends StatefulWidget {
  const MoodSelector({super.key});

  @override
  State<MoodSelector> createState() => _MoodSelectorState();
}

class _MoodSelectorState extends State<MoodSelector> {
  static const List<MoodItem> _moods = [
    MoodItem(
      emotion: "Happy",
      color: Color.fromARGB(255, 249, 237, 128),
    ),
    MoodItem(
      emotion: "Hangry",
      color: Color.fromARGB(255, 255, 0, 0),
    ),
    MoodItem(
      emotion: "Sleepy",
      color: Color.fromARGB(255, 102, 136, 169),
    ),
  ];

  MoodItem? _selectedMood;

  void _selectMood(MoodItem mood) {
    setState(() {
      _selectedMood = _selectedMood == mood ? null : mood;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Wrap(
      alignment: WrapAlignment.center,
      spacing: 12,
      children: _moods.map((mood) {
        final isSelected = _selectedMood == mood;

        return ChoiceChip(
          label: Text(mood.emotion),
          selected: isSelected,
          selectedColor: mood.color,
          avatar: CircleAvatar(
            backgroundColor: mood.color,
            radius: 9,
          ),
          onSelected: (_) => _selectMood(mood),
        );
      }).toList(),
    );
  }
}
