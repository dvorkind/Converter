import SwiftUI

struct ContentView: View {
    @FocusState private var valueInputIsFocused: Bool
    @State private var value: Double = 0
    @State private var currentType = UnitType.length
    @State private var currentUnitFrom = "meters"
    @State private var currentUnitTo = "meters"

    var resultValue: Double {
        switch currentType {
        case .temperature:
            return convertTemperature()
        case .length:
            return convertLength()
        case .time:
            return convertTime()
        case .volume:
            return convertVolume()
        }
    }

    func convertTemperature() -> Double {
        let celsius: Double
        switch currentUnitFrom {
        case "Fahrenheit":
            celsius = (value - 32) * 5 / 9
        case "Kelvin":
            celsius = value - 273.15
        default:
            celsius = value
        }

        switch currentUnitTo {
        case "Fahrenheit":
            return celsius * 9 / 5 + 32
        case "Kelvin":
            return celsius + 273.15
        default:
            return celsius
        }
    }

    func convertLength() -> Double {
        let meters: Double
        switch currentUnitFrom {
        case "kilometers":
            meters = value * 1000
        case "feet":
            meters = value * 0.3048
        case "yards":
            meters = value * 0.9144
        case "miles":
            meters = value * 1609.34
        default:
            meters = value
        }

        switch currentUnitTo {
        case "kilometers":
            return meters / 1000
        case "feet":
            return meters / 0.3048
        case "yards":
            return meters / 0.9144
        case "miles":
            return meters / 1609.34
        default:
            return meters
        }
    }

    func convertTime() -> Double {
        let seconds: Double
        switch currentUnitFrom {
        case "minutes":
            seconds = value * 60
        case "hours":
            seconds = value * 60 * 60
        case "days":
            seconds = value * 60 * 60 * 24
        default:
            seconds = value
        }

        switch currentUnitTo {
        case "minutes":
            return seconds / 60
        case "hours":
            return seconds / 60 / 60
        case "days":
            return seconds / 60 / 60 / 24
        default:
            return seconds
        }
    }

    func convertVolume() -> Double {
        let milliliters: Double
        switch currentUnitFrom {
        case "liters":
            milliliters = value * 1000
        case "cups":
            milliliters = value * 236.6
        case "pints":
            milliliters = value * 473.2
        case "gallons":
            milliliters = value * 3785.4
        default:
            milliliters = value
        }
        
        switch currentUnitTo {
        case "liters":
            return milliliters / 1000
        case "cups":
            return milliliters / 236.6
        case "pints":
            return milliliters / 473.2
        case "gallons":
            return milliliters / 3785.4
        default:
            return milliliters
        }
    }

    var body: some View {
        NavigationStack {
            Form {
                Section {
                    Picker("Choose type", selection: $currentType) {
                        ForEach(UnitType.allCases, id: \.self) {
                            Text($0.rawValue)
                        }
                    }
                    .onChange(of: currentType) {
                        currentUnitFrom = currentType.units.first ?? ""
                        currentUnitTo = currentType.units.first ?? ""
                    }

                }
                Section("Units from...") {
                    Picker("", selection: $currentUnitFrom) {
                        ForEach(currentType.units, id: \.self) {
                            Text($0)
                        }
                    }
                    .pickerStyle(.segmented)
                }
                Section("Units to...") {
                    Picker("", selection: $currentUnitTo) {
                        ForEach(currentType.units, id: \.self) {
                            Text($0)
                        }
                    }
                    .pickerStyle(.segmented)
                }
                Section("Unit value") {
                    TextField("0", value: $value, format: .number)
                        .keyboardType(.decimalPad)
                        .focused($valueInputIsFocused)
                }
                if !currentUnitFrom.isEmpty && !currentUnitTo.isEmpty {
                    Section("Result") {
                        Text(
                            "\(value.formatted()) \(currentUnitFrom) is \(resultValue.formatted()) \(currentUnitTo)"
                        )
                    }
                }
            }
            .navigationTitle("Converter")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                if valueInputIsFocused {
                    Button("Done") {
                        valueInputIsFocused = false
                    }
                }
            }
        }
    }
}

enum UnitType: String, CaseIterable {
    case temperature = "Temperature"
    case length = "Length"
    case time = "Time"
    case volume = "Volume"

    var units: [String] {
        switch self {
        case .temperature:
            return ["Celsius", "Fahrenheit", "Kelvin"]
        case .length:
            return ["meters", "kilometers", "feet", "yards", "miles"]
        case .time:
            return ["seconds", "minutes", "hours", "days"]
        case .volume:
            return ["milliliters", "liters", "cups", "pints", "gallons"]
        }
    }
}

#Preview {
    ContentView()
}
