// 174: The device and the screen
//
// UIDevice.current describes the device: its model, system version and kind
// (phone or pad). It also reports the battery and the orientation, but only
// after you ask it to start watching. ProcessInfo tells you about the
// process and the machine: the thermal state, Low Power Mode, memory. The
// Simulator reports the battery as unknown (-1), the orientation as unknown
// until you rotate it, and the thermal state as nominal. Prefer size classes
// (lesson 037) to orientation for layout.
//
// Run: ./run 174

import SwiftUI
import UIKit

public struct Lesson: View {
    public init() {}

    @Environment(\.displayScale) private var displayScale
    @State private var battery = "unknown"
    @State private var orientation = "unknown"
    @State private var thermal = "unknown"
    private let device = UIDevice.current
    private let process = ProcessInfo.processInfo

    public var body: some View {
        GeometryReader { geometry in
            Form {
                Section("UIDevice") {
                    LabeledContent("Model", value: device.model)
                    LabeledContent("System", value: "\(device.systemName) \(device.systemVersion)")
                    LabeledContent("Idiom", value: device.userInterfaceIdiom == .pad ? "pad" : "phone")
                    LabeledContent("Battery", value: battery)
                    LabeledContent("Orientation", value: orientation)
                }
                Section("Screen") {
                    LabeledContent("This view", value: "\(Int(geometry.size.width)) x \(Int(geometry.size.height)) points")
                    LabeledContent("Scale", value: "\(Int(displayScale))x, so a point is \(Int(displayScale)) pixels")
                }
                Section("ProcessInfo") {
                    LabeledContent("Thermal state", value: thermal)
                    LabeledContent("Low Power Mode", value: process.isLowPowerModeEnabled ? "on" : "off")
                    LabeledContent("Processors", value: "\(process.activeProcessorCount)")
                    LabeledContent("Memory", value: Int64(process.physicalMemory).formatted(.byteCount(style: .memory)))
                    LabeledContent("Running for", value: Duration.seconds(process.systemUptime).formatted(.units(allowed: [.hours, .minutes], width: .abbreviated)))
                }
            }
        }
        .onAppear {
            // Both are off until you turn them on, to save power.
            device.isBatteryMonitoringEnabled = true
            device.beginGeneratingDeviceOrientationNotifications()
            update()
            print("battery level \(device.batteryLevel), thermal \(thermal)")
        }
        .onDisappear {
            device.isBatteryMonitoringEnabled = false
            device.endGeneratingDeviceOrientationNotifications()
        }
        // Each of these posts a notification when it changes.
        .onReceive(NotificationCenter.default.publisher(for: UIDevice.orientationDidChangeNotification)) { _ in update() }
        .onReceive(NotificationCenter.default.publisher(for: UIDevice.batteryLevelDidChangeNotification)) { _ in update() }
        .onReceive(NotificationCenter.default.publisher(for: ProcessInfo.thermalStateDidChangeNotification)) { _ in update() }
    }

    func update() {
        // batteryLevel is from 0 to 1, or -1 when it isn't known.
        battery = device.batteryLevel < 0 ? "unknown" : "\(Int(device.batteryLevel * 100))%"
        orientation = switch device.orientation {
        case .portrait: "portrait"
        case .portraitUpsideDown: "upside down"
        case .landscapeLeft, .landscapeRight: "landscape"
        case .faceUp: "face up"
        case .faceDown: "face down"
        default: "unknown"
        }
        // When it's .serious or .critical, do less work: fewer animations,
        // lower frame rates, pause background jobs.
        thermal = switch process.thermalState {
        case .nominal: "nominal"
        case .fair: "fair"
        case .serious: "serious"
        case .critical: "critical"
        @unknown default: "unknown"
        }
    }
}

// TRY IT: rotate the Simulator with Command-Left Arrow and watch the
// orientation and the view's size change.
