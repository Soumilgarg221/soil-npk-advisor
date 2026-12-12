import 'dart:math';

/// Values copied from your chart (units as printed in the chart; shown as kg/acre).
const kUnit = 'kg/acre';

class Npk {
  final double n, p, k;
  const Npk(this.n, this.p, this.k);
}

class Crop {
  /// Crop name per language code (see `appLanguages` in l10n.dart); 'en' is required.
  final Map<String, String> names;
  final String emoji;
  final Map<String, Npk> types; // variety id (key of [varietyNames]) -> recommended NPK
  const Crop(this.names, this.emoji, this.types);

  String name(String lang) => names[lang] ?? names['en']!;
}

/// Variety labels per language. 'standard' is used for single-variety crops and never shown.
const varietyNames = <String, Map<String, String>>{
  'standard': {'en': 'Standard'},
  'desi': {'en': 'Desi', 'hi': 'देसी', 'mr': 'देशी', 'pa': 'ਦੇਸੀ', 'gu': 'દેશી', 'bn': 'দেশি', 'or': 'ଦେଶୀ', 'te': 'దేశీ', 'ta': 'நாட்டு', 'kn': 'ದೇಸಿ', 'ml': 'നാടൻ'},
  'hybrid': {'en': 'Hybrid', 'hi': 'संकर', 'mr': 'संकरित', 'pa': 'ਹਾਈਬ੍ਰਿਡ', 'gu': 'હાઇબ્રિડ', 'bn': 'হাইব্রিড', 'or': 'ହାଇବ୍ରିଡ', 'te': 'హైబ్రిడ్', 'ta': 'வீரிய ஒட்டு', 'kn': 'ಹೈಬ್ರಿಡ್', 'ml': 'സങ്കരയിനം'},
  'plain': {'en': 'Plains', 'hi': 'मैदानी', 'mr': 'मैदानी', 'pa': 'ਮੈਦਾਨੀ', 'gu': 'મેદાની', 'bn': 'সমতল', 'or': 'ସମତଳ', 'te': 'మైదాన', 'ta': 'சமவெளி', 'kn': 'ಬಯಲು', 'ml': 'സമതലം'},
  'hill': {'en': 'Hills', 'hi': 'पहाड़ी', 'mr': 'डोंगरी', 'pa': 'ਪਹਾੜੀ', 'gu': 'પહાડી', 'bn': 'পাহাড়ি', 'or': 'ପାହାଡ଼ିଆ', 'te': 'కొండ', 'ta': 'மலை', 'kn': 'ಗುಡ್ಡಗಾಡು', 'ml': 'മലയോരം'},
  'cigarette': {'en': 'Cigarette', 'hi': 'सिगरेट', 'mr': 'सिगारेट', 'pa': 'ਸਿਗਰਟ', 'gu': 'સિગારેટ', 'bn': 'সিগারেট', 'or': 'ସିଗାରେଟ', 'te': 'సిగరెట్', 'ta': 'சிகரெட்', 'kn': 'ಸಿಗರೇಟ್', 'ml': 'സിഗരറ്റ്'},
  'other': {'en': 'Other', 'hi': 'अन्य', 'mr': 'इतर', 'pa': 'ਹੋਰ', 'gu': 'અન્ય', 'bn': 'অন্যান্য', 'or': 'ଅନ୍ୟ', 'te': 'ఇతర', 'ta': 'மற்றவை', 'kn': 'ಇತರ', 'ml': 'മറ്റുള്ളവ'},
};

String varietyName(String id, String lang) => varietyNames[id]?[lang] ?? varietyNames[id]?['en'] ?? id;

