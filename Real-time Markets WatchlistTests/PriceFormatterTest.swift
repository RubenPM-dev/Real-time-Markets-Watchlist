import XCTest

@testable import Real_time_Markets_Watchlist

final class PriceFormatterTest: XCTestCase {
    
    private let usd = Locale(identifier: "en_US")
    
    func test_format_standardValue_groupsThousandsWithTwoDecimals() {
        let formatter = PriceFormatter(locale: usd)
        XCTAssertEqual(formatter.string(1234.5, currencyCode: "USD"), "$1,234.50")
    }
    
    func test_format_roundsToTwoDecimals() {
        let formatter = PriceFormatter(locale: usd)
        XCTAssertEqual(formatter.string(1234.567, currencyCode: "USD"), "$1,234.57")
    }
    
    func test_format_smallValueCase() {
        let formatter = PriceFormatter(locale: usd)
        XCTAssertEqual(formatter.string(0.0000123, currencyCode: "USD"), "$0.0000123")
    }
    
    func test_format_zeroValueCase() {
        let formatter = PriceFormatter(locale: usd)
        XCTAssertEqual(formatter.string(0.0, currencyCode: "USD"), "$0.00")
    }
}
