import XCTest

@testable import Real_time_Markets_Watchlist

final class PriceChangeTests: XCTestCase {
    
    func test_percentChange_whenPriceRises_returnsPositivePercentage() throws {
        let result = try XCTUnwrap(percentChange(from: 100, to: 110))
        XCTAssertEqual(result, 10, accuracy: 0.0001)
    }
    
    func test_percentChange_whenPriceFalls_returnsNegativePercentage() throws {
        let result = try XCTUnwrap(percentChange(from: 100, to: 95))
        XCTAssertEqual(result, -5, accuracy: 0.0001)
    }
    
    func test_percentChange_whenOldPriceIsZero_returnsNil() throws {
        XCTAssertNil(percentChange(from: 0, to: 10))
    }
    
    func test_percentChange_whenPriceUnchanged_returnZero() {
        let result = percentChange(from: 0, to: 0)
        XCTAssertNil(result)
    }
    
    func test_percentChange_whenPriceDropsToZero_returnsMinus100() throws {
        let result = try XCTUnwrap(percentChange(from: 100, to: 0))
        XCTAssertEqual(result, -100, accuracy: 0.0001)
    }
}
