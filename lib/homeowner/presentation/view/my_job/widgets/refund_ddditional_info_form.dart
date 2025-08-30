import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../viewmodels/refund/refund_request_provider.dart';

class RefundAdditionalInfoForm extends StatefulWidget {
  const RefundAdditionalInfoForm({super.key});

  @override
  State<RefundAdditionalInfoForm> createState() => _RefundAdditionalInfoFormState();
}

class _RefundAdditionalInfoFormState extends State<RefundAdditionalInfoForm> {
  final TextEditingController _otherReason = TextEditingController();
  String _fileName = "No file chosen";

  @override
  void initState() {
    super.initState();
    final provider = context.read<RefundRequestProvider>();
    if (provider.reason != null &&
        provider.reason != "Didn't show up" &&
        provider.reason != "Work not completed" &&
        provider.reason != "Poor quality") {
      _otherReason.text = provider.reason!;
    }
  }

  @override
  Widget build(BuildContext context) {
    final refundProvider = context.read<RefundRequestProvider>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Other",
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: _otherReason,
          maxLines: 3,
          decoration: const InputDecoration(
            hintText: 'Write other reasons..',
            border: OutlineInputBorder(),
          ),
          onChanged: (value) {
            refundProvider.setReason(value);
          },
        ),
        const SizedBox(height: 24),
        const Text(
          "Upload supporting file (optional)",
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
        ),
        const SizedBox(height: 8),
        GestureDetector(
          onTap: _pickFile,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF9F9F9),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: const Text(
                    'Choose files',
                    style: TextStyle(fontSize: 13),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    _fileName,
                    style: const TextStyle(fontSize: 13, color: Colors.grey),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Future<void> _pickFile() async {
    final result = await FilePicker.platform.pickFiles(withData: true);
    if (result != null && result.files.single.bytes != null) {
      setState(() {
        _fileName = result.files.single.name;
      });
      context.read<RefundRequestProvider>().setFile(File(result.files.single.path!));

    }
  }
}
