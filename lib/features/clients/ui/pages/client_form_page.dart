import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:timesync/app/constants/strings.dart';
import 'package:timesync/core/models/client_model.dart';
import 'package:timesync/core/utils/responsive.dart';
import 'package:timesync/core/utils/validators.dart';
import 'package:timesync/core/widgets/neumorphic_textfield.dart';
import 'package:timesync/features/clients/data/clients_repository.dart';
import 'package:timesync/features/converter/controller/converter_controller.dart';

import '../widgets/timezone_picker_sheet.dart';

class ClientFormPage extends StatefulWidget {
  const ClientFormPage({super.key});

  @override
  State<ClientFormPage> createState() => _ClientFormPageState();
}

class _ClientFormPageState extends State<ClientFormPage> {
  final _formKey = GlobalKey<FormState>();
  final _repository = ClientsRepository();
  final _converterController = Get.find<ConverterController>();
  
  late final TextEditingController _nameController;
  late final TextEditingController _companyController;
  late final TextEditingController _emailController;
  late final TextEditingController _notesController;
  
  String _timezone = 'UTC';
  bool _isEdit = false;
  ClientModel? _client;

  @override
  void initState() {
    super.initState();
    _client = Get.arguments as ClientModel?;
    _isEdit = _client != null;
    
    _nameController = TextEditingController(text: _client?.name ?? '');
    _companyController = TextEditingController(text: _client?.company ?? '');
    _emailController = TextEditingController(text: _client?.email ?? '');
    _notesController = TextEditingController(text: _client?.notes ?? '');
    _timezone = _client?.timezone ?? 'UTC';
  }

  @override
  void dispose() {
    _nameController.dispose();
    _companyController.dispose();
    _emailController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;

    try {
      if (_isEdit) {
        await _repository.updateClient(
          id: _client!.id,
          name: _nameController.text.trim(),
          company: _companyController.text.trim().isEmpty ? null : _companyController.text.trim(),
          email: _emailController.text.trim().isEmpty ? null : _emailController.text.trim(),
          timezone: _timezone,
          notes: _notesController.text.trim().isEmpty ? null : _notesController.text.trim(),
        );
      } else {
        await _repository.createClient(
          name: _nameController.text.trim(),
          company: _companyController.text.trim().isEmpty ? null : _companyController.text.trim(),
          email: _emailController.text.trim().isEmpty ? null : _emailController.text.trim(),
          timezone: _timezone,
          notes: _notesController.text.trim().isEmpty ? null : _notesController.text.trim(),
        );
      }
      Get.back();
      Get.snackbar('Success', _isEdit ? 'Client updated' : 'Client created');
    } catch (e) {
      Get.snackbar('Error', 'Failed to save client');
    }
  }

  void _showTimezonePicker() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) => TimezonePickerSheet(
        timezones: _converterController.getTimezones(),
        initialTimezone: _timezone,
        onSelect: (tz) => setState(() => _timezone = tz),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final padding = Responsive.getPagePadding(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(_isEdit ? AppStrings.editClient : AppStrings.addClient),
      ),
      body: SingleChildScrollView(
        padding: padding,
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              NeumorphicTextField(
                controller: _nameController,
                labelText: AppStrings.clientName,
                validator: Validators.required,
              ),
              const SizedBox(height: 16),
              NeumorphicTextField(
                controller: _companyController,
                labelText: AppStrings.company,
              ),
              const SizedBox(height: 16),
              NeumorphicTextField(
                controller: _emailController,
                labelText: AppStrings.email,
                keyboardType: TextInputType.emailAddress,
                validator: Validators.email,
              ),
              const SizedBox(height: 16),
              NeumorphicTextField(
                labelText: AppStrings.timezone,
                controller: TextEditingController(text: _timezone),
                readOnly: true,
                onTap: _showTimezonePicker,
                suffixIcon: const Icon(Icons.arrow_drop_down_rounded),
              ),
              const SizedBox(height: 16),
              NeumorphicTextField(
                controller: _notesController,
                labelText: AppStrings.notes,
                maxLines: 4,
              ),
              const SizedBox(height: 32),
              ElevatedButton(
                onPressed: _save,
                child: Text(_isEdit ? AppStrings.save : AppStrings.add),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
