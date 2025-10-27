import 'package:flutter/material.dart';

class TodoDialog extends StatelessWidget {
  final String? id;
  final bool? isComplete;
  final TextEditingController controller;
  final Function(String? id, bool? isComplete) handleSave;
  const TodoDialog({super.key, this.id, this.isComplete, required this.controller, required this.handleSave});

  @override
  Widget build(BuildContext context) {
    return Dialog(
        alignment: Alignment.bottomCenter,
        backgroundColor: const Color(0xFF1E1E1E),
        insetPadding: const EdgeInsets.only(left: 8, right: 8, bottom: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: controller,
                autofocus: true,
                keyboardType: TextInputType.multiline,
                maxLines: null,
                decoration: InputDecoration(
                  hintText: 'Bellik',
                  hintStyle: TextStyle(
                    color: Colors.white54,
                  ),
                  prefixIcon: Icon(Icons.alarm, color: Colors.white54,),
                  filled: true,
                  fillColor: Color(0xFF2A2A2A),
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none
                  ),
                ),
                style: TextStyle(
                    color: Colors.white
                ),
              ),
              const SizedBox(height: 12,),
              SizedBox(
                width: double.infinity,
                child: ValueListenableBuilder(
                  valueListenable: controller,
                  builder: (context, value, _) {
                    final isEmpty = value.text.trim().isEmpty;
                    return ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFeca201),
                          padding: const EdgeInsets.all(16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12.0),
                          ),
                        ),
                        onPressed: isEmpty
                            ? null
                            : () => handleSave(id, isComplete),
                        child: Text(
                          'Taýyn',
                          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                        )
                    );
                  },
                ),
              )
            ],
          ),
        ),
      );
  }
}
