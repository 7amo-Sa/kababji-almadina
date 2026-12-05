import 'package:flutter/material.dart';

/// تنسيق السعر (يعرض الرقم الصحيح بدون كسور، والعشري مثل 39.5 كما هو)
String formatEgp(num value) {
  if (value % 1 == 0) {
    return value.toInt().toString();
  }
  return value.toString();
}

/// بيانات المطعم الأساسية — يمكنك تعديلها من هنا بسهولة.
class RestaurantInfo {
  static const String name = 'كبابجي المدينة';
  static const String tagline = 'أصل المشويات على الفحم • طعم بلدي أصيل';
  static const String workingHours = 'يومياً من 12 ظهراً حتى 2 صباحاً';
  static const List<String> phones = [
    '01281399990',
    '01127907902',
    '01009988067',
    '0221850337',
  ];
  static const String complaintsPhone = '01061555038';
  static const String address =
      'شارع العشرين - ناصية محمد عباس - أمام مسجد التقوى - عين شمس الشرقية';
  static const String serviceNote = 'صالة • تيك أواي • دليفري';
}

class MenuCategory {
  const MenuCategory({
    required this.id,
    required this.title,
    required this.icon,
  });

  final String id;
  final String title;
  final IconData icon;
}

class PriceOption {
  const PriceOption({
    required this.price,
    this.label,
  });

  /// السعر بالجنيه المصري
  final num price;

  /// مثل: صغيرة، وسط، كبيرة (اتركه null للصنف ذو السعر الواحد)
  final String? label;

  String get formattedPrice => formatEgp(price);
}

class MenuItem {
  const MenuItem({
    required this.id,
    required this.categoryId,
    required this.name,
    required this.description,
    required this.options,
    this.isPopular = false,
  });

  final String id;
  final String categoryId;
  final String name;
  final String description;
  final List<PriceOption> options;
  final bool isPopular;
}

/// أقسام المنيو
const List<MenuCategory> menuCategories = [
  MenuCategory(
    id: 'grills',
    title: 'المشويات',
    icon: Icons.local_fire_department_rounded,
  ),
  MenuCategory(
    id: 'meals',
    title: 'الوجبات',
    icon: Icons.dinner_dining_rounded,
  ),
  MenuCategory(
    id: 'sandwiches',
    title: 'الساندوتشات',
    icon: Icons.lunch_dining_rounded,
  ),
  MenuCategory(
    id: 'tagines',
    title: 'الطواجن',
    icon: Icons.soup_kitchen_rounded,
  ),
  MenuCategory(
    id: 'appetizers',
    title: 'المقبلات',
    icon: Icons.tapas_rounded,
  ),
  MenuCategory(
    id: 'pastries',
    title: 'المعجنات',
    icon: Icons.rice_bowl_rounded,
  ),
  MenuCategory(
    id: 'salads',
    title: 'السلطات',
    icon: Icons.eco_rounded,
  ),
  MenuCategory(
    id: 'drinks',
    title: 'المشروبات',
    icon: Icons.local_drink_rounded,
  ),
];

