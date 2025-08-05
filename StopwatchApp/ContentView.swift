//
//  ContentView.swift
//  StopwatchApp
//
//  Created by Aakash Verma on 03/08/25.
//

import SwiftUI

/**
 * Main ContentView for the Stopwatch App
 * 
 * This view serves as the primary interface for the stopwatch application.
 * It includes all core functionality: time display, control buttons, lap list,
 * and settings access. The view uses SwiftUI's declarative syntax and
 * follows MVVM architecture patterns.
 */
struct ContentView: View {
    @EnvironmentObject var stopwatchManager: StopwatchManager
    @State private var showingSettings = false
    
    var body: some View {
        NavigationView {
            VStack(spacing: 30) {
                // Status Indicator
                StatusIndicatorView()
                    .padding(.top, 20)
                
                // Time Display
                TimeDisplayView()
                    .padding(.top, 20)
                
                // Control Buttons
                ControlButtonsView()
                
                // Lap List
                LapListView()
                    .frame(maxHeight: 300)
                
                Spacer()
            }
            .padding()
            .background(stopwatchManager.customSettings.backgroundColor == .clear ? Color(.systemBackground) : stopwatchManager.customSettings.backgroundColor)
            .navigationTitle("Stopwatch")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: {
                        showingSettings = true
                    }) {
                        Image(systemName: "gear")
                            .foregroundColor(stopwatchManager.customSettings.buttonColor)
                    }
                }
            }
        }
        .sheet(isPresented: $showingSettings) {
            SettingsView()
                .environmentObject(stopwatchManager)
        }
    }
}

/// Status indicator showing current stopwatch state
struct StatusIndicatorView: View {
    @EnvironmentObject var stopwatchManager: StopwatchManager
    
    var body: some View {
        HStack {
            Circle()
                .fill(stopwatchManager.isRunning ? Color.green : Color.gray)
                .frame(width: 12, height: 12)
                .scaleEffect(stopwatchManager.isRunning ? 1.2 : 1.0)
                .animation(.easeInOut(duration: 0.3), value: stopwatchManager.isRunning)
                .overlay(
                    // Only show pulsing animation when running
                    Circle()
                        .stroke(stopwatchManager.isRunning ? Color.green.opacity(0.5) : Color.clear, lineWidth: 2)
                        .scaleEffect(stopwatchManager.isRunning ? 1.5 : 1.0)
                        .opacity(stopwatchManager.isRunning ? 0.8 : 0)
                        .animation(stopwatchManager.isRunning ? .easeInOut(duration: 1).repeatForever(autoreverses: true) : .easeInOut(duration: 0.3), value: stopwatchManager.isRunning)
                )
            
            Text(stopwatchManager.isRunning ? "Running" : "Stopped")
                .font(.caption)
                .foregroundColor(.secondary)
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 6)
        .background(
            Capsule()
                .fill(Color(.systemGray6))
        )
    }
}

/// Displays the current time with customizable styling
struct TimeDisplayView: View {
    @EnvironmentObject var stopwatchManager: StopwatchManager
    
    var body: some View {
        VStack(spacing: 10) {
            Text(stopwatchManager.formattedTime)
                .font(.system(size: 60, weight: .thin, design: .monospaced))
                .foregroundColor(stopwatchManager.customSettings.digitColor)
                .animation(.easeInOut(duration: 0.1), value: stopwatchManager.elapsedTime)
                .scaleEffect(stopwatchManager.isRunning ? 1.05 : 1.0)
                .animation(.easeInOut(duration: 0.3), value: stopwatchManager.isRunning)
//                .overlay(
//                    // Pulsing animation when running
//                    Circle()
//                        .stroke(stopwatchManager.customSettings.digitColor.opacity(0.3), lineWidth: 2)
//                        .scaleEffect(stopwatchManager.isRunning ? 1.2 : 0.8)
//                        .opacity(stopwatchManager.isRunning ? 0 : 1)
//                        .animation(.easeInOut(duration: 1).repeatForever(autoreverses: true), value: stopwatchManager.isRunning)
//                )
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 20)
                .fill(Color(.systemBackground))
                .shadow(color: .black.opacity(0.1), radius: 10, x: 0, y: 5)
        )
    }
}

/// Control buttons for start, stop, reset, and lap
struct ControlButtonsView: View {
    @EnvironmentObject var stopwatchManager: StopwatchManager
    
