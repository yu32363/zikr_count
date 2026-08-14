import '../l10n/generated/app_localizations.dart';

/// A single zikr phrase. The Arabic script and Latin transliteration are
/// fixed content and never localized; only the meaning is looked up per
/// active locale via [meaningKey].
class ZikrWord {
  final String id;
  final String arabic;
  final String transliteration;
  final String meaningKey;

  const ZikrWord({
    required this.id,
    required this.arabic,
    required this.transliteration,
    required this.meaningKey,
  });

  /// Readable name/transliteration in the active locale's script (e.g.
  /// "Subhanallah" in English, "ซุบฮานัลลอฮ์" in Thai).
  String name(AppLocalizations l10n) {
    switch (meaningKey) {
      case 'subhanallah':
        return l10n.name_subhanallah;
      case 'alhamdulillah':
        return l10n.name_alhamdulillah;
      case 'la_ilaha_illallah':
        return l10n.name_la_ilaha_illallah;
      case 'allahu_akbar':
        return l10n.name_allahu_akbar;
      case 'astaghfirullah':
        return l10n.name_astaghfirullah;
      default:
        return '';
    }
  }

  String meaning(AppLocalizations l10n) {
    switch (meaningKey) {
      case 'subhanallah':
        return l10n.meaning_subhanallah;
      case 'alhamdulillah':
        return l10n.meaning_alhamdulillah;
      case 'la_ilaha_illallah':
        return l10n.meaning_la_ilaha_illallah;
      case 'allahu_akbar':
        return l10n.meaning_allahu_akbar;
      case 'astaghfirullah':
        return l10n.meaning_astaghfirullah;
      default:
        return '';
    }
  }
}

const List<ZikrWord> kZikrWords = [
  ZikrWord(
    id: 'subhanallah',
    arabic: 'سُبْحَانَ اللَّه',
    transliteration: 'Subhanallah',
    meaningKey: 'subhanallah',
  ),
  ZikrWord(
    id: 'alhamdulillah',
    arabic: 'الْحَمْدُ لِلَّه',
    transliteration: 'Alhamdulillah',
    meaningKey: 'alhamdulillah',
  ),
  ZikrWord(
    id: 'la_ilaha_illallah',
    arabic: 'لَا إِلَٰهَ إِلَّا اللَّه',
    transliteration: 'La ilaha illallah',
    meaningKey: 'la_ilaha_illallah',
  ),
  ZikrWord(
    id: 'allahu_akbar',
    arabic: 'اللَّهُ أَكْبَر',
    transliteration: 'Allahu Akbar',
    meaningKey: 'allahu_akbar',
  ),
  ZikrWord(
    id: 'astaghfirullah',
    arabic: 'أَسْتَغْفِرُ اللَّه',
    transliteration: 'Astaghfirullah',
    meaningKey: 'astaghfirullah',
  ),
];

ZikrWord zikrWordById(String id) => kZikrWords.firstWhere((w) => w.id == id, orElse: () => kZikrWords.first);
