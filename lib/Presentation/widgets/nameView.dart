import 'dart:async';
import 'package:flutter/material.dart';

class NameView extends StatefulWidget {
  final FutureOr<void> Function(BuildContext, String) callback;
  final String nonUpdatedName;

  const NameView({
    super.key,
    required this.callback,
    required this.nonUpdatedName,
  });

  @override
  State<NameView> createState() => _NameViewState();
}

class _NameViewState extends State<NameView> {
  late final TextEditingController nameController;
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController(text: widget.nonUpdatedName);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Color.fromARGB(255, 193, 186, 186),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(40),
          topRight: Radius.circular(40),
        ),
      ),
      height: 0.8 * MediaQuery.of(context).size.height,
      child: Column(
        children: [
          Row(
            children: [
              const SizedBox(width: 6),
              IconButton(
                onPressed: () => Navigator.pop(context) ,
                icon: const Icon(Icons.close),
              ),
            ],
          ),
          const SizedBox(height: 15),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: TextField(
                controller: nameController,
                decoration: const InputDecoration(
                  labelText: "Name",
                  labelStyle: TextStyle(color: Color(0xff007665)),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Color(0xff007665), width: 2),
                    borderRadius: BorderRadius.all(Radius.circular(12)),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Color(0xff007665), width: 1.5),
                    borderRadius: BorderRadius.all(Radius.circular(12)),
                  ),
                ),
                cursorColor: Color(0xff007665),
              ),
            ),
          ),
          if (isLoading)
            const Padding(
              padding: EdgeInsets.all(12),
              child: CircularProgressIndicator(color: Color(0xff007665)),
            )
          else
            ElevatedButton(
              style: ButtonStyle(
                backgroundColor:
                    WidgetStateProperty.all(const Color(0xff007665)),
              ),
              onPressed: () async {
                setState(() => isLoading = true);
                await widget.callback(context, nameController.text);
               if(Navigator.canPop(context))
               {
                Navigator.pop(context);
               }
              },
              child: const SizedBox(
                width: 320,
                child: Center(
                  child: Text(
                    "Save",
                    style: TextStyle(
                      color: Color.fromARGB(255, 228, 223, 223),
                    ),
                  ),
                ),
              ),
            ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
