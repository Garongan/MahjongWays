//
//  AppState.swift
//  MahjongWays
//
//  Created by Alvindo Tri Jatmiko on 13/09/25.
//

import Foundation

struct spinObject: Identifiable {
    var id: Int
    var value: Int
}

enum SpinType: String, CaseIterable, Identifiable {
    case spin, spinUntilWin, spin50
    var id: Self { self }
}

@Observable
class AppState {
    var spinArray: [Int: [spinObject]] = [:]
    var spinCount: Int = 0

    func load() {
        for i in 1...3 {
            for j in 1...11 {
                spinArray[i, default: []].append(
                    spinObject(id: i * 10 + j, value: j)
                )
            }
        }
    }

    func spin() {
        var newSpinArray: [Int: [spinObject]] = [:]

        for (key, values) in spinArray {
            var newValues: [spinObject] = []
            for value in values {
                newValues.append(
                    spinObject(id: value.id, value: Int.random(in: 1...11))
                )
            }
            newSpinArray[key, default: []].append(contentsOf: newValues)
        }

        spinArray = newSpinArray
        spinCount += 1
    }

    func spin50() async {
        do {
            for _ in 1...50 {
                spin()
                try await Task.sleep(for: .milliseconds(100))
            }
        } catch {
            NSLog(error.localizedDescription)
        }
    }

    func spinUntilWin() async {
        do {
            while !checkWin() {
                spin()
                try await Task.sleep(for: .milliseconds(100))
            }
        } catch {
            NSLog(error.localizedDescription)
        }
    }

    func checkWin() -> Bool {

        let index = 6
        let firstValue = spinArray[1]?[index].value ?? 0
        let secondValue = spinArray[2]?[index].value ?? 0
        let thirdValue = spinArray[3]?[index].value ?? 0

        return firstValue == secondValue && secondValue == thirdValue
    }
}
