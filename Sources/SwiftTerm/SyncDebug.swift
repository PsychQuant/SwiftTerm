//
// SyncDebug.swift
//
// Shim: upstream commit 9446f60 introduced `SyncDebug.log(...)` call-sites
// referencing a `SyncDebug` type that was never committed (it appears Miguel
// kept the type local to his working tree). This file restores buildability
// by providing a no-op `log` until upstream lands the real definition.
//
// Added by PsychQuant/Logos fork (logos-renderer-base branch).
//
import Foundation

enum SyncDebug {
    @inlinable
    static func log(_ message: @autoclosure () -> String) {
        // No-op. Re-enable by switching to print/os_log when debugging
        // DEC 2026 synchronized-output buffering.
    }
}
