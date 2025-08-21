# BaseTestSuiteBugExample

When running tests in an extension on a Suite that is stored in a separate module, individual tests do not get run when run by themselves. The whole test target must be run to get the tests to run.

Take a look at [FeaturePackageTests.swift](/FeaturePackage/FeaturePackage/Tests/FeaturePackageTests.swift) for examples.

![](/example.png)
