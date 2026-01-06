import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:siajad_mobile/core/color_values.dart';
import 'package:siajad_mobile/core/styles.dart';
import 'package:siajad_mobile/l10n/l10n.dart';
import 'package:siajad_mobile/util/extensions.dart';
import 'package:url_launcher/url_launcher.dart';
// import 'package:siajad_mobile/widgets/custom_network_image.dart'; // Dihapus karena menyebabkan error

class CustomAttachmentField extends StatefulWidget {
  const CustomAttachmentField({
    super.key,
    this.label,
    this.isOptional = true,
    this.message,
    this.onFilePicked,
    this.url,
    // Parameter baru untuk fitur Premium (Multi-file)
    this.files,
    this.onAddFile,
  });

  final String? label;
  final String? message;
  final bool isOptional;
  final void Function(XFile?)? onFilePicked;
  final String? url;
  
  // Parameter opsional baru
  final List<String>? files;
  final Function()? onAddFile;

  @override
  State<CustomAttachmentField> createState() => _CustomAttachmentFieldState();
}

class _CustomAttachmentFieldState extends State<CustomAttachmentField> {
  // Mode Single File (Legacy)
  XFile? _pickedFile;

  // Mode Multi File (Premium Logic)
  final bool isPro = false; // Hardcode status pro sementara (bisa diganti logic user nanti)
  final int maxFreeFiles = 1;

  void _pickFileLegacy() {
    FilePicker.platform.pickFiles().then((result) {
      if (result != null && result.files.isNotEmpty) {
        setState(() {
          _pickedFile = XFile(result.files.single.path!);
        });
        if (widget.onFilePicked != null) {
          widget.onFilePicked!(_pickedFile);
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    // Jika widget dipanggil dengan parameter 'files', gunakan Mode Multi-File (Premium)
    if (widget.files != null && widget.onAddFile != null) {
      return _buildMultiFileMode(context);
    }

    // Jika tidak, gunakan Mode Single-File (Legacy) agar tidak merusak halaman lain
    return _buildSingleFileMode(context);
  }

  // --- MODE MULTI FILE (FITUR BARU UNTUK PREMIUM) ---
  Widget _buildMultiFileMode(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.label != null) ...[
          Row(
            children: [
              Text(
                widget.label!,
                style: context.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              if (widget.isOptional) ...[
                const SizedBox(width: 4),
                Text(
                  '(Optional)',
                  style: context.textTheme.bodySmall?.copyWith(
                    color: ColorValues.base50,
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: 8),
        ],
        
        // Tampilan untuk file yang sudah ada (URL dari server) - Menggunakan Image.network standar
        if (widget.url != null && widget.url!.isNotEmpty) ...[
          Container(
            height: 150,
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: ColorValues.base40),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(
                widget.url!,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(
                  color: ColorValues.base40,
                  child: const Center(
                    child: Icon(Icons.broken_image, color: ColorValues.base50),
                  ),
                ),
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress == null) return child;
                  return const Center(child: CircularProgressIndicator());
                },
              ),
            ),
          ),
          const SizedBox(height: 8),
        ],

        // List File yang baru ditambahkan
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            ...widget.files!.map(
              (file) => Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.blue.shade50,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.blue),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Flexible(
                      child: Text(
                        file.split('/').last,
                        style: context.textTheme.bodySmall?.copyWith(
                          color: Colors.blue.shade900,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(width: 4),
                    Icon(
                      Icons.close,
                      size: 16,
                      color: Colors.blue.shade900,
                    ),
                  ],
                ),
              ),
            ),
            
            // Tombol Tambah dengan Logika Premium
            InkWell(
              onTap: () {
                // Cek batasan file untuk user gratis
                if (!isPro && widget.files!.length >= maxFreeFiles) {
                  _showUpgradeDialog(context);
                } else {
                  widget.onAddFile!();
                }
              },
              borderRadius: BorderRadius.circular(20),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: ColorValues.base100,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: ColorValues.base40),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.add,
                      size: 16,
                      color: ColorValues.base70,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      'Add File',
                      style: context.textTheme.bodySmall?.copyWith(
                        color: ColorValues.base70,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
        
        // Pesan Upsell (Iklan Premium)
        if (!isPro)
          Padding(
            padding: const EdgeInsets.only(top: 8.0),
            child: Row(
              children: [
                const Icon(Icons.lock_outline, size: 12, color: Colors.orange),
                const SizedBox(width: 4),
                Text(
                  'Free Limit: $maxFreeFiles file. Upgrade for unlimited.',
                  style: context.textTheme.bodySmall?.copyWith(
                    color: Colors.orange[800],
                    fontSize: 10,
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }

  // --- MODE SINGLE FILE (LEGACY - AGAR KODE LAMA TETAP JALAN) ---
  Widget _buildSingleFileMode(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.label != null)
          Row(
            children: [
              Text(
                widget.label!,
                style: context.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              if (widget.isOptional)
                Text(
                  ' (${context.l10n.optional})',
                  style: context.textTheme.bodySmall?.copyWith(
                    color: ColorValues.base70,
                  ),
                ),
            ],
          ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: GestureDetector(
                onTap: _pickFileLegacy,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: ColorValues.base40,
                    ),
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.attach_file,
                        color: ColorValues.base70,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            _pickedFile?.name ?? context.l10n.chooseFile,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: context.textTheme.bodySmall?.copyWith(
                              fontWeight: FontWeight.w500,
                              color: _pickedFile?.name == null
                                  ? ColorValues.base70
                                  : ColorValues.text50,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            if (_pickedFile == null && widget.url != null)
              GestureDetector(
                onTap: () async {
                  final url = Uri.parse(widget.url!);
                  if (!await launchUrl(url)) {
                    context.showSnackBar(message: 'Could not launch url', isSuccess: false);
                    return;
                  }
                },
                child: Text(
                  context.l10n.openFile,
                  style: context.textTheme.titleSmall?.copyWith(
                    color: Colors.blue,
                  ),
                ),
              ),
          ],
        ),
        if (widget.message != null)
          Text(
            widget.message!,
            style: context.textTheme.labelLarge?.copyWith(
              color: ColorValues.base70,
            ),
          ),
      ],
    );
  }

  // Dialog Upsell Premium
  void _showUpgradeDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Limit Reached'),
        content: const Text(
            'Free users can only upload 1 file per task. Upgrade to SIAJAD PRO to upload unlimited files!'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              // Tambahkan navigasi ke halaman pembayaran di sini nanti
            },
            child: const Text('Upgrade Now'),
          ),
        ],
      ),
    );
  }
}