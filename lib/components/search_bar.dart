import 'package:flutter/material.dart';
class SearchBarWidget extends StatefulWidget {
  final String? text ;
  const SearchBarWidget({super.key,required this.text});

  @override
  State<SearchBarWidget> createState() => _SearchBarWidgetState();
}

class _SearchBarWidgetState extends State<SearchBarWidget> {
  final TextEditingController _searchController = TextEditingController();
  bool isShow = false;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: Container(
        decoration: BoxDecoration(
            color: Color(0xFF2B2D42),
            borderRadius: BorderRadius.circular(25)
        ),
        width: double.infinity, // Make it as wide as the screen
        padding: EdgeInsets.symmetric(horizontal: 25),
        child: widget.text=="search"?TextField(
          controller: _searchController,
          cursorColor: Color(0xFFF7F7F9),
          decoration: InputDecoration(
              filled: true,
              fillColor: Color(0xFF2B2D42),
              hintText: "Search..",
              hintStyle: TextStyle(
                  color: Color(0xFFF7F7F9),
              ),
              prefixIcon: Icon(Icons.search_rounded,size: 26,color: Color(0xFFF7F7F9),),
              border: InputBorder.none,
              contentPadding: EdgeInsets.symmetric(vertical: 15),
            enabledBorder: InputBorder.none,
            errorBorder: InputBorder.none,
            focusedBorder: InputBorder.none,
            focusedErrorBorder: InputBorder.none,
            isDense: true,
            disabledBorder: InputBorder.none,
            // focusedBorder: UnderlineInputBorder(
            //   borderSide: BorderSide.none, // Ensure no underline when focused
            // ),
          ),
          style: TextStyle(color: Color(0xFfF7F7F9), fontWeight: FontWeight.bold,),
        ):TextField(
          cursorColor: Color(0xFFF7F7F9),
          decoration: InputDecoration(
            filled: true,
            fillColor: Color(0xFF2B2D42),
            hintText: "Add New Learning",
            hintStyle: TextStyle(
                color: Color(0xFFF7F7F9)
            ),
            border: InputBorder.none,
            contentPadding: EdgeInsets.symmetric(vertical: 15),
            focusedBorder: UnderlineInputBorder(
              borderSide: BorderSide.none, // Ensure no underline when focused
            ),
          ),
          style: TextStyle(color: Color(0xFfF7F7F9), fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
