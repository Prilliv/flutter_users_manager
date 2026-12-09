import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/user.dart';
import '../services/api_service.dart';
import 'create_edit_screen.dart';

class DetailScreen extends StatefulWidget {
  final User user;

  const DetailScreen({super.key, required this.user});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  late User _user;
  final ApiService _apiService = ApiService();
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _user = widget.user;
    if (_user.id != null) {
      _loadFullUser();
    }
  }

  Future<void> _loadFullUser() async {
    setState(() => _isLoading = true);
    try {
      final fullUser = await _apiService.getUser(_user.id!);
      setState(() {
        _user = fullUser;
        _isLoading = false;
      });
    } catch (e) {
      setState(() => _isLoading = false);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Не вдалося завантажити повні дані: $e')),
        );
      }
    }
  }

  Future<void> _openMap() async {
    final lat = _user.address?.geo?.lat ?? '0';
    final lng = _user.address?.geo?.lng ?? '0';
    final url = Uri.parse('https://www.google.com/maps/search/?api=1&query=$lat,$lng');
    if (await canLaunchUrl(url)) {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    } else {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Не вдалося відкрити карту')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_user.name),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () async {
              final result = await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => CreateEditScreen(user: _user),
                ),
              );
              if (result == true) {
                Navigator.pop(context, true);
              }
            },
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildInfoRow('Ім\'я', _user.name),
                  _buildInfoRow('Email', _user.email),
                  _buildInfoRow('Телефон', _user.phone),
                  if (_user.username != null) _buildInfoRow('Username', _user.username!),
                  if (_user.website != null) _buildInfoRow('Website', _user.website!),
                  const SizedBox(height: 16),
                  if (_user.address != null) ...[
                    const Text('Адреса', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    _buildInfoRow('Вулиця', _user.address!.street),
                    if (_user.address!.suite != null) _buildInfoRow('Suite', _user.address!.suite!),
                    _buildInfoRow('Місто', _user.address!.city),
                    _buildInfoRow('Індекс', _user.address!.zipcode),
                    if (_user.address!.geo != null) ...[
                      const SizedBox(height: 8),
                      _buildInfoRow('Широта', _user.address!.geo!.lat),
                      _buildInfoRow('Довгота', _user.address!.geo!.lng),
                      const SizedBox(height: 8),
                      ElevatedButton.icon(
                        onPressed: _openMap,
                        icon: const Icon(Icons.map),
                        label: const Text('Відкрити на карті'),
                      ),
                    ],
                  ],
                  if (_user.company != null) ...[
                    const SizedBox(height: 16),
                    const Text('Компанія', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    _buildInfoRow('Назва', _user.company!.name),
                    if (_user.company!.catchPhrase != null)
                      _buildInfoRow('Catch Phrase', _user.company!.catchPhrase!),
                    if (_user.company!.bs != null) _buildInfoRow('BS', _user.company!.bs!),
                  ],
                ],
              ),
            ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(
              '$label:',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }
}
