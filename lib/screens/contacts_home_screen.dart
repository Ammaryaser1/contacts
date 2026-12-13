import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import '../core/constants/app_assets.dart';
import '../core/constants/app_colors.dart';
import '../core/constants/app_strings.dart';
import '../core/theme/app_text_styles.dart';
import '../models/contact_model.dart';
import '../widgets/contact_card.dart';
import 'add_contact_bottom_sheet.dart';

class ContactsHomeScreen extends StatefulWidget {
  const ContactsHomeScreen({super.key});

  @override
  State<ContactsHomeScreen> createState() => _ContactsHomeScreenState();
}

class _ContactsHomeScreenState extends State<ContactsHomeScreen> {
  static const int maxContacts = 6;
  final List<ContactModel> _contacts = [];

  Future<void> _openAddSheet() async {
    if (_contacts.length >= maxContacts) return;
    final ContactModel? newContact = await showModalBottomSheet<ContactModel>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const AddContactBottomSheet(),
    );
    if (newContact != null) {
      setState(() {
        _contacts.add(newContact);
      });
    }
  }

  void _deleteContact(String id) {
    setState(() {
      _contacts.removeWhere((item) => item.id == id);
    });
  }

  void _deleteAllContacts() {
    setState(() {
      _contacts.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    final bool isFull = _contacts.length >= maxContacts;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        title: Image.asset(
          AppAssets.routeLogo,
          height: 32,
          fit: BoxFit.contain,
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: _contacts.isEmpty
            ? Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Lottie.asset(
                AppAssets.emptyListAnimation,
                width: 240,
                height: 240,
              ),
              const SizedBox(height: 16),
              const Text(
                AppStrings.emptyTitle,
                textAlign: TextAlign.center,
                style: AppTextStyles.screenTitle,
              ),
            ],
          ),
        )
            : GridView.builder(
          padding: const EdgeInsets.only(top: 8, bottom: 90),
          itemCount: _contacts.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 0.68,
          ),
          itemBuilder: (_, index) {
            final contact = _contacts[index];
            return ContactCard(
              contact: contact,
              onDelete: () => _deleteContact(contact.id),
            );
          },
        ),
      ),
      floatingActionButton: _contacts.isEmpty
          ? FloatingActionButton(
        onPressed: _openAddSheet,
        backgroundColor: AppColors.accent,
        foregroundColor: AppColors.textDark,
        child: const Icon(Icons.add),
      )
          : Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          FloatingActionButton(
            heroTag: 'delete_all',
            onPressed: _deleteAllContacts,
            backgroundColor: AppColors.danger,
            foregroundColor: AppColors.textLight,
            child: const Icon(Icons.delete),
          ),
          if (!isFull) ...[
            const SizedBox(height: 12),
            FloatingActionButton(
              heroTag: 'add_contact',
              onPressed: _openAddSheet,
              backgroundColor: AppColors.accent,
              foregroundColor: AppColors.textDark,
              child: const Icon(Icons.add),
            ),
          ],
        ],
      ),
    );
  }
}