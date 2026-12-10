import '../../../../core/entities/localized_text.dart';
import '../../domain/entities/category_entity.dart';

/// Built-in categories. Used:
/// - as the instant fallback before Firestore answers (and when offline),
/// - to create the Firestore `categories` collection the first time.
const kDefaultCategories = <CategoryEntity>[
  CategoryEntity(
    id: 'jubah',
    order: 1,
    name: LocalizedText(en: 'Jubah', ar: 'جلابيات', my: 'Jubah'),
  ),
  CategoryEntity(
    id: 'abaya',
    order: 2,
    name: LocalizedText(en: 'Abaya', ar: 'عبايات', my: 'Abaya'),
  ),
  CategoryEntity(
    id: 'kurta',
    order: 3,
    name: LocalizedText(en: 'Kurta', ar: 'كورتا', my: 'Kurta'),
  ),
  CategoryEntity(
    id: 'kopiah-songkok',
    order: 4,
    name: LocalizedText(
        en: 'Kopiah & Songkok', ar: 'طواقي', my: 'Kopiah & Songkok'),
  ),
  CategoryEntity(
    id: 'perfume',
    order: 5,
    name: LocalizedText(en: 'Perfume', ar: 'عطور', my: 'Minyak wangi'),
  ),
  CategoryEntity(
    id: 'sejadah',
    order: 6,
    name: LocalizedText(en: 'Prayer mats', ar: 'سجاد الصلاة', my: 'Sejadah'),
  ),
  CategoryEntity(
    id: 'haji-umrah',
    order: 7,
    name: LocalizedText(
        en: 'Hajj & Umrah', ar: 'الحج والعمرة', my: 'Haji & Umrah'),
  ),
  CategoryEntity(
    id: 'accessories',
    order: 8,
    name: LocalizedText(en: 'Accessories', ar: 'إكسسوارات', my: 'Aksesori'),
  ),
];
