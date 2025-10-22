//
//  LoginView.swift
//  SegundoApp
//
//  Created by Alumno-06 on 22/10/25.
//

import SwiftUI

struct SegundaVentanaView: View {
    var body: some View {
        Text("UNSA").font(.title).foregroundColor(.blue).bold().monospaced()
        Button(action: {
            print("Hola desde el botón")
        }){
            Text("Saludar").padding().background(Color.green).foregroundColor(.white).cornerRadius(8)
        }.buttonStyle(.plain)
    }
}

#Preview {
    SegundaVentanaView()
}
