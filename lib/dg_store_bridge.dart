/// This package is a thin, iOS-only native bridge exposing StoreKit 2's
/// AppTransaction and current entitlements over the MethodChannel
/// 'drawguess/app_transaction'. The host app (Draw & Guess) talks to it
/// directly through that channel; this file exists only because every
/// Flutter plugin package needs a library entry point.
library dg_store_bridge;
