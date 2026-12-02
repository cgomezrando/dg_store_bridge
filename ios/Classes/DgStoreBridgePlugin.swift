import Flutter
import UIKit
import StoreKit

@available(iOS 16.0, *)
public class DgStoreBridgePlugin: NSObject, FlutterPlugin {

  public static func register(with registrar: FlutterPluginRegistrar) {
    let channel = FlutterMethodChannel(
      name: "drawguess/app_transaction",
      binaryMessenger: registrar.messenger()
    )
    let instance = DgStoreBridgePlugin()
    registrar.addMethodCallDelegate(instance, channel: channel)
  }

  public func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
    switch call.method {
    case "appTransaction":
      Task { result(await Self.currentAppTransaction()) }
    case "refreshAppTransaction":
      Task { result(await Self.refreshedAppTransaction()) }
    case "entitlements":
      Task { result(await Self.currentEntitlements()) }
    default:
      result(FlutterMethodNotImplemented)
    }
  }

  // MARK: - AppTransaction

  private static func currentAppTransaction() async -> [String: Any] {
    do {
      let shared = try await AppTransaction.shared
      return mapAppTransaction(shared)
    } catch {
      return ["error": "\(error)"]
    }
  }

  private static func refreshedAppTransaction() async -> [String: Any] {
    do {
      try await AppTransaction.refresh()
      let shared = try await AppTransaction.shared
      return mapAppTransaction(shared)
    } catch {
      return ["error": "\(error)"]
    }
  }

  private static func mapAppTransaction(
    _ verification: VerificationResult<AppTransaction>
  ) -> [String: Any] {
    switch verification {
    case .unverified(let transaction, _):
      return [
        "verified": false,
        "environment": environmentString(transaction.environment),
        "originalAppVersion": transaction.originalAppVersion,
      ]
    case .verified(let transaction):
      return [
        "verified": true,
        "environment": environmentString(transaction.environment),
        "originalAppVersion": transaction.originalAppVersion,
      ]
    }
  }

  private static func environmentString(_ env: AppStore.Environment) -> String {
    switch env {
    case .production: return "Production"
    case .sandbox: return "Sandbox"
    case .xcode: return "Xcode"
    default: return "\(env)"
    }
  }

  // MARK: - Entitlements

  private static func currentEntitlements() async -> [[String: Any]] {
    var items: [[String: Any]] = []
    for await verification in Transaction.currentEntitlements {
      switch verification {
      case .unverified(let transaction, _):
        items.append([
          "verified": false,
          "productId": transaction.productID,
          "purchaseDate": Int(transaction.purchaseDate.timeIntervalSince1970 * 1000),
        ])
      case .verified(let transaction):
        items.append([
          "verified": true,
          "productId": transaction.productID,
          "purchaseDate": Int(transaction.purchaseDate.timeIntervalSince1970 * 1000),
        ])
      }
    }
    return items
  }
}
