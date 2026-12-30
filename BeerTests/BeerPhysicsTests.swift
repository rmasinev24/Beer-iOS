import XCTest
@testable import Beer
final class BeerPhysicsTests: XCTestCase {
    func testUprightPhoneDoesNotDrainBeer() {
        XCTAssertEqual(BeerPhysics.nextLevel(current: 0.7, pitch: 0.1, deltaTime: 0.1), 0.7, accuracy: 0.0001)
    }
    func testTiltTowardUserDrainsBeer() {
        XCTAssertLessThan(BeerPhysics.nextLevel(current: 0.7, pitch: 1.0, deltaTime: 0.1), 0.7)
    }
    func testBeerNeverGoesBelowZero() {
        XCTAssertEqual(BeerPhysics.nextLevel(current: 0.01, pitch: 2.0, deltaTime: 0.1), 0)
    }
    func testRefillIsCappedAtOne() {
        XCTAssertEqual(BeerPhysics.refilledLevel(current: 0.8), 1)
    }
}
