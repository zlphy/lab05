import 'package:flutter/material.dart';

import '../models/user_model.dart';

class ProfileScreen extends StatefulWidget {
  final User user;
  const ProfileScreen({super.key, required this.user});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  late final _nameCtl = TextEditingController(text: widget.user.name);
  late final _emailCtl = TextEditingController(text: widget.user.email);
  late final _phoneCtl = TextEditingController(text: widget.user.phone);

  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _nameCtl.dispose();
    _emailCtl.dispose();
    _phoneCtl.dispose();
    super.dispose();
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;
    setState(() {
      widget.user.name = _nameCtl.text;
      widget.user.email = _emailCtl.text;
      widget.user.phone = _phoneCtl.text;
    });
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('บันทึกเรียบร้อย')));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('แก้ไขโปรไฟล์')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: _nameCtl,
                decoration: const InputDecoration(labelText: 'ชื่อ-นามสกุล'),
                validator: (v) =>
                    (v == null || v.isEmpty) ? 'กรุณากรอกชื่อ' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _emailCtl,
                decoration: const InputDecoration(labelText: 'อีเมล'),
                validator: (v) =>
                    (v == null || !v.contains('@')) ? 'อีเมลไม่ถูกต้อง' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                key: const Key('profile_phone'),
                controller: _phoneCtl,
                decoration: const InputDecoration(labelText: 'เบอร์โทรศัพท์'),
                keyboardType: TextInputType.phone,
                validator: (v) {
                  if (v == null || v.isEmpty) return 'กรุณากรอกเบอร์โทรศัพท์';
                  final cleaned = v.replaceAll(RegExp(r'[^0-9]'), '');
                  if (cleaned.length < 9 || cleaned.length > 15)
                    return 'กรุณากรอกเบอร์ที่ถูกต้อง';
                  return null;
                },
              ),

              const SizedBox(height: 18),

              ElevatedButton(
                key: const Key('profile_save'),
                onPressed: _save,
                child: const Text('บันทึก'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
