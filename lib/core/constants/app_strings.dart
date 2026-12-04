/// User-facing strings, kept in one place for consistency and future
/// localization.
abstract final class AppStrings {
  // Navigation
  static const dashboard = 'Dashboard';
  static const products = 'Products';
  static const warranty = 'Warranty';
  static const settings = 'Settings';
  static const addProduct = 'Add Product';
  static const editProduct = 'Edit Product';

  // Dashboard
  static const totalProducts = 'Total Products';
  static const activeWarranties = 'Active';
  static const expiringSoon = 'Expiring Soon';
  static const expiringThisMonth = 'This Month';
  static const expired = 'Expired';
  static const upcomingExpirations = 'Upcoming Expirations';
  static const recentPurchases = 'Recently Added';
  static const viewAll = 'View all';
  static const totalValue = 'Total value';

  // Form
  static const productName = 'Product name';
  static const purchaseDate = 'Purchase date';
  static const warrantyExpiryDate = 'Warranty expiry date';
  static const category = 'Category';
  static const sellerName = 'Store / seller name';
  static const purchasePrice = 'Purchase price';
  static const description = 'Description / notes';
  static const billPhoto = 'Purchase bill photo';
  static const warrantyDuration = 'Warranty duration';
  static const save = 'Save';
  static const saveChanges = 'Save changes';
  static const camera = 'Camera';
  static const gallery = 'Gallery';
  static const replace = 'Replace';
  static const remove = 'Remove';
  static const addBillPhoto = 'Add a photo of the purchase bill';
  static const productSaved = 'Product saved';
  static const productUpdated = 'Product updated';
  static const selectDate = 'Select date';
  static const none = 'None';

  // Validation
  static const nameRequired = 'Product name is required';
  static const purchaseDateRequired = 'Purchase date is required';
  static const expiryDateRequired = 'Warranty expiry date is required';
  static const expiryBeforePurchase =
      'Expiry date cannot be earlier than the purchase date';
  static const billRequired = 'Please add a photo of the purchase bill';
  static const invalidPrice = 'Enter a valid price (0 or more)';

  // List / search / filter
  static const searchHint = 'Search products';
  static const filters = 'Filters';
  static const sort = 'Sort';
  static const apply = 'Apply';
  static const clearAll = 'Clear all';
  static const status = 'Status';
  static const expiryMonth = 'Expiry month';
  static const customRange = 'Custom date range';
  static const allMonths = 'All months';
  static const all = 'All';
  static const noProductsTitle = 'No products yet';
  static const noProductsMessage =
      'Add your first purchase to start tracking its warranty.';
  static const noMatchesTitle = 'No matching products';
  static const noMatchesMessage =
      'Try a different search or clear the filters.';

  // Details
  static const purchased = 'Purchased';
  static const expires = 'Expires';
  static const remaining = 'Remaining';
  static const seller = 'Seller';
  static const price = 'Price';
  static const notes = 'Notes';
  static const viewBill = 'View bill';
  static const shareBill = 'Share bill';
  static const shareDetails = 'Share details';
  static const edit = 'Edit';
  static const delete = 'Delete';
  static const deleteTitle = 'Delete product?';
  static const deleteMessage =
      'This permanently removes the product and its bill photo from this device.';
  static const cancel = 'Cancel';
  static const productDeleted = 'Product deleted';
  static const productNotFound = 'This product no longer exists.';

  // Settings
  static const appearance = 'Appearance';
  static const theme = 'Theme';
  static const themeSystem = 'System';
  static const themeLight = 'Light';
  static const themeDark = 'Dark';
  static const notifications = 'Notifications';
  static const warrantyReminders = 'Warranty reminders';
  static const remindersSubtitle = 'Remind me 1 day before a warranty expires';
  static const notificationsDenied =
      'Notification permission was denied. Enable it in system settings.';
  static const backup = 'Backup & restore';
  static const exportBackup = 'Export backup';
  static const exportBackupSubtitle =
      'Save all products and bill photos to a file';
  static const importBackup = 'Import backup';
  static const importBackupSubtitle = 'Restore products from a backup file';
  static const backupExported = 'Backup ready';
  static const backupSaved = 'Backup saved';
  static const saveToDevice = 'Save to device';
  static const saveToDeviceSubtitle = 'Choose a folder, e.g. Downloads';
  static const shareBackup = 'Share';
  static const shareBackupSubtitle =
      'Send to Drive, email, chat or another app';
  static const notABackupFile =
      'Please choose the .zip backup file exported from Warranty Tracker.';
  static const importConfirm =
      'Products from the backup will be added. Products with the same ID on '
      'this device will be replaced by the backup copy.';
  static String backupImported(int count) => 'Restored $count products';
  static const about = 'About';
  static const offlineNote = 'All data is stored only on this device.';

  // Generic
  static const somethingWentWrong = 'Something went wrong';
  static const retry = 'Retry';
}
