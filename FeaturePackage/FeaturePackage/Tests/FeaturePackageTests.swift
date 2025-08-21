import BaseTestSuite
@testable import FeaturePackage
import Foundation
import Testing

// The only difference between the two examples is that one is extending a suite defined in another module.

extension BaseTestSuite {
  @MainActor
  struct BugExample {
    // If you run this test by itself, the tests will pass because this isn't run.
    @Test("Run me and the tests will pass even though this should fail.")
    func example() async throws {
      #expect(false)
    }
  }
}

@Suite
public struct InFileBaseTestSuite {}

extension InFileBaseTestSuite {
  @MainActor
  struct WorkingExample {
    // If you run this test by itself, the tests will fail because this gets run as expected.
    @Test("Run me and the tests will fail as expected.")
    func example() async throws {
      #expect(false)
    }
  }
}