/// أصناف المنيو المطابقة لقائمة كبابجي المدينة
const List<MenuItem> menuItems = [
  // المشويات
  MenuItem(
    id: 'reyash',
    categoryId: 'grills',
    name: 'ريش',
    description: 'ريش مشوية على الفحم',
    isPopular: true,
    options: [PriceOption(price: 330)],
  ),
  MenuItem(
    id: 'kebab',
    categoryId: 'grills',
    name: 'كباب',
    description: 'كباب مشوي على الفحم',
    isPopular: true,
    options: [PriceOption(price: 300)],
  ),
  MenuItem(
    id: 'kebda_qalb_makhasi',
    categoryId: 'grills',
    name: 'كبدة وقلب ومخاصي',
    description: 'تشكيلة مشوية على الفحم',
    options: [PriceOption(price: 260)],
  ),
  MenuItem(
    id: 'mix_kebab_kofta',
    categoryId: 'grills',
    name: 'مشكل كباب وكفتة',
    description: 'توليفة كباب وكفتة على الفحم',
    isPopular: true,
    options: [PriceOption(price: 270)],
  ),
  MenuItem(
    id: 'kofta_dani',
    categoryId: 'grills',
    name: 'كفتة ضاني',
    description: 'كفتة لحم ضاني مشوية على الفحم',
    options: [PriceOption(price: 240)],
  ),
  MenuItem(
    id: 'tarb_dani',
    categoryId: 'grills',
    name: 'طرب ضاني',
    description: 'طرب ضاني مشوي على الفحم',
    options: [PriceOption(price: 250)],
  ),
  MenuItem(
    id: 'sogoq_dani',
    categoryId: 'grills',
    name: 'سجق ضاني',
    description: 'سجق ضاني مشوي على الفحم',
    options: [PriceOption(price: 190)],
  ),
  MenuItem(
    id: 'moza_dani',
    categoryId: 'grills',
    name: 'موزة ضاني',
    description: 'موزة ضاني مشوية',
    options: [PriceOption(price: 110)],
  ),
  MenuItem(
    id: 'kofta_kandoz',
    categoryId: 'grills',
    name: 'كفتة كندوز',
    description: 'كفتة لحم كندوز مشوية على الفحم',
    options: [PriceOption(price: 160)],
  ),
  MenuItem(
    id: 'tarb_kandoz',
    categoryId: 'grills',
    name: 'طرب كندوز',
    description: 'طرب كندوز مشوي على الفحم',
    options: [PriceOption(price: 170)],
  ),
  MenuItem(
    id: 'farkha_shish',
    categoryId: 'grills',
    name: 'فرخة شيش',
    description: 'فرخة شيش مشوية على الفحم',
    options: [PriceOption(price: 100)],
  ),
  MenuItem(
    id: 'shish_tawook',
    categoryId: 'grills',
    name: 'شيش طاووق',
    description: 'شيش طاووق مشوي على الفحم',
    options: [PriceOption(price: 180)],
  ),
  MenuItem(
    id: 'hamam_mahshi',
    categoryId: 'grills',
    name: 'حمام محشي',
    description: 'حمام محشي على الطريقة المصرية',
    options: [PriceOption(price: 50)],
  ),
  MenuItem(
    id: 'hamam_mashwi',
    categoryId: 'grills',
    name: 'حمام مشوي',
    description: 'حمام مشوي على الفحم',
    options: [PriceOption(price: 48)],
  ),

  // الوجبات
  MenuItem(
    id: 'meal_kofta',
    categoryId: 'meals',
    name: 'وجبة الكفتة',
    description: '1/4 كفتة + أرز أو مكرونة أو بطاطس (سلطة + طحينة + عيش + كانز بيبسي)',
    isPopular: true,
    options: [PriceOption(price: 60)],
  ),
  MenuItem(
    id: 'meal_tarb',
    categoryId: 'meals',
    name: 'وجبة الطرب',
    description: '1/4 طرب + أرز أو مكرونة أو بطاطس (سلطة + طحينة + عيش + كانز بيبسي)',
    options: [PriceOption(price: 62)],
  ),
  MenuItem(
    id: 'meal_kofta_tarb',
    categoryId: 'meals',
    name: 'وجبة الكفتة والطرب',
    description: '1/4 كفتة وطرب + أرز أو مكرونة أو بطاطس (سلطة + طحينة + عيش + كانز بيبسي)',
    options: [PriceOption(price: 64)],
  ),
  MenuItem(
    id: 'meal_farakh_shish',
    categoryId: 'meals',
    name: 'وجبة الفراخ الشيش',
    description: '1/2 فراخ شيش + أرز أو مكرونة أو بطاطس (سلطة + طحينة + عيش + كانز بيبسي)',
    isPopular: true,
    options: [PriceOption(price: 68)],
  ),
  MenuItem(
    id: 'meal_shish_tawook',
    categoryId: 'meals',
    name: 'وجبة الشيش طاووق',
    description: '1/4 شيش طاووق + أرز أو مكرونة أو بطاطس (سلطة + طحينة + عيش + كانز بيبسي)',
    options: [PriceOption(price: 63)],
  ),
  MenuItem(
    id: 'meal_sogoq',
    categoryId: 'meals',
    name: 'وجبة السجق',
    description: '1/4 سجق + أرز أو مكرونة أو بطاطس (سلطة + طحينة + عيش + كانز بيبسي)',
    options: [PriceOption(price: 68)],
  ),
  MenuItem(
    id: 'meal_shish_kofta',
    categoryId: 'meals',
    name: 'وجبة الشيش طاووق والكفتة',
    description: '1/8 كفتة + 1/8 شيش طاووق + أرز أو مكرونة أو بطاطس (سلطة + طحينة + عيش + كانز بيبسي)',
    options: [PriceOption(price: 62)],
  ),
  MenuItem(
    id: 'meal_shish_tarb',
    categoryId: 'meals',
    name: 'وجبة الشيش طاووق والطرب',
    description: '1/8 طرب + 1/8 شيش طاووق + أرز أو مكرونة أو بطاطس (سلطة + طحينة + عيش + كانز بيبسي)',
    options: [PriceOption(price: 64)],
  ),
  MenuItem(
    id: 'meal_shish_sogoq',
    categoryId: 'meals',
    name: 'وجبة الشيش طاووق والسجق',
    description: '1/8 سجق + 1/8 شيش طاووق + أرز أو مكرونة أو بطاطس (سلطة + طحينة + عيش + كانز بيبسي)',
    options: [PriceOption(price: 65)],
  ),
  MenuItem(
    id: 'meal_sogoq_kofta',
    categoryId: 'meals',
    name: 'وجبة السجق والكفتة',
    description: '1/8 سجق + 1/8 كفتة + أرز أو مكرونة أو بطاطس (سلطة + طحينة + عيش + كانز بيبسي)',
    options: [PriceOption(price: 64)],
  ),
  MenuItem(
    id: 'meal_sogoq_tarb',
    categoryId: 'meals',
    name: 'وجبة السجق والطرب',
    description: '1/8 سجق + 1/8 طرب + أرز أو مكرونة أو بطاطس (سلطة + طحينة + عيش + كانز بيبسي)',
    options: [PriceOption(price: 66)],
  ),

  // الساندوتشات
  MenuItem(
    id: 'sand_kebab',
    categoryId: 'sandwiches',
    name: 'ساندوتش كباب',
    description: 'كباب مشوي على الفحم',
    isPopular: true,
    options: [PriceOption(price: 39.5)],
  ),
  MenuItem(
    id: 'sand_kofta_dani',
    categoryId: 'sandwiches',
    name: 'ساندوتش كفتة ضاني',
    description: 'كفتة ضاني مشوية على الفحم',
    options: [PriceOption(price: 32)],
  ),
  MenuItem(
    id: 'sand_tarb_dani',
    categoryId: 'sandwiches',
    name: 'ساندوتش طرب ضاني',
    description: 'طرب ضاني مشوي على الفحم',
    options: [PriceOption(price: 33.5)],
  ),
  MenuItem(
    id: 'sand_kofta_kandoz',
    categoryId: 'sandwiches',
    name: 'ساندوتش كفتة كندوز',
    description: 'كفتة كندوز مشوية على الفحم',
    options: [PriceOption(price: 13)],
  ),
  MenuItem(
    id: 'sand_tarb_kandoz',
    categoryId: 'sandwiches',
    name: 'ساندوتش طرب كندوز',
    description: 'طرب كندوز مشوي على الفحم',
    options: [PriceOption(price: 24)],
  ),
  MenuItem(
    id: 'sand_shish',
    categoryId: 'sandwiches',
    name: 'ساندوتش شيش طاووق',
    description: 'شيش طاووق مشوي على الفحم',
    options: [PriceOption(price: 25)],
  ),
  MenuItem(
    id: 'sand_kebda_kalawi',
    categoryId: 'sandwiches',
    name: 'ساندوتش كبد وكلاوي',
    description: 'كبد وكلاوي مشوية على الفحم',
    options: [PriceOption(price: 34.5)],
  ),
  MenuItem(
    id: 'sand_sogoq_dani',
    categoryId: 'sandwiches',
    name: 'ساندوتش سجق ضاني',
    description: 'سجق ضاني مشوي على الفحم',
    options: [PriceOption(price: 26)],
  ),

  // الطواجن
  MenuItem(
    id: 'tagine_bamia',
    categoryId: 'tagines',
    name: 'طاجن بامية باللحمة',
    description: 'طاجن بامية باللحمة في الفرن',
    isPopular: true,
    options: [PriceOption(price: 65)],
  ),
  MenuItem(
    id: 'tagine_torly',
    categoryId: 'tagines',
    name: 'طاجن تورلي باللحمة',
    description: 'خضار مشكل باللحمة في الفرن',
    options: [PriceOption(price: 65)],
  ),
  MenuItem(
    id: 'tagine_basal',
    categoryId: 'tagines',
    name: 'طاجن بصل باللحمة',
    description: 'طاجن لحمة بالبصل في الفرن',
    options: [PriceOption(price: 65)],
  ),

  // المقبلات
  MenuItem(
    id: 'pommes_frites',
    categoryId: 'appetizers',
    name: 'بطاطس بوم فريت',
    description: 'بطاطس مقلية مقرمشة',
    options: [PriceOption(price: 13)],
  ),
  MenuItem(
    id: 'lesan_asfour',
    categoryId: 'appetizers',
    name: 'شوربة لسان عصفور',
    description: 'شوربة لسان عصفور ساخنة',
    options: [PriceOption(price: 5)],
  ),

  // المعجنات
  MenuItem(
    id: 'khalta_rice',
    categoryId: 'pastries',
    name: 'أرز خلطة',
    description: 'أرز بالخلطة والتوابل',
    options: [PriceOption(price: 15)],
  ),
  MenuItem(
    id: 'plain_rice',
    categoryId: 'pastries',
    name: 'أرز سادة',
    description: 'أرز أبيض سادة',
    options: [PriceOption(price: 13)],
  ),
  MenuItem(
    id: 'pasta_forn',
    categoryId: 'pastries',
    name: 'مكرونة فرن',
    description: 'طاجن مكرونة في الفرن',
    options: [PriceOption(price: 13)],
  ),

  // السلطات
  MenuItem(
    id: 'tomato_tahina_salad',
    categoryId: 'salads',
    name: 'سلطة طماطم أو طحينة',
    description: 'متوفرة بأربعة أحجام',
    options: [
      PriceOption(label: 'صغيرة', price: 3),
      PriceOption(label: 'وسط', price: 4),
      PriceOption(label: 'كبيرة', price: 6),
      PriceOption(label: 'جامبو', price: 8),
    ],
  ),
  MenuItem(
    id: 'toumiya',
    categoryId: 'salads',
    name: 'ثومية',
    description: 'ثومية كريمي طازجة',
    options: [PriceOption(price: 5)],
  ),
  MenuItem(
    id: 'coleslaw',
    categoryId: 'salads',
    name: 'كلو سلو',
    description: 'سلطة كلو سلو طازجة',
    options: [PriceOption(price: 6)],
  ),
  MenuItem(
    id: 'baba_ghanoush',
    categoryId: 'salads',
    name: 'بابا غنوج',
    description: 'باذنجان مشوي بالطحينة',
    options: [PriceOption(price: 6)],
  ),

  // المشروبات
  MenuItem(
    id: 'cans',
    categoryId: 'drinks',
    name: 'كانز (بيبسي - سيفن - ميرندا)',
    description: 'حاجة ساقعة مثلجة',
    options: [PriceOption(price: 7)],
  ),
  MenuItem(
    id: 'water',
    categoryId: 'drinks',
    name: 'مياة معدنية',
    description: 'زجاجة مياة معدنية مبردة',
    options: [PriceOption(price: 5)],
  ),
];
