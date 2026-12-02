# dg_store_bridge

Internal, iOS-only Flutter plugin for **Draw & Guess**. Exposes StoreKit 2's
`AppTransaction` and `Transaction.currentEntitlements` over the
`drawguess/app_transaction` MethodChannel, so the app can detect users who
bought it before it became free with in-app purchases.

Not published to pub.dev — consumed directly via a `git:` dependency.
