//
//  ContentView.swift
//  KeyChainApp
//
//  Created by Thirumalai Ganesh G on 21/11/25.
//

import SwiftUI

struct ContentView: View {
    @State private var acckey: String = ""
    
    var body: some View {
        NavigationStack {
            ZStack {
                GeometryReader { geo in
                    VStack(spacing: 15.0) {
                        Image(systemName: "key")
                            .imageScale(.large)
                            .foregroundStyle(.tint)
                        
                        Text("\(acckey)")
                        
                        TextField("Enter the Key", text: $acckey)
                            .textFieldStyle(.roundedBorder)
                        
                        HStack {
                            CustomButton(name: "Save") {
                                saveKeyChain(value: acckey)
                            }
                            .frame(width: geo.size.width/3.5, height: 40.0)
                            .btnStyle(buttonSize: 15.0)

                            CustomButton(name: "Retrive") {
                                acckey = getKeyChain()
                            }
                            .frame(width: geo.size.width/3.5, height: 40.0)
                            .btnStyle(buttonSize: 15.0)

                            CustomButton(name: "Delete") {
                                if deleKeyChain() {
                                    acckey = ""
                                }
                            }
                            .frame(width: geo.size.width/3.5, height: 40.0)
                            .btnStyle(buttonSize: 15.0)
                        }
                    }
                    .padding()
                    .frame(maxWidth: .infinity)
                }
            }.frame(maxWidth: .infinity, maxHeight: .infinity)
        }
    }
    
    private func saveKeyChain(value: String) {
        let key = "accessToken"
        let isKC = KeyChainModel.saveToKeyCahin(key: key, value: value)
        print("save: \(isKC)")
    }
    
    private func getKeyChain() -> String {
        let key = "accessToken"
        let kc = KeyChainModel.getFromKeyChain(key: key) ?? ""
        return kc
    }
    
    private func deleKeyChain() -> Bool {
        let key = "accessToken"
        let status = KeyChainModel.deleteKeyChain(key: key)
        return status
    }
}

#Preview {
    ContentView()
}

struct CustomButton: View {
    @State var name: String = ""
    
    let action: (() -> Void)?
    
    var body: some View {
        Button(action: {
            action?()
        }, label: {
            Text(name)
        })
    }
}

struct ButtonModifier: ViewModifier {
    var buttonSize: CGFloat
    func body(content: Content) -> some View {
        content
            .font(Font.system(size: buttonSize, weight: .bold))
            .background(.cyan)
            .foregroundStyle(.white)
            .cornerRadius(20.0)
    }
}

extension View {
    func btnStyle(buttonSize: CGFloat) -> some View {
        self.modifier(ButtonModifier(buttonSize: buttonSize))
    }
}
