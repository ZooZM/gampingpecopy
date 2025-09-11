import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../data/model/craete_bank_acc_req.dart';

class AddDetailsDialog extends StatefulWidget {
  final Function(List<KeyValue>) onSubmit;
  final List<KeyValue> initialData;

  const AddDetailsDialog({
    super.key,
    required this.onSubmit,
    required this.initialData,
  });

  @override
  _AddDetailsDialogState createState() => _AddDetailsDialogState();
}

class _AddDetailsDialogState extends State<AddDetailsDialog> {
  late List<Map<String, TextEditingController>> _textFields;

  @override
  void initState() {
    super.initState();

    _textFields = widget.initialData.isNotEmpty
        ? widget.initialData.map((kv) {
            return {
              "field1": TextEditingController(text: kv.key),
              "field2": TextEditingController(text: kv.value),
            };
          }).toList()
        : [
            {
              "field1": TextEditingController(),
              "field2": TextEditingController(),
            },
          ];
  }

  void _addRow() {
    setState(() {
      _textFields.add({
        "field1": TextEditingController(),
        "field2": TextEditingController(),
      });
    });
  }

  _deleteRow(int index) {
    setState(() {
      _textFields.removeAt(index);
      if (_textFields.isEmpty) {
        _textFields.add({
          "field1": TextEditingController(),
          "field2": TextEditingController(),
        });
      }
    });
  }

  void _submit() {
    List<KeyValue> keyValueList = _textFields
        .map((controllers) {
          String? key = controllers["field1"]?.text.trim();
          String? value = controllers["field2"]?.text.trim();

          if (key != null &&
              key.isNotEmpty &&
              value != null &&
              value.isNotEmpty) {
            return KeyValue(key: key, value: value);
          }
          return null;
        })
        .where((item) => item != null)
        .cast<KeyValue>()
        .toList();

    widget.onSubmit(keyValueList);
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      icon: Row(
        children: [
          InkWell(
            child: const Icon(Icons.close, color: Colors.black),
            onTap: () {
              Navigator.of(context).pop();
            },
          ),
        ],
      ),
      backgroundColor: Colors.white,
      title: Text(
        'Add More Details',
        style: TextStyle(
          color: Colors.black,
          fontSize: 14.sp,
          fontWeight: FontWeight.bold,
        ),
      ),
      content: SizedBox(
        width: double.maxFinite,
        child: ListView.builder(
          shrinkWrap: true,
          itemCount: _textFields.length,
          itemBuilder: (context, index) {
            return Padding(
              padding: const EdgeInsets.all(5.0),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _textFields[index]["field1"],
                      style: const TextStyle(color: Colors.black),
                      decoration: InputDecoration(
                        border: _textFields[index]["field1"]!.text.isEmpty
                            ? const OutlineInputBorder(
                                borderSide: BorderSide(color: Colors.black),
                              )
                            : const OutlineInputBorder(
                                borderSide: BorderSide(color: Colors.red),
                              ),
                        disabledBorder: const OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.black),
                        ),
                        enabledBorder: const OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.black),
                        ),
                        labelText: "Key ${index + 1}",
                        hintText: "Enter key",
                      ),
                    ),
                  ),
                  const SizedBox(width: 5),
                  Expanded(
                    child: TextField(
                      controller: _textFields[index]["field2"],
                      style: const TextStyle(color: Colors.black),

                      decoration: InputDecoration(
                        border: _textFields[index]["field2"]!.text.isEmpty
                            ? const OutlineInputBorder(
                                borderSide: BorderSide(color: Colors.black),
                              )
                            : const OutlineInputBorder(
                                borderSide: BorderSide(color: Colors.red),
                              ),
                        disabledBorder: const OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.black),
                        ),
                        enabledBorder: const OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.black),
                        ),
                        labelText: "Key ${index + 1}",
                        hintText: "Enter key",
                      ),
                    ),
                  ),
                  const SizedBox(width: 5),
                  if (_textFields.length > 1)
                    InkWell(
                      child: const Icon(Icons.remove_circle, color: Colors.red),
                      onTap: () => _deleteRow(index),
                    ),
                ],
              ),
            );
          },
        ),
      ),
      actions: [
        ElevatedButton(
          onPressed: _submit,
          child: const Text('Submit', style: TextStyle(color: Colors.white)),
        ),
        TextButton(onPressed: _addRow, child: const Text('Add +')),
      ],
    );
  }
}
