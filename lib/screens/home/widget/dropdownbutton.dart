// Drop down button widget
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_svg/svg.dart';

class Dropdownbutton extends StatefulWidget {
  final String iconpath;
  final String hint;
  final List<String> items;

  const Dropdownbutton({
    required this.iconpath,
    required this.hint,
    required this.items,
    super.key,
  });

  @override
  _CustomDropdownState createState() => _CustomDropdownState();
}

class _CustomDropdownState extends State<Dropdownbutton> {
  // String? selectedValue;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Column(
        children: [
          DropdownButtonFormField<String>(
            decoration: InputDecoration(
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.black12),
                borderRadius: BorderRadius.circular(10),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.black12),
                borderRadius: BorderRadius.circular(10),
              ),
              prefixIcon: Padding(
                padding: const EdgeInsets.all(8.0),
                child: SvgPicture.asset(
                  widget.iconpath,
                  width: 24,
                  height: 24,
                ),
              ),
              // suffixIcon: Icon(Icons.arrow_drop_down, color: Colors.black54),
            ),
            hint: Text(widget.hint),
            // value: selectedValue,
            onChanged: (newValue) {
              setState(() {
                // selectedValue = newValue;
                print(newValue);
              });
            },
            items: widget.items.map((item) {
              return DropdownMenuItem(
                value: item,
                child: Text(item),
              );
            }).toList(),
            icon:
                Icon(Icons.keyboard_arrow_down_rounded, color: Colors.black54),
          ),
        ],
      ),
    );
  }
}
