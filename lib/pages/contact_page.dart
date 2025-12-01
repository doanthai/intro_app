import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

import '../l10n/gen/app_localizations.dart';
import '../services/news_repository.dart';
import '../theme/app_theme.dart';
import '../utils/layout_utils.dart';
import '../widgets/section_header.dart';

class ContactPage extends StatefulWidget {
  const ContactPage({super.key});

  @override
  State<ContactPage> createState() => _ContactPageState();
}

class _ContactPageState extends State<ContactPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _messageController = TextEditingController();
  final _nameFocusNode = FocusNode();
  bool _hasAutoFocused = false;
  bool _isSubmitting = false;

  @override
  void dispose() {
    _nameFocusNode.dispose();
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  Future<void> _submitForm() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isSubmitting = true);

    try {
      final repository = Provider.of<NewsRepository>(context, listen: false);
      final firestore = repository.firestore;

      if (firestore != null) {
        await firestore.collection('contact_submissions').add({
          'name': _nameController.text.trim(),
          'email': _emailController.text.trim(),
          'phone': _phoneController.text.trim(),
          'message': _messageController.text.trim(),
          'createdAt': FieldValue.serverTimestamp(),
          'status': 'new',
        });
      }

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(AppLocalizations.of(context).contactFormSuccess),
            backgroundColor: Colors.green,
          ),
        );
        _formKey.currentState!.reset();
        _nameController.clear();
        _emailController.clear();
        _phoneController.clear();
        _messageController.clear();
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(AppLocalizations.of(context).contactFormError),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isSubmitting = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final padding = responsivePadding(context, vertical: 32);
    final maxWidth = constrainedWidth(context);

    final infoItems = [
      _ContactItem(
        label: l10n.contactHotline,
        value: '0366 333 168',
        icon: Icons.phone,
        uri: Uri.parse('tel:0366333168'),
      ),
      _ContactItem(
        label: l10n.contactEmail,
        value: 'info@quockhanhuniform.com',
        icon: Icons.mail,
        uri: Uri.parse('mailto:info@quockhanhuniform.com'),
      ),
      _ContactItem(
        label: l10n.contactAddress,
        value: 'Số 3, Tổ 4, Phường Phúc Lợi, Long Biên, Hà Nội',
        icon: Icons.location_on,
        uri: Uri.parse(
          'https://maps.google.com/?q=Quoc+Khanh+Uniform+Phuc+Loi',
        ),
      ),
      _ContactItem(
        label: l10n.contactHours,
        value: l10n.contactHoursValue,
        icon: Icons.access_time,
      ),
    ];

    if (!_hasAutoFocused) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          _hasAutoFocused = true;
          FocusScope.of(context).requestFocus(_nameFocusNode);
        }
      });
    }

    return SingleChildScrollView(
      padding: padding,
      child: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: maxWidth),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SectionHeader(
                title: l10n.contactTitle,
                subtitle: l10n.contactSubtitle,
              ),
              const SizedBox(height: 24),
              Wrap(
                spacing: 24,
                runSpacing: 24,
                children: infoItems
                    .map((item) => _ContactTile(item: item))
                    .toList(),
              ),
              const SizedBox(height: 48),
              _ContactForm(
                formKey: _formKey,
                nameController: _nameController,
                emailController: _emailController,
                phoneController: _phoneController,
                messageController: _messageController,
                isSubmitting: _isSubmitting,
                onSubmit: _submitForm,
                nameFocusNode: _nameFocusNode,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ContactItem {
  const _ContactItem({
    required this.label,
    required this.value,
    required this.icon,
    this.uri,
  });

  final String label;
  final String value;
  final IconData icon;
  final Uri? uri;
}

class _ContactTile extends StatelessWidget {
  const _ContactTile({required this.item});

  final _ContactItem item;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tile = Container(
      width: 280,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.black.withOpacity(0.05)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 12,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(item.icon, color: BrandColors.flame),
          const SizedBox(height: 12),
          Text(
            item.label,
            style: theme.textTheme.labelLarge?.copyWith(
              color: theme.colorScheme.outline,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            item.value,
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
              height: 1.3,
            ),
          ),
        ],
      ),
    );

    if (item.uri == null) return tile;
    return InkWell(
      borderRadius: BorderRadius.circular(24),
      onTap: () => _launchUri(context, item.uri!),
      child: tile,
    );
  }
}

