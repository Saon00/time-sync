import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:timesync/app/constants/strings.dart';
import 'package:timesync/core/models/client_model.dart';
import 'package:timesync/core/models/meeting_model.dart';
import 'package:timesync/core/utils/datetime_formatters.dart';
import 'package:timesync/core/utils/responsive.dart';
import 'package:timesync/core/utils/validators.dart';
import 'package:timesync/core/widgets/neumorphic_textfield.dart';
import 'package:timesync/features/clients/data/clients_repository.dart';
import 'package:timesync/features/meetings/data/meetings_repository.dart';

class MeetingFormPage extends StatefulWidget {
  const MeetingFormPage({super.key});

  @override
  State<MeetingFormPage> createState() => _MeetingFormPageState();
}

class _MeetingFormPageState extends State<MeetingFormPage> {
  final _formKey = GlobalKey<FormState>();
  final _repository = MeetingsRepository();
  final _clientsRepo = ClientsRepository();
  
  late final TextEditingController _titleController;
  late final TextEditingController _locationController;
  late final TextEditingController _notesController;
  
  DateTime _startDateTime = DateTime.now();
  int _durationMinutes = 30;
  String _meetingType = 'Call';
  String? _selectedClientId;
  bool _isEdit = false;
  MeetingModel? _meeting;

  @override
  void initState() {
    super.initState();
    final args = Get.arguments;
    
    if (args is MeetingModel) {
      _meeting = args;
      _isEdit = true;
      _titleController = TextEditingController(text: _meeting!.title);
      _locationController = TextEditingController(text: _meeting!.locationOrLink ?? '');
      _notesController = TextEditingController(text: _meeting!.notes ?? '');
      _startDateTime = _meeting!.startDateTime;
      _durationMinutes = _meeting!.durationMinutes;
      _meetingType = _meeting!.meetingType;
      _selectedClientId = _meeting!.clientId;
    } else if (args is Map && args.containsKey('clientId')) {
      _selectedClientId = args['clientId'] as String;
      _titleController = TextEditingController();
      _locationController = TextEditingController();
      _notesController = TextEditingController();
    } else {
      _titleController = TextEditingController();
      _locationController = TextEditingController();
      _notesController = TextEditingController();
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _locationController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    if (_selectedClientId == null) {
      Get.snackbar('Error', 'Please select a client');
      return;
    }

    try {
      if (_isEdit) {
        await _repository.updateMeeting(
          id: _meeting!.id,
          clientId: _selectedClientId!,
          title: _titleController.text.trim(),
          startDateTime: _startDateTime,
          durationMinutes: _durationMinutes,
          meetingType: _meetingType,
          locationOrLink: _locationController.text.trim().isEmpty ? null : _locationController.text.trim(),
          notes: _notesController.text.trim().isEmpty ? null : _notesController.text.trim(),
        );
      } else {
        await _repository.createMeeting(
          clientId: _selectedClientId!,
          title: _titleController.text.trim(),
          startDateTime: _startDateTime,
          durationMinutes: _durationMinutes,
          meetingType: _meetingType,
          locationOrLink: _locationController.text.trim().isEmpty ? null : _locationController.text.trim(),
          notes: _notesController.text.trim().isEmpty ? null : _notesController.text.trim(),
        );
      }
      Get.back();
      Get.snackbar('Success', _isEdit ? 'Meeting updated' : 'Meeting created');
    } catch (e) {
      Get.snackbar('Error', 'Failed to save meeting');
    }
  }

  Future<void> _pickDateTime() async {
    final date = await showDatePicker(
      context: context,
      initialDate: _startDateTime,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    
    if (date == null) return;
    
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(_startDateTime),
    );
    
    if (time == null) return;
    
    setState(() {
      _startDateTime = DateTime(date.year, date.month, date.day, time.hour, time.minute);
    });
  }

  void _showClientPicker() {
    final clients = _clientsRepo.getAllClients();
    
    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('Select Client', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
            const SizedBox(height: 16),
            ...clients.map((client) => ListTile(
              title: Text(client.name),
              subtitle: Text(client.company ?? ''),
              selected: client.id == _selectedClientId,
              onTap: () {
                setState(() => _selectedClientId = client.id);
                Navigator.pop(context);
              },
            )),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final padding = Responsive.getPagePadding(context);
    final selectedClient = _selectedClientId != null ? _clientsRepo.getClient(_selectedClientId!) : null;

    return Scaffold(
      appBar: AppBar(
        title: Text(_isEdit ? AppStrings.editMeeting : AppStrings.addMeeting),
      ),
      body: SingleChildScrollView(
        padding: padding,
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              NeumorphicTextField(
                controller: _titleController,
                labelText: AppStrings.meetingTitle,
                validator: Validators.required,
              ),
              const SizedBox(height: 16),
              NeumorphicTextField(
                labelText: AppStrings.selectClient,
                controller: TextEditingController(text: selectedClient?.name ?? ''),
                readOnly: true,
                onTap: _showClientPicker,
                suffixIcon: const Icon(Icons.arrow_drop_down_rounded),
              ),
              const SizedBox(height: 16),
              NeumorphicTextField(
                labelText: AppStrings.startDateTime,
                controller: TextEditingController(text: DateTimeFormatters.formatDateTime(_startDateTime)),
                readOnly: true,
                onTap: _pickDateTime,
                suffixIcon: const Icon(Icons.calendar_today_rounded),
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<int>(
                value: _durationMinutes,
                decoration: const InputDecoration(labelText: 'Duration'),
                items: [15, 30, 45, 60, 90, 120].map((mins) => DropdownMenuItem(
                  value: mins,
                  child: Text(DateTimeFormatters.formatDuration(mins)),
                )).toList(),
                onChanged: (val) => setState(() => _durationMinutes = val!),
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                value: _meetingType,
                decoration: const InputDecoration(labelText: 'Meeting Type'),
                items: ['Call', 'Zoom', 'On-site', 'Custom'].map((type) => DropdownMenuItem(
                  value: type,
                  child: Text(type),
                )).toList(),
                onChanged: (val) => setState(() => _meetingType = val!),
              ),
              const SizedBox(height: 16),
              NeumorphicTextField(
                controller: _locationController,
                labelText: AppStrings.locationOrLink,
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
