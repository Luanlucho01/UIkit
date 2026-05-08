//
//  ContentView.swift
//  UIkit
//
//  Created by user280629 on 5/8/26.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        #if canImport(UIKit)
        GaleriaUIKitContainer()
            .ignoresSafeArea()
        #else
        Text("Abra o app em um simulador iOS para usar UIKit.")
            .padding()
        #endif
    }
}

#if canImport(UIKit)
import UIKit

struct GaleriaUIKitContainer: UIViewControllerRepresentable {
    func makeUIViewController(context: Context) -> UINavigationController {
        UINavigationController(rootViewController: GaleriaViewController())
    }

    func updateUIViewController(_ uiViewController: UINavigationController, context: Context) {}
}
#endif

#Preview {
    ContentView()
}
