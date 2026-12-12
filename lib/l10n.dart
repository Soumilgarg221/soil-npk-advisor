import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// A supported app language: [code] is the ISO 639-1 code used as the locale,
/// [native] is shown in the picker, [english] is the subtitle there.
class AppLanguage {
  final String code, native, english;
  const AppLanguage(this.code, this.native, this.english);
}

const appLanguages = <AppLanguage>[
  AppLanguage('en', 'English', 'English'),
  AppLanguage('hi', 'हिन्दी', 'Hindi'),
  AppLanguage('mr', 'मराठी', 'Marathi'),
  AppLanguage('pa', 'ਪੰਜਾਬੀ', 'Punjabi'),
  AppLanguage('gu', 'ગુજરાતી', 'Gujarati'),
  AppLanguage('bn', 'বাংলা', 'Bengali'),
  AppLanguage('or', 'ଓଡ଼ିଆ', 'Odia'),
  AppLanguage('te', 'తెలుగు', 'Telugu'),
  AppLanguage('ta', 'தமிழ்', 'Tamil'),
  AppLanguage('kn', 'ಕನ್ನಡ', 'Kannada'),
  AppLanguage('ml', 'മലയാളം', 'Malayalam'),
];

const _prefsKey = 'language';

/// The selected language code. `SoilApp` rebuilds when it changes.
final appLanguage = ValueNotifier<String>('en');

/// Loads the saved language; on first launch uses the phone's language if supported.
Future<void> loadLanguage() async {
  final saved = (await SharedPreferences.getInstance()).getString(_prefsKey);
  final device = WidgetsBinding.instance.platformDispatcher.locale.languageCode;
  final code = saved ?? device;
  appLanguage.value = appLanguages.any((l) => l.code == code) ? code : 'en';
}

Future<void> setLanguage(String code) async {
  appLanguage.value = code;
  await (await SharedPreferences.getInstance()).setString(_prefsKey, code);
}

/// Current language code, read from the widget tree so widgets rebuild on change.
String langOf(BuildContext context) => Localizations.localeOf(context).languageCode;

/// Translates [key] into the current language (falls back to English) and fills `{name}` placeholders.
String tr(BuildContext context, String key, [Map<String, String> args = const {}]) {
  final entry = _strings[key]!;
  var s = entry[langOf(context)] ?? entry['en']!;
  args.forEach((k, v) => s = s.replaceAll('{$k}', v));
  return s;
}

