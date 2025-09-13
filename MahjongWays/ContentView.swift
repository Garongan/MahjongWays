//
//  ContentView.swift
//  MahjongWays
//
//  Created by Alvindo Tri Jatmiko on 13/09/25.
//

import SwiftUI

struct ContentView: View {
    @Environment(AppState.self) var state
    @State private var selectedSpinType: SpinType = .spin

    var body: some View {
        VStack {
            HStack {
                Text("Spin Count: \(state.spinCount)")
                    .font(.headline)
                
                Spacer()
            }
            
            HStack {
                ForEach(
                    state.spinArray.sorted(by: { $0.key < $1.key }),
                    id: \.key
                ) { key, items in
                    VStack {
                        ForEach(items) { obj in
                            CardView(obj: obj, isWin: state.checkWin())
                        }
                    }
                }
            }
        }
        .toolbar(content: {
            ToolbarItem(placement: .bottomBar) {
                HStack {
                    Picker("Spin Type", selection: $selectedSpinType) {
                        Text("One Time").tag(SpinType.spin)
                        Text("50 Spin").tag(SpinType.spin50)
                        Text("Until Win").tag(SpinType.spinUntilWin)
                    }
                    
                    Button {
                        switch selectedSpinType {
                            case .spin:
                                state.spin()
                            case .spin50:
                                Task {
                                    await state.spin50()
                                }
                            case .spinUntilWin:
                                Task {
                                    await state.spinUntilWin()
                                }
                        }
                    } label: {
                        Text("Spin")
                    }
                    .buttonStyle(.borderedProminent)
                }
            }
            
        })
        .padding()
        .onAppear {
            state.load()
        }
    }
}

struct CardView: View {
    let obj: spinObject
    let isWin: Bool

    var body: some View {
        Text("\(obj.value)")
            .bold()
            .padding()
            .frame(maxWidth: .infinity)
            .border(Color.gray)
            .background(
                (obj.id % 10 == 6 && isWin)
                    ? .blue : obj.id % 10 == 6 ? .gray : .clear
            )
            .foregroundStyle(obj.id % 10 == 6 ? .white : .black)
    }
}

#Preview {
    ContentView()
        .environment(AppState())
}