const crops = <Crop>[
  Crop({'en': 'Wheat', 'hi': 'गेहूँ', 'mr': 'गहू', 'pa': 'ਕਣਕ', 'gu': 'ઘઉં', 'bn': 'গম', 'or': 'ଗହମ', 'te': 'గోధుమ', 'ta': 'கோதுமை', 'kn': 'ಗೋಧಿ', 'ml': 'ഗോതമ്പ്'},
      '🌾', {'desi': Npk(48, 20, 16), 'hybrid': Npk(60, 25, 20)}),
  Crop({'en': 'Rice', 'hi': 'धान', 'mr': 'भात', 'pa': 'ਝੋਨਾ', 'gu': 'ડાંગર', 'bn': 'ধান', 'or': 'ଧାନ', 'te': 'వరి', 'ta': 'நெல்', 'kn': 'ಭತ್ತ', 'ml': 'നെല്ല്'},
      '🍚', {'standard': Npk(48, 20, 16)}),
  Crop({'en': 'Soybean', 'hi': 'सोयाबीन', 'mr': 'सोयाबीन', 'pa': 'ਸੋਇਆਬੀਨ', 'gu': 'સોયાબીન', 'bn': 'সয়াবিন', 'or': 'ସୋୟାବିନ', 'te': 'సోయాబీన్', 'ta': 'சோயாபீன்', 'kn': 'ಸೋಯಾಬೀನ್', 'ml': 'സോയാബീൻ'},
      '🫘', {'standard': Npk(12, 32, 24)}),
  Crop({'en': 'Arhar / Toor', 'hi': 'अरहर', 'mr': 'तूर', 'pa': 'ਅਰਹਰ', 'gu': 'તુવેર', 'bn': 'অড়হর', 'or': 'ହରଡ଼', 'te': 'కంది', 'ta': 'துவரை', 'kn': 'ತೊಗರಿ', 'ml': 'തുവര'},
      '🌿', {'standard': Npk(12, 40, 24)}),
  Crop({'en': 'Peas', 'hi': 'मटर', 'mr': 'वाटाणा', 'pa': 'ਮਟਰ', 'gu': 'વટાણા', 'bn': 'মটর', 'or': 'ମଟର', 'te': 'బఠాణీ', 'ta': 'பட்டாணி', 'kn': 'ಬಟಾಣಿ', 'ml': 'പട്ടാണി'},
      '🟢', {'standard': Npk(12, 40, 24)}),
  Crop({'en': 'Maize', 'hi': 'मक्का', 'mr': 'मका', 'pa': 'ਮੱਕੀ', 'gu': 'મકાઈ', 'bn': 'ভুট্টা', 'or': 'ମକା', 'te': 'మొక్కజొన్న', 'ta': 'மக்காச்சோளம்', 'kn': 'ಮೆಕ್ಕೆಜೋಳ', 'ml': 'ചോളം'},
      '🌽', {'standard': Npk(48, 24, 16)}),
  Crop({'en': 'Jowar (White millet)', 'hi': 'ज्वार', 'mr': 'ज्वारी', 'pa': 'ਜਵਾਰ', 'gu': 'જુવાર', 'bn': 'জোয়ার', 'or': 'ଜୁଆର', 'te': 'జొన్న', 'ta': 'சோளம்', 'kn': 'ಜೋಳ', 'ml': 'മണിച്ചോളം'},
      '🌾', {'desi': Npk(16, 12, 10), 'hybrid': Npk(48, 20, 16)}),
  Crop({'en': 'Bajra (Pearl millet)', 'hi': 'बाजरा', 'mr': 'बाजरी', 'pa': 'ਬਾਜਰਾ', 'gu': 'બાજરી', 'bn': 'বাজরা', 'or': 'ବାଜରା', 'te': 'సజ్జ', 'ta': 'கம்பு', 'kn': 'ಸಜ್ಜೆ', 'ml': 'കമ്പ്'},
      '🌾', {'desi': Npk(24, 16, 12), 'hybrid': Npk(48, 24, 20)}),
  Crop({'en': 'Chickpea (Brown)', 'hi': 'चना', 'mr': 'हरभरा', 'pa': 'ਛੋਲੇ', 'gu': 'ચણા', 'bn': 'ছোলা', 'or': 'ବୁଟ', 'te': 'శనగ', 'ta': 'கொண்டைக்கடலை', 'kn': 'ಕಡಲೆ', 'ml': 'കടല'},
      '🫛', {'standard': Npk(10, 20, 0)}),
  Crop({'en': 'Cotton', 'hi': 'कपास', 'mr': 'कापूस', 'pa': 'ਕਪਾਹ', 'gu': 'કપાસ', 'bn': 'তুলা', 'or': 'କପା', 'te': 'పత్తి', 'ta': 'பருத்தி', 'kn': 'ಹತ್ತಿ', 'ml': 'പരുത്തി'},
      '☁️', {'standard': Npk(40, 20, 20)}),
  Crop({'en': 'Sugarcane', 'hi': 'गन्ना', 'mr': 'ऊस', 'pa': 'ਗੰਨਾ', 'gu': 'શેરડી', 'bn': 'আখ', 'or': 'ଆଖୁ', 'te': 'చెరకు', 'ta': 'கரும்பு', 'kn': 'ಕಬ್ಬು', 'ml': 'കരിമ്പ്'},
      '🎋', {'standard': Npk(72, 24, 16)}),
  Crop({'en': 'Potato', 'hi': 'आलू', 'mr': 'बटाटा', 'pa': 'ਆਲੂ', 'gu': 'બટાકા', 'bn': 'আলু', 'or': 'ଆଳୁ', 'te': 'బంగాళాదుంప', 'ta': 'உருளைக்கிழங்கு', 'kn': 'ಆಲೂಗಡ್ಡೆ', 'ml': 'ഉരുളക്കിഴങ്ങ്'},
      '🥔', {'plain': Npk(48, 32, 40), 'hill': Npk(40, 40, 32)}),
  Crop({'en': 'Tobacco', 'hi': 'तंबाकू', 'mr': 'तंबाखू', 'pa': 'ਤੰਬਾਕੂ', 'gu': 'તમાકુ', 'bn': 'তামাক', 'or': 'ତମାଖୁ', 'te': 'పొగాకు', 'ta': 'புகையிலை', 'kn': 'ತಂಬಾಕು', 'ml': 'പുകയില'},
      '🍂', {'cigarette': Npk(12, 16, 20), 'other': Npk(60, 12, 20)}),
  Crop({
    'en': 'Tomato / Brinjal / Chilli', 'hi': 'टमाटर / बैंगन / मिर्च', 'mr': 'टोमॅटो / वांगी / मिरची', 'pa': 'ਟਮਾਟਰ / ਬੈਂਗਣ / ਮਿਰਚ',
    'gu': 'ટામેટાં / રીંગણ / મરચાં', 'bn': 'টমেটো / বেগুন / লঙ্কা', 'or': 'ଟମାଟୋ / ବାଇଗଣ / ଲଙ୍କା', 'te': 'టమాటా / వంకాయ / మిరప',
    'ta': 'தக்காளி / கத்தரி / மிளகாய்', 'kn': 'ಟೊಮೆಟೊ / ಬದನೆ / ಮೆಣಸಿನಕಾಯಿ', 'ml': 'തക്കാളി / വഴുതന / മുളക്',
  }, '🍅', {'standard': Npk(40, 32, 32)}),
  Crop({
    'en': 'Cauliflower / Cabbage / Knol-khol / Broccoli', 'hi': 'फूलगोभी / गोभी / नॉल-खोल / ब्रोकोली',
    'mr': 'फुलकोबी / कोबी / नवलकोल / ब्रोकोली', 'pa': 'ਫੁੱਲਗੋਭੀ / ਬੰਦਗੋਭੀ / ਗੰਢਗੋਭੀ / ਬ੍ਰੋਕਲੀ',
    'gu': 'ફ્લાવર / કોબીજ / નોલકોલ / બ્રોકોલી', 'bn': 'ফুলকপি / বাঁধাকপি / ওলকপি / ব্রকলি',
    'or': 'ଫୁଲକୋବି / ବନ୍ଧାକୋବି / ଓଲକୋବି / ବ୍ରୋକୋଲି', 'te': 'కాలీఫ్లవర్ / క్యాబేజీ / నూల్‌కోల్ / బ్రోకలీ',
    'ta': 'காலிஃபிளவர் / முட்டைக்கோஸ் / நூல்கோல் / ப்ரோக்கோலி', 'kn': 'ಹೂಕೋಸು / ಎಲೆಕೋಸು / ನವಿಲುಕೋಸು / ಬ್ರೊಕೊಲಿ',
    'ml': 'കോളിഫ്ലവർ / കാബേജ് / നൂൽക്കോൽ / ബ്രോക്കോളി',
  }, '🥦', {'standard': Npk(24, 32, 16)}),
  Crop({
    'en': 'Radish / Turnip / Carrot', 'hi': 'मूली / शलजम / गाजर', 'mr': 'मुळा / सलगम / गाजर', 'pa': 'ਮੂਲੀ / ਸ਼ਲਗਮ / ਗਾਜਰ',
    'gu': 'મૂળા / સલગમ / ગાજર', 'bn': 'মুলা / শালগম / গাজর', 'or': 'ମୂଳା / ଶାଳଗମ / ଗାଜର', 'te': 'ముల్లంగి / టర్నిప్ / క్యారెట్',
    'ta': 'முள்ளங்கி / டர்னிப் / கேரட்', 'kn': 'ಮೂಲಂಗಿ / ಟರ್ನಿಪ್ / ಗಜ್ಜರಿ', 'ml': 'മുള്ളങ്കി / ടർണിപ്പ് / കാരറ്റ്',
  }, '🥕', {'standard': Npk(40, 20, 28)}),
  Crop({
    'en': 'Onion / Garlic', 'hi': 'प्याज / लहसुन', 'mr': 'कांदा / लसूण', 'pa': 'ਪਿਆਜ਼ / ਲਸਣ', 'gu': 'ડુંગળી / લસણ',
    'bn': 'পেঁয়াজ / রসুন', 'or': 'ପିଆଜ / ରସୁଣ', 'te': 'ఉల్లిపాయ / వెల్లుల్లి', 'ta': 'வெங்காயம் / பூண்டு',
    'kn': 'ಈರುಳ್ಳಿ / ಬೆಳ್ಳುಳ್ಳಿ', 'ml': 'ഉള്ളി / വെളുത്തുള്ളി',
  }, '🧅', {'standard': Npk(50, 24, 40)}),
];

