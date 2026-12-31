# iso-15924

An independent implementation of ISO 15924. Not affiliated with, endorsed by or certified by ISO.

Use this package when you need to validate, store or convert ISO 15924 script codes, such as Latn for Latin or 215 for the same script as a number.

Class: standard.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

Only this package's own tests cover it: no public test program and no public test data does.

## Install

- `.package(url: "https://github.com/rule-codes/iso-15924", branch: "main")`
- `.product(name: "ISO 15924", package: "iso-15924")`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `ISO 15924` (library)

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### ISO_15924

- `ISO.15924` (enum)
- `ISO.15924.Alpha4` (struct)
- `ISO.15924.Alpha4.Error` (enum)
- `ISO.15924.Error` (enum)
- `ISO.15924.Numeric` (struct)
- `ISO.15924.Numeric.Error` (enum)
