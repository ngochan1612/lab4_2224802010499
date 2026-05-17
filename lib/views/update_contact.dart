import 'package:flutter/material.dart';

import '../controllers/crud_services.dart';
import 'add_contact_page.dart';

class UpdateContactPage extends StatefulWidget {
  const UpdateContactPage({
    super.key,
    required this.contactId,
    required this.contact,
  });

  final String contactId;
  final Map<String, dynamic> contact;

  @override
  State<UpdateContactPage> createState() => _UpdateContactPageState();
}

class _UpdateContactPageState extends State<UpdateContactPage> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _phoneController;
  late final TextEditingController _emailController;
  late final TextEditingController _addressController;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(
      text: widget.contact['name']?.toString() ?? '',
    );
    _phoneController = TextEditingController(
      text: widget.contact['phone']?.toString() ?? '',
    );
    _emailController = TextEditingController(
      text: widget.contact['email']?.toString() ?? '',
    );
    _addressController = TextEditingController(
      text: widget.contact['address']?.toString() ?? '',
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _addressController.dispose();
    super.dispose();
  }

  Future<void> _update() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isLoading = true);
    try {
      await CrudServices.updateContact(
        id: widget.contactId,
        name: _nameController.text,
        phone: _phoneController.text,
        email: _emailController.text,
        address: _addressController.text,
      );
      if (mounted) Navigator.pop(context);
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(error.toString())),
      );
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return ContactFormScaffold(
      title: 'Update Contact',
      formKey: _formKey,
      nameController: _nameController,
      phoneController: _phoneController,
      emailController: _emailController,
      addressController: _addressController,
      isLoading: _isLoading,
      buttonText: 'Update',
      onSubmit: _update,
    );
  }
}