/// ---------- Crop matching ----------
class CropMatch {
  final Crop crop;
  final String type;
  final Npk rec;
  final double score; // 0..1
  const CropMatch(this.crop, this.type, this.rec, this.score);
}

/// How closely one soil value matches the chart's value for a crop (1.0 = exact match).
///
/// Differences are measured relative to the chart value (at least 10 kg/acre, the smallest
/// non-zero value in the chart, so a 0 in the chart, like Chickpea's K, still compares sensibly):
/// - a deficit lowers the score fully (soil at half the chart value scores 0.5);
/// - a surplus lowers it half as much and by at most 0.5, since extra nutrient is less
///   harmful than missing nutrient, but a soil far richer than the chart is still a poorer match.
double _nutrientScore(double soil, double rec) {
  final scale = max(rec, 10.0);
  if (soil < rec) return max(0, 1 - (rec - soil) / scale);
  return 1 - min(0.5, 0.5 * (soil - rec) / scale);
}

List<CropMatch> recommendCrops(Npk soil) {
  final list = <CropMatch>[];
  for (final c in crops) {
    CropMatch? best;
    for (final e in c.types.entries) {
      final r = e.value;
      final s = (_nutrientScore(soil.n, r.n) +
              _nutrientScore(soil.p, r.p) +
              _nutrientScore(soil.k, r.k)) /
          3;
      if (best == null || s > best.score) best = CropMatch(c, e.key, r, s);
    }
    list.add(best!);
  }
  // Highest score first; equal scores keep the chart's order.
  final order = {for (var i = 0; i < crops.length; i++) crops[i]: i};
  list.sort((a, b) {
    final d = b.score.compareTo(a.score);
    return d != 0 ? d : order[a.crop]!.compareTo(order[b.crop]!);
  });
  return list;
}
