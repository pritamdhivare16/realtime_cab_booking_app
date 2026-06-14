import 'package:get/get.dart';

class LanguageTranslations extends Translations {
  @override
  // TODO: implement keys
  Map<String, Map<String, String>> get keys => {
    'mr': {
      'faq_intro_text':
          'सर्वसामान्य विचारलेल्या प्रश्नांची उत्तरे शोधा. अधिक मदतीसाठी आमच्या समर्थन टीमशी संपर्क साधा.', // mr
      'still_have_questions': 'तुम्हाला अजून प्रश्न आहेत का?',
      'support_team_info':
          'आमचा समर्थन संघ सोमवार ते शनिवार उपलब्ध आहे तुमची मदत करण्यासाठी.',
      'invalid_phone_number': 'अवैध फोन नंबर',
      'contact_support': 'समर्थन संपर्क करा',
      'no_faqs_available': 'कोणतेही FAQ उपलब्ध नाहीत',
      'no_faqs_in_category': 'या श्रेणीमध्ये कोणतेही FAQ नाहीत',
    },
    'hi': {
      'faq_intro_text':
          'सामान्य पूछे जाने वाले प्रश्नों के उत्तर खोजें। अधिक सहायता के लिए हमारी समर्थन टीम से संपर्क करें।', // hi
      'still_have_questions': 'क्या अभी भी प्रश्न हैं?',
      'support_team_info':
          'हमारी समर्थन टीम सोमवार से शनिवार तक आपकी मदद के लिए उपलब्ध है।',
      'invalid_phone_number': 'अमान्य फ़ोन नंबर',
      'contact_support': 'संपर्क समर्थन',
      'no_faqs_available': 'कोई FAQ उपलब्ध नहीं है',
      'no_faqs_in_category': 'इस श्रेणी में कोई FAQ नहीं है',
    },
    'en': {
      'faq_intro_text':
          'Find answers to commonly asked questions. For more help, contact our support team.', // en
      'still_have_questions': 'Still have questions?',
      'support_team_info': 'Our support team is available Mon-Sat to help you.',
      'invalid_phone_number': 'Invalid phone number',
      'contact_support': 'Contact Support',
      'no_faqs_available': 'No FAQs available',
      'no_faqs_in_category': 'No FAQs in this category',
    },
  };
}