Future<void> _launchUri(BuildContext context, Uri uri) async {
  if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('Cannot open ${uri.toString()}')));
  }
}

class _ContactForm extends StatelessWidget {
  const _ContactForm({
    required this.formKey,
    required this.nameController,
    required this.emailController,
    required this.phoneController,
    required this.messageController,
    required this.isSubmitting,
    required this.onSubmit,
    required this.nameFocusNode,
  });

  final GlobalKey<FormState> formKey;
  final TextEditingController nameController;
  final TextEditingController emailController;
  final TextEditingController phoneController;
  final TextEditingController messageController;
  final bool isSubmitting;
  final VoidCallback onSubmit;
  final FocusNode nameFocusNode;

  bool _isValidEmail(String value) {
    final trimmed = value.trim();
    final emailRegex = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
    return emailRegex.hasMatch(trimmed);
  }

  bool _isValidPhone(String value) {
    final digitsOnly = value.replaceAll(RegExp(r'\D'), '');
    // Cho phép số Việt Nam và quốc tế: tối thiểu 8, tối đa 15 chữ số.
    return digitsOnly.length >= 8 && digitsOnly.length <= 15;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(32),
        border: Border.all(color: Colors.black.withOpacity(0.08)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Form(
        key: formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.contactFormTitle,
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w700,
                color: BrandColors.flame,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              l10n.contactFormSubtitle,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.outline,
              ),
            ),
            const SizedBox(height: 32),
            TextFormField(
              controller: nameController,
              focusNode: nameFocusNode,
              decoration: InputDecoration(
                labelText: l10n.contactFormName,
                hintText: l10n.contactFormNameHint,
                prefixIcon: const Icon(Icons.person_outline),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return l10n.contactFormNameRequired;
                }
                return null;
              },
            ),
            const SizedBox(height: 20),
            TextFormField(
              controller: emailController,
              keyboardType: TextInputType.emailAddress,
              decoration: InputDecoration(
                labelText: l10n.contactFormEmail,
                hintText: l10n.contactFormEmailHint,
                prefixIcon: const Icon(Icons.email_outlined),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return l10n.contactFormEmailRequired;
                }
                if (!_isValidEmail(value)) {
                  return l10n.contactFormEmailInvalid;
                }
                return null;
              },
            ),
            const SizedBox(height: 20),
            TextFormField(
              controller: phoneController,
              keyboardType: TextInputType.phone,
              decoration: InputDecoration(
                labelText: l10n.contactFormPhone,
                hintText: l10n.contactFormPhoneHint,
                prefixIcon: const Icon(Icons.phone_outlined),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return l10n.contactFormPhoneRequired;
                }
                if (!_isValidPhone(value)) {
                  return l10n.contactFormPhoneInvalid;
                }
                return null;
              },
            ),
            const SizedBox(height: 20),
            TextFormField(
              controller: messageController,
              maxLines: 5,
              decoration: InputDecoration(
                labelText: l10n.contactFormMessage,
                hintText: l10n.contactFormMessageHint,
                alignLabelWithHint: true,
                prefixIcon: const Padding(
                  padding: EdgeInsets.only(bottom: 80),
                  child: Icon(Icons.message_outlined),
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return l10n.contactFormMessageRequired;
                }
                return null;
              },
            ),
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: isSubmitting ? null : onSubmit,
                style: ElevatedButton.styleFrom(
                  backgroundColor: BrandColors.flame,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 18),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  elevation: 0,
                ),
                child: isSubmitting
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            Colors.white,
                          ),
                        ),
                      )
                    : Text(
                        l10n.contactFormSubmit,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
