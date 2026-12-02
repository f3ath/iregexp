import 'package:iregexp/src/iregexp_grammar_definition.dart';

/// A reusable I-Regexp pattern for matching Unicode strings.
///
/// Construction validates [pattern] and throws a [FormatException] if it is
/// invalid. Matching expects input strings containing well-formed Unicode.
///
/// See [RFC 9485](https://datatracker.ietf.org/doc/rfc9485/).
class IRegexp(final String pattern) {
  this {
    // Initialized here to throw on invalid input right away
    _fullRegExp = _regExp('^(?:$_regexp)\$');
  }

  /// The pattern converted to a RegExp-compatible expression.
  final String _regexp = IRegexpGrammarDefinition.parser.parse(pattern).value;

  late final RegExp _fullRegExp;
  late final RegExp _substringRegExp = _regExp(_regexp);

  /// Returns a [RegExp] that matches the entire input against [pattern].
  ///
  /// Its anchors apply to the whole pattern. The wrapper adds no capture groups.
  RegExp toRegExp() => _fullRegExp;

  /// Returns a [RegExp] that searches anywhere in the input for [pattern].
  ///
  /// The conversion adds no capture groups.
  RegExp toSubstringRegExp() => _substringRegExp;

  /// Checks whether [pattern] matches the entire [input].
  bool matches(String input) => toRegExp().hasMatch(input);

  /// Checks whether [pattern] matches anywhere in [input].
  bool matchesSubstring(String input) => toSubstringRegExp().hasMatch(input);

  RegExp _regExp(String pattern) => RegExp(pattern, unicode: true);
}
