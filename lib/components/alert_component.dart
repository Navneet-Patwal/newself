import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:khud/appwrite/auth_api.dart';
import 'package:khud/constants/constants.dart';
import 'package:khud/models/snackbar_model.dart';
import 'package:khud/notifications/notification.dart';

class AlertComponent extends StatefulWidget {
  final int? uniqueId;
  final String id;
  final String title;
  final String description;
  final DateTime alertDate;
  final DateTime createdAt;
  final bool show;
  final Color? bgColor;

  const AlertComponent({
    super.key,
    this.uniqueId,
    required this.id,
    required this.title,
    required this.description,
    required this.alertDate,
    required this.createdAt,
    required this.show,
    this.bgColor,
  });

  @override
  State<AlertComponent> createState() => _AlertComponentState();
}

class _AlertComponentState extends State<AlertComponent> {
  bool _isEditing = false;
  late TextEditingController _titleController;
  late TextEditingController _descController;
  late bool isOn = true;
  final TextStyle styles = const TextStyle(color: Color(0xFFF7F7F9));

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.title);
    _descController = TextEditingController(text: widget.description);
  }


  void _showAlertDetails(BuildContext context) {
    showModalBottomSheet(
      barrierColor: Colors.transparent,
      backgroundColor: purpleColor,
      context: context,
      isScrollControlled: true, // Allows flexible height
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      builder: (context) {
        return AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
          padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
          child: SingleChildScrollView(
            child: Container(
              padding: const EdgeInsets.all(12.0),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                color: purpleColor,
              ),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: MediaQuery.of(context).size.height * 0.5,
                  maxHeight: MediaQuery.of(context).size.height * 0.9,
                ),
                child: IntrinsicHeight(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // 🔹 Close Button
                      Row(
                        children: [
                          const Spacer(),
                          IconButton(
                            onPressed: () => Navigator.pop(context),
                            icon: const Icon(Icons.close_outlined, size: 40, color: Color(0xFFF7E739)),
                          )
                        ],
                      ),

                      // 🔹 Title (With Animated Fade Effect)
                      AnimatedOpacity(
                        opacity: 1.0,
                        duration: const Duration(milliseconds: 500),
                        child: Wrap(
                          children: [
                            _isEditing
                                ? TextFormField(
                              controller: _titleController,
                              style: const TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFFF7F7F9),
                              ),
                              decoration: const InputDecoration(border: InputBorder.none),
                            )
                                : Text(
                              widget.title,
                              style: const TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFFF7F7F9),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 6),

                      // 🔹 Description
                      Wrap(
                        children: [
                          _isEditing
                              ? TextFormField(
                            controller: _descController,
                            maxLines: null,
                            style: styles,
                            decoration: const InputDecoration(border: InputBorder.none),
                          )
                              : Text(widget.description, style: styles),
                        ],
                      ),
                      const SizedBox(height: 10),

                      // 🔹 Dates Section
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 10.0),
                        child: Row(
                          children: [
                            Text(
                              "Created: ${DateFormat('yyyy-MM-dd').format(widget.createdAt)}",
                              style: styles,
                            ),
                            const Spacer(),
                            Text(
                              "Notify: ${DateFormat('yyyy-MM-dd').format(widget.alertDate)}",
                              style: styles,
                            ),
                          ],
                        ),
                      ),

                      // 🔹 Alert Time
                      Text(
                        "Time: ${DateFormat('hh:mm a').format(widget.alertDate)}",
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFFF7F7F9),
                        ),
                      ),

                      const Spacer(),

                      // 🔹 Delete or Upload Button
                      Center(
                        child: ElevatedButton(
                          onPressed: () async {
                            FocusScope.of(context).unfocus();
                            if (_isEditing) {
                              try {
                                FocusScope.of(context).unfocus();
                                // await databases.updateDocument(
                                //   databaseId: 'yourDatabaseId',
                                //   collectionId: 'yourCollectionId',
                                //   documentId: widget.id,
                                //   data: {
                                //     'title': _titleController.text.trim(),
                                //     'description': _descController.text.trim(),
                                //   },
                                // );
                                await updateMistake(widget.id,_titleController.text.trim(), _descController.text.trim());
                                if(!context.mounted) return;
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(content: Text('Alert updated')),
                                );
                              } catch (e) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(content: Text('Update failed: $e')),
                                );
                              }
                              Navigator.pop(context);
                            } else {
                              Navigator.pop(context);
                              widget.show ? deleteAlert(widget.id) : confirmDelete(context, widget.id);
                              NotiService().cancelNotification(widget.uniqueId!);
                            }
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.yellowAccent,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                          ),
                          child: _isEditing
                              ? const Icon(Icons.upload, color: Color(0xFF2B2D42), size: 24)
                              : const Icon(Icons.delete, color: Color(0xFF2B2D42), size: 24),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(4.0),
      child: InkWell(
        onTap: () => _showAlertDetails(context),
        borderRadius: BorderRadius.circular(5), // Ripple effect rounded
        splashColor: Colors.yellowAccent.withAlpha(130),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Container(
            width: double.infinity,
            decoration: BoxDecoration(
              color: widget.bgColor ?? Color(0xFF2B2D42),
              borderRadius: BorderRadius.circular(5),
            ),
            child: Row(
              children: [
                // 🔹 Date Container
                Padding(
                  padding: const EdgeInsets.only(left: 8),
                  child: Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(3),
                      color: const Color(0xFFF7F7F9),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          DateFormat('d').format(widget.alertDate).toUpperCase(),
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        Text(
                          DateFormat('E').format(widget.alertDate).toUpperCase(),
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),
                ),

                // 🔹 Title & Description
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.title.length > 8 ? "${widget.title.substring(0, 8)}..." : widget.title,
                          style: const TextStyle(color: Color(0xFFF7F7F9), fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                        Text(
                          widget.description.length > 16 ? "${widget.description.substring(0, 16)}..." : widget.description,
                          style: const TextStyle(color: Color(0xFFF7F7F9)),
                        ),
                      ],
                    ),
                  ),
                ),

                // 🔹 Action Buttons
                IconButton(
                  onPressed: () {
                    setState(() {
                      _isEditing=true;
                      _showAlertDetails(context);
                    });
                  },
                  icon: const Icon(Icons.more_horiz_sharp, size: 36, color: Color(0xFFF7F7F9)),
                ),

                // 🔹 Toggle Alert Button (Smooth Animation)
                IconButton(
                  onPressed: () {
                    setState(() {
                      isOn = !isOn;
                    });
                    MyBar.showSnackBar(isOn ? "Alert Created" : "Alert Snoozed", context);
                  },
                  icon: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 300),
                    transitionBuilder: (child, anim) => ScaleTransition(scale: anim, child: child),
                    child: widget.show ? Icon(
                      isOn ? Icons.notifications_none_rounded : Icons.notifications_paused,
                      key: ValueKey(isOn),
                      size: 36,
                      color: const Color(0xFFF7F7F9),
                    ):null,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
