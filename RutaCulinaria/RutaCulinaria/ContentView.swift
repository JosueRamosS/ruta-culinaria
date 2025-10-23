//
//  ContentView.swift
//  RutaCulinaria
//
//  Created by Alumno-06 on 22/10/25.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack {
            Text("Encabezado")
            
            HStack {
                Text("Izquierda")
                // Spacer() // -> hace que Izquierda y Derecha estén en los bordes, crea un espacio entre ambos
                Text("Derecha")
            }

            ZStack {
                Text("Superposición")
                Image("food").resizable().scaledToFill()
                Color.yellow
            }
            
        }

    }
}


 #Preview {
 ContentView()
 }
