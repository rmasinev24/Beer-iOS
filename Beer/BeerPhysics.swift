import Foundation
enum BeerPhysics {
    static func nextLevel(current: Double, pitch: Double, deltaTime: Double) -> Double {
        let level = min(max(current, 0), 1)
        let dt = min(max(deltaTime, 0), 0.1)
        return max(0, level - max(0, pitch - 0.48) * 0.105 * dt)
    }
    static func refilledLevel(current: Double, amount: Double = 0.55) -> Double {
        min(1, max(0, current) + amount)
    }
}
