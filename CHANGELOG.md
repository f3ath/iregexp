## [0.3.0] - 2026-12-01
### Changed
- Require Dart 3.13 or later and PetitParser 7.1 or later.
- Treat carets and dollar signs outside character classes as literals, as specified by RFC 9485.
- Remove generated capture groups from full-match anchoring and dot translation. Capture indices can shift in the returned RegExp.

### Fixed
- Accept escaped hyphens outside character classes.
- Reject invalid character classes, lone surrogate code units in patterns, and reversed range or quantifier bounds at construction.

## [0.2.1] - 2026-10-12
### Fixed
- Incorrect precedence of branching and begin/end of the line

## [0.2.0] - 2025-07-06
### Changed
- Dependency and SDK bump

## [0.1.2] - 2023-08-26
### Changed
- Bump SDK to 3.0.0
- Bump petitparser to 6.0.0

## [0.1.1] - 2023-04-28
### Fixed
- Surrogate pairs were not matched with `.` due to a [bug](https://github.com/dart-lang/sdk/issues/52182) in Dart VM. Added a workaround

## [0.1.0] - 2023-04-25
### Added
- `matches()` and `matchesSubstring()` shortcuts

### Changed
- More precise interpretation of `.`

## [0.0.2] - 2023-04-07
### Changed
- API change

### Fixed
- The dot matcher was processed incorrectly

## [0.0.1] - 2023-04-05
### Added
- Initial release

[0.3.0]: https://github.com/f3ath/iregexp/compare/0.2.1...0.3.0
[0.2.1]: https://github.com/f3ath/iregexp/compare/0.2.0...0.2.1
[0.2.0]: https://github.com/f3ath/iregexp/compare/0.1.2...0.2.0
[0.1.2]: https://github.com/f3ath/iregexp/compare/0.1.1...0.1.2
[0.1.1]: https://github.com/f3ath/iregexp/compare/0.1.0...0.1.1
[0.1.0]: https://github.com/f3ath/iregexp/compare/0.0.2...0.1.0
[0.0.2]: https://github.com/f3ath/iregexp/compare/0.0.1...0.0.2
[0.0.1]: https://github.com/f3ath/iregexp/releases/tag/0.0.1