    var body: some View {
        HStack(spacing: 20) {
            // Start/Stop Button
            Button(action: {
                withAnimation(.easeInOut(duration: 0.3)) {
                    if stopwatchManager.isRunning {
                        stopwatchManager.stop()
                    } else {
                        stopwatchManager.start()
                    }
                }
            }) {
                Image(systemName: stopwatchManager.isRunning ? "pause.fill" : "play.fill")
                    .font(.title2)
                    .foregroundColor(.white)
                    .frame(width: 60, height: 60)
                    .background(stopwatchManager.isRunning ? Color.red : Color.green)
                    .clipShape(Circle())
                    .scaleEffect(stopwatchManager.isRunning ? 1.1 : 1.0)
                    .animation(.easeInOut(duration: 0.2), value: stopwatchManager.isRunning)
            }
            
            // Lap Button
            Button(action: {
                withAnimation(.easeInOut(duration: 0.2)) {
                    stopwatchManager.lap()
                }
            }) {
                Text("LAP")
                    .font(.headline)
                    .foregroundColor(.white)
                    .frame(width: 80, height: 50)
                    .background(stopwatchManager.customSettings.buttonColor)
                    .clipShape(buttonShape)
            }
            .disabled(!stopwatchManager.isRunning)
            .opacity(stopwatchManager.isRunning ? 1.0 : 0.5)
            
            // Reset Button
            Button(action: {
                withAnimation(.easeInOut(duration: 0.3)) {
                    stopwatchManager.reset()
                }
            }) {
                Text("RESET")
                    .font(.headline)
                    .foregroundColor(.white)
                    .frame(width: 80, height: 50)
                    .background(Color.orange)
                    .clipShape(buttonShape)
            }
            .disabled(stopwatchManager.isRunning)
            .opacity(stopwatchManager.isRunning ? 0.5 : 1.0)
        }
        .padding(.horizontal)
    }
    
    private var buttonShape: some Shape {
        switch stopwatchManager.customSettings.buttonShape {
        case .rounded:
            return AnyShape(RoundedRectangle(cornerRadius: 10))
        case .circular:
            return AnyShape(Circle())
        case .capsule:
            return AnyShape(Capsule())
        }
    }
}

/// Displays the list of recorded laps
struct LapListView: View {
    @EnvironmentObject var stopwatchManager: StopwatchManager
    
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                Text("Laps")
                    .font(.headline)
                    .foregroundColor(.primary)
                
                Spacer()
                
                Text("\(stopwatchManager.laps.count)")
                    .font(.caption)
                    .foregroundColor(.secondary)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(Color(.systemGray5))
                    .clipShape(Capsule())
                
                // Delete button for laps
                if !stopwatchManager.laps.isEmpty {
                    Button(action: {
                        withAnimation(.easeInOut(duration: 0.3)) {
                            stopwatchManager.clearLaps()
                        }
                    }) {
                        Image(systemName: "trash")
                            .foregroundColor(.red)
                            .font(.caption)
                    }
                    .buttonStyle(.bordered)
                    .controlSize(.small)
                }
            }
            .padding(.horizontal)
            
            if stopwatchManager.laps.isEmpty {
                VStack {
                    Image(systemName: "timer")
                        .font(.system(size: 40))
                        .foregroundColor(.secondary)
                    Text("No laps recorded yet")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
                .frame(maxWidth: .infinity)
                .padding()
            } else {
                ScrollView {
                    LazyVStack(spacing: 8) {
                        ForEach(Array(stopwatchManager.laps.enumerated()), id: \.element.id) { index, lap in
                            LapRowView(lapNumber: index + 1, lap: lap, isFastest: isFastestLap(lap), isSlowest: isSlowestLap(lap))
                                .transition(.asymmetric(
                                    insertion: .scale.combined(with: .opacity),
                                    removal: .slide
                                ))
                        }
                    }
                    .padding(.horizontal)
                }
            }
        }
        .background(
            RoundedRectangle(cornerRadius: 15)
                .fill(Color(.systemBackground))
                .shadow(color: .black.opacity(0.05), radius: 5, x: 0, y: 2)
        )
    }
    
    private func isFastestLap(_ lap: LapTime) -> Bool {
        guard !stopwatchManager.laps.isEmpty else { return false }
        let fastest = stopwatchManager.laps.min { $0.duration < $1.duration }
        return fastest?.id == lap.id
    }
    
    private func isSlowestLap(_ lap: LapTime) -> Bool {
        guard !stopwatchManager.laps.isEmpty else { return false }
        let slowest = stopwatchManager.laps.max { $0.duration < $1.duration }
        return slowest?.id == lap.id
    }
}

