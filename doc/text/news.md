# News

## 1.0.8: 2026-12-11

### Improvements

  * Changed to raise `ChupaText::InvalidDataError` on invalid
    xls. It was just logged. So callers couldn't distinguish it from
    empty text.

## 1.0.7: 2026-12-09

### Fixes

  * Removed `size` from attributes.

    * It's already available as a property of the extracted data.
      So it isn't needed as an attribute. It caused a duplicated
      `size` key error on formatting as JSON with json 3.0.0 or later.

## 1.0.6: 2019-06-13

### Improvements

  * Removed needless target extension.

## 1.0.5: 2019-03-28

### Improvements

  * Simplified extracted text.

## 1.0.4: 2019-03-01

### Improvements

  * Added error processing for broken file.

## 1.0.3: 2019-02-25

### Improvements

  * Added support for target score.

## 1.0.2: 2018-06-18

### Improvements

  * Added support for multi-byte filename.

## 1.0.1: 2017-07-06

### Improvements

  * Added support for .xls file.

## 1.0.0: 2017-04-28

The first release!!!
