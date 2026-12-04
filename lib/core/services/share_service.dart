import 'package:share_plus/share_plus.dart';

import '../../features/products/domain/entities/product.dart';
import '../../features/products/domain/services/warranty_calculator.dart';
import '../utils/date_utils.dart';

/// Wraps the system share sheet.
class ShareService {
  const ShareService();

  Future<void> shareBillImage(
    String absolutePath, {
    required String productName,
  }) => SharePlus.instance.share(
    ShareParams(
      files: [XFile(absolutePath, mimeType: 'image/jpeg')],
      subject: 'Bill: $productName',
      text: 'Purchase bill for $productName',
    ),
  );

  Future<void> shareProduct(Product product, {required DateTime today}) {
    final calc = WarrantyCalculator(today);
    final lines = <String>[
      product.productName,
      if (product.category != null) 'Category: ${product.category!.label}',
      'Purchased: ${AppDateUtils.format(product.purchaseDate)}',
      'Warranty until: ${AppDateUtils.format(product.warrantyExpiryDate)}',
      'Status: ${calc.statusOf(product).label} (${calc.remainingText(product)})',
      if (product.sellerName != null) 'Seller: ${product.sellerName}',
      if (product.purchasePrice != null)
        'Price: ${product.purchasePrice!.toStringAsFixed(2)}',
      if (product.description != null) 'Notes: ${product.description}',
    ];
    return SharePlus.instance.share(
      ShareParams(text: lines.join('\n'), subject: product.productName),
    );
  }

  /// Shares a file. Pass [mimeType] so receiving apps store the file with
  /// the right type (without it Android sends `*/*`).
  Future<void> shareFile(
    String absolutePath, {
    String? subject,
    String? mimeType,
  }) => SharePlus.instance.share(
    ShareParams(
      files: [XFile(absolutePath, mimeType: mimeType)],
      subject: subject,
    ),
  );
}
