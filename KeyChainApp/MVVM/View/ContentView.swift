//
//  ContentView.swift
//  KeyChainApp
//
//  Created by Thirumalai Ganesh G on 21/11/25.
//

import SwiftUI

struct ContentView: View {
    @State private var model = ContentViewModel()
    @State private var acckey: String = ""
    
    @State private var endata: Data?
    @State private var retkey: String = ""

    
    var body: some View {
        NavigationStack {
            ZStack {
                GeometryReader { geo in
                    VStack(spacing: 15.0) {
                        HStack(spacing: 10.0) {
                            Image(systemName: "key")
                                .imageScale(.large)
                                .foregroundStyle(.tint)
                            
                            Text("\(retkey)")
                        }
                        
                        TextField("Enter the Key", text: $acckey)
                            .textFieldStyle(.roundedBorder)
                        
                        HStack {
                            CustomButton(name: "Save") {
                                // MARK: - Store in KeyChain
                                let data = acckey.data(using: .utf8)!
                                let status = KeyChainManager.saveToKeyCahin(key: keychainkey, data: data)
                                print("saved", status)
                                
                                // MARK: - Encryption data
                                //endata = model.encrypt(acckey)
                                acckey = ""
                            }
                            .opacity(acckey.isEmpty ? 0.5 : 1.0)
                            .disabled(acckey.isEmpty)
                            .frame(width: geo.size.width/3.5, height: 40.0)
                            .btnStyle(buttonSize: 15.0)

                            CustomButton(name: "Retrive") {
                                // MARK: - Retrieve in KeyChain
                                if let data = KeyChainManager.getFromKeyChain(key: keychainkey) {
                                    retkey = String(data: data, encoding: .utf8) ?? ""
                                }

                                // MARK: - Decryption data
                                //if let data = endata {
                                  //  retkey = model.decrypt(data)
                                //}
                            }
                            .frame(width: geo.size.width/3.5, height: 40.0)
                            .btnStyle(buttonSize: 15.0)

                            CustomButton(name: "Delete") {
                                
                                // MARK: - Delete

                                if KeyChainManager.deleteKeyChain(key: keychainkey) {
                                    acckey = ""
                                    retkey = ""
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