/// Individual lap row in the lap list
struct LapRowView: View {
    let lapNumber: Int
    let lap: LapTime
    let isFastest: Bool
    let isSlowest: Bool
    
    var body: some View {
        HStack {
            Text("#\(lapNumber)")
                .font(.caption)
                .foregroundColor(.secondary)
                .frame(width: 30, alignment: .leading)
            
            Spacer()
            
            Text(lap.formattedTime)
                .font(.system(.body, design: .monospaced))
                .foregroundColor(isFastest ? .green : (isSlowest ? .red : .primary))
                .fontWeight(isFastest || isSlowest ? .semibold : .regular)
        }
        .padding(.horizontal, 15)
        .padding(.vertical, 8)
        .background(
            RoundedRectangle(cornerRadius: 8)
                .fill(isFastest ? Color.green.opacity(0.1) : (isSlowest ? Color.red.opacity(0.1) : Color(.systemGray6)))
        )
        .overlay(
            RoundedRectangle(cornerRadius: 8)
                .stroke(isFastest ? Color.green : (isSlowest ? Color.red : Color.clear), lineWidth: 1)
        )
    }
}

/// Settings view for customizing the stopwatch appearance
struct SettingsView: View {
    @EnvironmentObject var stopwatchManager: StopwatchManager
    @Environment(\.dismiss) var dismiss
    
    private let colorOptions = [
        ("red", Color.red),
        ("orange", Color.orange),
        ("yellow", Color.yellow),
        ("green", Color.green),
        ("blue", Color.blue),
        ("purple", Color.purple),
        ("pink", Color.pink)
    ]
    
    var body: some View {
        NavigationView {
            Form {
                Section("Digit Color") {
                    LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 4), spacing: 10) {
                        ForEach(colorOptions, id: \.0) { colorName, color in
                            Circle()
                                .fill(color)
                                .frame(width: 40, height: 40)
                                .overlay(
                                    Circle()
                                        .stroke(stopwatchManager.customSettings.digitColorString == colorName ? Color.blue : Color.clear, lineWidth: 3)
                                )
                                .onTapGesture {
                                    stopwatchManager.customSettings.digitColorString = colorName
                                }
                        }
                    }
                    .padding(.vertical, 5)
                }
                
                Section("Background Color") {
                    LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 4), spacing: 10) {
                        ForEach(colorOptions, id: \.0) { colorName, color in
                            RoundedRectangle(cornerRadius: 8)
                                .fill(color)
                                .frame(height: 40)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 8)
                                        .stroke(stopwatchManager.customSettings.backgroundColorString == colorName ? Color.blue : Color.clear, lineWidth: 3)
                                )
                                .onTapGesture {
                                    stopwatchManager.customSettings.backgroundColorString = colorName
                                }
                        }
                    }
                    .padding(.vertical, 5)
                }
                
                // Clear background option
                HStack {
                    Text("Clear Background")
                        .font(.caption)
                        .foregroundColor(.secondary)
                    Spacer()
                    Button("Set") {
                        stopwatchManager.customSettings.backgroundColorString = "clear"
                    }
                    .buttonStyle(.bordered)
                    .controlSize(.small)
                }
                .padding(.horizontal)
                
                Section("Button Color") {
                    LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 4), spacing: 10) {
                        ForEach(colorOptions, id: \.0) { colorName, color in
                            RoundedRectangle(cornerRadius: 8)
                                .fill(color)
                                .frame(height: 40)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 8)
                                        .stroke(stopwatchManager.customSettings.buttonColorString == colorName ? Color.blue : Color.clear, lineWidth: 3)
                                )
                                .onTapGesture {
                                    stopwatchManager.customSettings.buttonColorString = colorName
                                }
                        }
                    }
                    .padding(.vertical, 5)
                }
                
                Section("Button Shape") {
                    Picker("Shape", selection: $stopwatchManager.customSettings.buttonShape) {
                        ForEach(StopwatchSettings.ButtonShape.allCases, id: \.self) { shape in
                            Text(shape.rawValue).tag(shape)
                        }
                    }
                    .pickerStyle(SegmentedPickerStyle())
                }
            }
            .navigationTitle("Settings")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Done") {
                        dismiss()
                    }
                }
            }
        }
    }
}

#Preview {
    ContentView()
        .environmentObject(StopwatchManager())
}
