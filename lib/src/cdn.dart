import 'configuration.dart';

/// POI icons are served from one CDN for every country: cdn/<iso code>/ (same rule as the web plugin's getCdnUrl).
class YatmoCdn {
  YatmoCdn._();

  static const String host = 'https://beprod-chh6e6e9hhg8bwha.z01.azurefd.net/';

  static String baseUrl(Country country) => '${host}cdn/${country.name.toLowerCase()}/';

  /// `{cdn}/icons{size}/{iconId}@2x.png`, size 24 or 32.
  static String iconUrl(Country country, String iconId, {int size = 24}) => '${baseUrl(country)}icons$size/$iconId@2x.png';

  /// `{cdn}/subicons24/{subIconId}@2x.png`: transit line badges.
  static String subIconUrl(Country country, String subIconId) => '${baseUrl(country)}subicons24/$subIconId@2x.png';
}
