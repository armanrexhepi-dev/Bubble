import 'package:flutter/material.dart';

import '../../core/app_state.dart';
import '../../models/enums.dart';
import '../../widgets/vibe_chip.dart';

class FiltersScreen extends StatefulWidget {
  const FiltersScreen({super.key});

  @override
  State<FiltersScreen> createState() => _FiltersScreenState();
}

class _FiltersScreenState extends State<FiltersScreen> {
  @override
  void initState() {
    super.initState();
    appState.addListener(_onUpdate);
  }

  @override
  void dispose() {
    appState.removeListener(_onUpdate);
    super.dispose();
  }

  void _onUpdate() => setState(() {});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Filters & vibe'),
        actions: [
          TextButton(
            onPressed: () {
              appState.clearFilters();
              setState(() {});
            },
            child: const Text('Clear'),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text('Category & vibe', style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: VibeTag.values
                .map(
                  (t) => VibeChip(
                    tag: t,
                    selected: appState.activeFilters.contains(t),
                    onTap: () => appState.toggleFilter(t),
                  ),
                )
                .toList(),
          ),
          const SizedBox(height: 24),
          const Text('Mood', style: TextStyle(fontWeight: FontWeight.bold)),
          ...MoodType.values.map(
            (m) => ListTile(
              title: Text(m.label),
              trailing: appState.selectedMood == m ? const Icon(Icons.check, color: Colors.green) : null,
              onTap: () {
                appState.setMood(m);
                Navigator.pop(context);
              },
            ),
          ),
        ],
      ),
    );
  }
}