const _strings = <String, Map<String, String>>{
  'appTitle': {
    'en': 'Soil Analyser for Farmers',
    'hi': 'किसानों के लिए मिट्टी विश्लेषक',
    'mr': 'शेतकऱ्यांसाठी माती विश्लेषक',
    'pa': 'ਕਿਸਾਨਾਂ ਲਈ ਮਿੱਟੀ ਵਿਸ਼ਲੇਸ਼ਕ',
    'gu': 'ખેડૂતો માટે માટી વિશ્લેષક',
    'bn': 'কৃষকদের জন্য মাটি বিশ্লেষক',
    'or': 'କୃଷକଙ୍କ ପାଇଁ ମାଟି ବିଶ୍ଳେଷକ',
    'te': 'రైతుల కోసం నేల విశ్లేషణ',
    'ta': 'விவசாயிகளுக்கான மண் பகுப்பாய்வு',
    'kn': 'ರೈತರಿಗಾಗಿ ಮಣ್ಣು ವಿಶ್ಲೇಷಕ',
    'ml': 'കർഷകർക്കുള്ള മണ്ണ് പരിശോധന',
  },
  'subtitle': {
    'en': 'Enter your soil values and find the best crop to grow.',
    'hi': 'मिट्टी के मान डालें और उगाने के लिए सबसे अच्छी फसल चुनें।',
    'mr': 'मातीची मूल्ये टाका आणि घेण्यासाठी सर्वोत्तम पीक शोधा.',
    'pa': 'ਆਪਣੀ ਮਿੱਟੀ ਦੇ ਮੁੱਲ ਭਰੋ ਅਤੇ ਉਗਾਉਣ ਲਈ ਸਭ ਤੋਂ ਵਧੀਆ ਫ਼ਸਲ ਲੱਭੋ।',
    'gu': 'તમારી માટીના મૂલ્યો દાખલ કરો અને ઉગાડવા માટે શ્રેષ્ઠ પાક શોધો.',
    'bn': 'আপনার মাটির মান লিখুন এবং চাষের জন্য সেরা ফসল খুঁজুন।',
    'or': 'ଆପଣଙ୍କ ମାଟିର ମୂଲ୍ୟ ଦିଅନ୍ତୁ ଏବଂ ଚାଷ ପାଇଁ ସର୍ବୋତ୍ତମ ଫସଲ ଖୋଜନ୍ତୁ।',
    'te': 'మీ నేల విలువలను నమోదు చేసి, పండించడానికి ఉత్తమ పంటను కనుగొనండి.',
    'ta': 'உங்கள் மண் மதிப்புகளை உள்ளிட்டு, பயிரிட சிறந்த பயிரைக் கண்டறியுங்கள்.',
    'kn': 'ನಿಮ್ಮ ಮಣ್ಣಿನ ಮೌಲ್ಯಗಳನ್ನು ನಮೂದಿಸಿ ಮತ್ತು ಬೆಳೆಯಲು ಉತ್ತಮ ಬೆಳೆಯನ್ನು ಕಂಡುಕೊಳ್ಳಿ.',
    'ml': 'നിങ്ങളുടെ മണ്ണിന്റെ മൂല്യങ്ങൾ നൽകി, കൃഷി ചെയ്യാൻ ഏറ്റവും നല്ല വിള കണ്ടെത്തുക.',
  },
  'soilPhoto': {
    'en': 'Soil photo',
    'hi': 'मिट्टी की फोटो',
    'mr': 'मातीचा फोटो',
    'pa': 'ਮਿੱਟੀ ਦੀ ਫੋਟੋ',
    'gu': 'માટીનો ફોટો',
    'bn': 'মাটির ছবি',
    'or': 'ମାଟିର ଫଟୋ',
    'te': 'నేల ఫోటో',
    'ta': 'மண் புகைப்படம்',
    'kn': 'ಮಣ್ಣಿನ ಫೋಟೋ',
    'ml': 'മണ്ണിന്റെ ഫോട്ടോ',
  },
  'takePhoto': {
    'en': 'Take photo',
    'hi': 'फोटो लें',
    'mr': 'फोटो घ्या',
    'pa': 'ਫੋਟੋ ਲਓ',
    'gu': 'ફોટો લો',
    'bn': 'ছবি তুলুন',
    'or': 'ଫଟୋ ନିଅନ୍ତୁ',
    'te': 'ఫోటో తీయండి',
    'ta': 'புகைப்படம் எடு',
    'kn': 'ಫೋಟೋ ತೆಗೆಯಿರಿ',
    'ml': 'ഫോട്ടോ എടുക്കുക',
  },
  'retake': {
    'en': 'Retake',
    'hi': 'फिर से लें',
    'mr': 'पुन्हा घ्या',
    'pa': 'ਦੁਬਾਰਾ ਲਓ',
    'gu': 'ફરીથી લો',
    'bn': 'আবার তুলুন',
    'or': 'ପୁଣି ନିଅନ୍ତୁ',
    'te': 'మళ్ళీ తీయండి',
    'ta': 'மீண்டும் எடு',
    'kn': 'ಮತ್ತೆ ತೆಗೆಯಿರಿ',
    'ml': 'വീണ്ടും എടുക്കുക',
  },
  'photoCaptured': {
    'en': 'Photo captured. Enter the NPK values below (photo model not connected yet).',
    'hi': 'फोटो ली गई। नीचे NPK मान डालें (फोटो मॉडल अभी जुड़ा नहीं है)।',
    'mr': 'फोटो घेतला. खाली NPK मूल्ये टाका (फोटो मॉडेल अजून जोडलेले नाही).',
    'pa': 'ਫੋਟੋ ਲੈ ਲਈ ਗਈ। ਹੇਠਾਂ NPK ਮੁੱਲ ਭਰੋ (ਫੋਟੋ ਮਾਡਲ ਅਜੇ ਜੁੜਿਆ ਨਹੀਂ)।',
    'gu': 'ફોટો લેવાયો. નીચે NPK મૂલ્યો દાખલ કરો (ફોટો મોડેલ હજી જોડાયેલ નથી).',
    'bn': 'ছবি তোলা হয়েছে। নিচে NPK মান লিখুন (ছবি মডেল এখনও যুক্ত হয়নি)।',
    'or': 'ଫଟୋ ନିଆଗଲା। ତଳେ NPK ମୂଲ୍ୟ ଦିଅନ୍ତୁ (ଫଟୋ ମଡେଲ ଏପର୍ଯ୍ୟନ୍ତ ସଂଯୁକ୍ତ ହୋଇନାହିଁ)।',
    'te': 'ఫోటో తీయబడింది. కింద NPK విలువలను నమోదు చేయండి (ఫోటో మోడల్ ఇంకా అనుసంధానించబడలేదు).',
    'ta': 'புகைப்படம் எடுக்கப்பட்டது. கீழே NPK மதிப்புகளை உள்ளிடவும் (புகைப்பட மாதிரி இன்னும் இணைக்கப்படவில்லை).',
    'kn': 'ಫೋಟೋ ತೆಗೆಯಲಾಗಿದೆ. ಕೆಳಗೆ NPK ಮೌಲ್ಯಗಳನ್ನು ನಮೂದಿಸಿ (ಫೋಟೋ ಮಾದರಿ ಇನ್ನೂ ಸಂಪರ್ಕಗೊಂಡಿಲ್ಲ).',
    'ml': 'ഫോട്ടോ എടുത്തു. താഴെ NPK മൂല്യങ്ങൾ നൽകുക (ഫോട്ടോ മോഡൽ ഇതുവരെ ബന്ധിപ്പിച്ചിട്ടില്ല).',
  },
  'cameraError': {
    'en': 'Could not open the camera.',
    'hi': 'कैमरा नहीं खुल सका।',
    'mr': 'कॅमेरा उघडता आला नाही.',
    'pa': 'ਕੈਮਰਾ ਨਹੀਂ ਖੁੱਲ੍ਹ ਸਕਿਆ।',
    'gu': 'કેમેરા ખોલી શકાયો નહીં.',
    'bn': 'ক্যামেরা খোলা যায়নি।',
    'or': 'କ୍ୟାମେରା ଖୋଲିପାରିଲା ନାହିଁ।',
    'te': 'కెమెరాను తెరవలేకపోయాము.',
    'ta': 'கேமராவைத் திறக்க முடியவில்லை.',
    'kn': 'ಕ್ಯಾಮೆರಾ ತೆರೆಯಲು ಸಾಧ್ಯವಾಗಲಿಲ್ಲ.',
    'ml': 'ക്യാമറ തുറക്കാൻ കഴിഞ്ഞില്ല.',
  },
  'npkValues': {
    'en': 'Soil NPK values',
    'hi': 'मिट्टी के NPK मान',
    'mr': 'मातीची NPK मूल्ये',
    'pa': 'ਮਿੱਟੀ ਦੇ NPK ਮੁੱਲ',
    'gu': 'માટીના NPK મૂલ્યો',
    'bn': 'মাটির NPK মান',
    'or': 'ମାଟିର NPK ମୂଲ୍ୟ',
    'te': 'నేల NPK విలువలు',
    'ta': 'மண் NPK மதிப்புகள்',
    'kn': 'ಮಣ್ಣಿನ NPK ಮೌಲ್ಯಗಳು',
    'ml': 'മണ്ണിന്റെ NPK മൂല്യങ്ങൾ',
  },
  'nitrogen': {
    'en': 'Nitrogen (N)',
    'hi': 'नाइट्रोजन (N)',
    'mr': 'नायट्रोजन (N)',
    'pa': 'ਨਾਈਟ੍ਰੋਜਨ (N)',
    'gu': 'નાઇટ્રોજન (N)',
    'bn': 'নাইট্রোজেন (N)',
    'or': 'ନାଇଟ୍ରୋଜେନ (N)',
    'te': 'నత్రజని (N)',
    'ta': 'தழைச்சத்து (N)',
    'kn': 'ಸಾರಜನಕ (N)',
    'ml': 'നൈട്രജൻ (N)',
  },
  'phosphorus': {
    'en': 'Phosphorus (P)',
    'hi': 'फॉस्फोरस (P)',
    'mr': 'फॉस्फरस (P)',
    'pa': 'ਫਾਸਫੋਰਸ (P)',
    'gu': 'ફોસ્ફરસ (P)',
    'bn': 'ফসফরাস (P)',
    'or': 'ଫସଫରସ (P)',
    'te': 'భాస్వరం (P)',
    'ta': 'மணிச்சத்து (P)',
    'kn': 'ರಂಜಕ (P)',
    'ml': 'ഫോസ്ഫറസ് (P)',
  },
  'potassium': {
    'en': 'Potassium (K)',
    'hi': 'पोटाश (K)',
    'mr': 'पालाश (K)',
    'pa': 'ਪੋਟਾਸ਼ (K)',
    'gu': 'પોટાશ (K)',
    'bn': 'পটাশ (K)',
    'or': 'ପୋଟାସ (K)',
    'te': 'పొటాష్ (K)',
    'ta': 'சாம்பல்சத்து (K)',
    'kn': 'ಪೊಟ್ಯಾಷ್ (K)',
    'ml': 'പൊട്ടാഷ് (K)',
  },
  'enterNumber': {
    'en': 'Enter a number',
    'hi': 'संख्या डालें',
    'mr': 'संख्या टाका',
    'pa': 'ਨੰਬਰ ਭਰੋ',
    'gu': 'સંખ્યા દાખલ કરો',
    'bn': 'একটি সংখ্যা লিখুন',
    'or': 'ଏକ ସଂଖ୍ୟା ଦିଅନ୍ତୁ',
    'te': 'సంఖ్యను నమోదు చేయండి',
    'ta': 'எண்ணை உள்ளிடவும்',
    'kn': 'ಸಂಖ್ಯೆಯನ್ನು ನಮೂದಿಸಿ',
    'ml': 'ഒരു സംഖ്യ നൽകുക',
  },
  'findCrop': {
    'en': 'Find best crop',
    'hi': 'सबसे अच्छी फसल खोजें',
    'mr': 'सर्वोत्तम पीक शोधा',
    'pa': 'ਸਭ ਤੋਂ ਵਧੀਆ ਫ਼ਸਲ ਲੱਭੋ',
    'gu': 'શ્રેષ્ઠ પાક શોધો',
    'bn': 'সেরা ফসল খুঁজুন',
    'or': 'ସର୍ବୋତ୍ତମ ଫସଲ ଖୋଜନ୍ତୁ',
    'te': 'ఉత్తమ పంటను కనుగొనండి',
    'ta': 'சிறந்த பயிரைக் கண்டறி',
    'kn': 'ಉತ್ತಮ ಬೆಳೆ ಹುಡುಕಿ',
    'ml': 'മികച്ച വിള കണ്ടെത്തുക',
  },
  'resultsTitle': {
    'en': 'Best crops for your soil',
    'hi': 'आपकी मिट्टी के लिए सबसे अच्छी फसलें',
    'mr': 'तुमच्या मातीसाठी सर्वोत्तम पिके',
    'pa': 'ਤੁਹਾਡੀ ਮਿੱਟੀ ਲਈ ਵਧੀਆ ਫ਼ਸਲਾਂ',
    'gu': 'તમારી માટી માટે શ્રેષ્ઠ પાક',
    'bn': 'আপনার মাটির জন্য সেরা ফসল',
    'or': 'ଆପଣଙ୍କ ମାଟି ପାଇଁ ସର୍ବୋତ୍ତମ ଫସଲ',
    'te': 'మీ నేలకు ఉత్తమ పంటలు',
    'ta': 'உங்கள் மண்ணுக்கு சிறந்த பயிர்கள்',
    'kn': 'ನಿಮ್ಮ ಮಣ್ಣಿಗೆ ಉತ್ತಮ ಬೆಳೆಗಳು',
    'ml': 'നിങ്ങളുടെ മണ്ണിന് മികച്ച വിളകൾ',
  },
  'bestMatch': {
    'en': '★ BEST MATCH',
    'hi': '★ सबसे अच्छा मेल',
    'mr': '★ सर्वोत्तम जुळणी',
    'pa': '★ ਸਭ ਤੋਂ ਵਧੀਆ ਮੇਲ',
    'gu': '★ શ્રેષ્ઠ મેળ',
    'bn': '★ সেরা মিল',
    'or': '★ ସର୍ବୋତ୍ତମ ମେଳ',
    'te': '★ ఉత్తమ సరిపోలిక',
    'ta': '★ சிறந்த பொருத்தம்',
    'kn': '★ ಉತ್ತಮ ಹೊಂದಾಣಿಕೆ',
    'ml': '★ ഏറ്റവും അനുയോജ്യം',
  },
  'needs': {
    'en': '{n} • needs {v}',
    'hi': '{n} • चाहिए {v}',
    'mr': '{n} • गरज {v}',
    'pa': '{n} • ਲੋੜ {v}',
    'gu': '{n} • જરૂર {v}',
    'bn': '{n} • প্রয়োজন {v}',
    'or': '{n} • ଦରକାର {v}',
    'te': '{n} • అవసరం {v}',
    'ta': '{n} • தேவை {v}',
    'kn': '{n} • ಅಗತ್ಯ {v}',
    'ml': '{n} • ആവശ്യം {v}',
  },
  'add': {
    'en': 'Add {v}',
    'hi': '{v} डालें',
    'mr': '{v} घाला',
    'pa': '{v} ਪਾਓ',
    'gu': '{v} ઉમેરો',
    'bn': '{v} দিন',
    'or': '{v} ଦିଅନ୍ତୁ',
    'te': '{v} వేయండి',
    'ta': '{v} இடவும்',
    'kn': '{v} ಸೇರಿಸಿ',
    'ml': '{v} ചേർക്കുക',
  },
  'ok': {
    'en': 'OK ✓',
    'hi': 'ठीक ✓',
    'mr': 'पुरेसे ✓',
    'pa': 'ਠੀਕ ✓',
    'gu': 'બરાબર ✓',
    'bn': 'ঠিক আছে ✓',
    'or': 'ଠିକ ✓',
    'te': 'సరిపోతుంది ✓',
    'ta': 'போதுமானது ✓',
    'kn': 'ಸಾಕು ✓',
    'ml': 'മതി ✓',
  },
  'language': {
    'en': 'Language',
    'hi': 'भाषा',
    'mr': 'भाषा',
    'pa': 'ਭਾਸ਼ਾ',
    'gu': 'ભાષા',
    'bn': 'ভাষা',
    'or': 'ଭାଷା',
    'te': 'భాష',
    'ta': 'மொழி',
    'kn': 'ಭಾಷೆ',
    'ml': 'ഭാഷ',
  },
};

/// Bottom sheet listing all languages; picking one switches the whole app.
Future<void> showLanguagePicker(BuildContext context) => showModalBottomSheet(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (ctx) => SafeArea(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxHeight: MediaQuery.of(ctx).size.height * 0.75),
          child: ListView(
            shrinkWrap: true,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 0, 24, 8),
                child: Text(tr(ctx, 'language'),
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
              ),
              for (final l in appLanguages)
                ListTile(
                  title: Text(l.native, style: const TextStyle(fontSize: 17)),
                  subtitle: l.code == 'en' ? null : Text(l.english),
                  trailing: l.code == appLanguage.value ? const Icon(Icons.check_circle) : null,
                  onTap: () {
                    setLanguage(l.code);
                    Navigator.pop(ctx);
                  },
                ),
            ],
          ),
        ),
      ),
    );
