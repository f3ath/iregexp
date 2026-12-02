import 'package:iregexp/src/iregexp_grammar_definition.dart';

/// A parsed IRegexp expression which can be applied to a string.
/// This class implements the rfc9485 specification.
/// See https://datatracker.ietf.org/doc/rfc9485/
class IRegexp(final String pattern) {
  this {
    // Initialized here to throw on invalid input right away
    _fullRegExp = _regExp('^($_regexp)\$');
  }

  /// The pattern converted to a RegExp-compatible expression.
  final String _regexp = IRegexpGrammarDefinition.parser.parse(pattern).value;

  late final RegExp _fullRegExp;
  late final RegExp _substringRegExp = _regExp(_regexp);

  /// Returns a [RegExp] which matches the same strings as this [pattern].
  RegExp toRegExp() => _fullRegExp;

  /// Returns a [RegExp] which matches any substrings matched by [pattern].
  RegExp toSubstringRegExp() => _substringRegExp;

  /// Checks whether this [pattern] matches the [input].
  bool matches(String input) => toRegExp().hasMatch(input);

  /// Checks whether this [pattern] matches a substring in the [input].
  bool matchesSubstring(String input) => toSubstringRegExp().hasMatch(input);

  RegExp _regExp(String pattern) => RegExp(pattern, unicode: true);
}
