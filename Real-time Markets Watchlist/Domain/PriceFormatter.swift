import Foundation

struct PriceFormatter {
    let locale: Locale
    
    func string(_ value: Double, currencyCode: String) -> String {
        if abs(value) < 1 && value != 0 {
            return value.formatted(.currency(code: currencyCode).locale(locale).precision(.significantDigits(2...8)))
        }
        return value.formatted(.currency(code: currencyCode).locale(locale))
    }
}
