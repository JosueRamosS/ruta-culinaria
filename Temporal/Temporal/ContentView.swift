//
//  ContentView.swift
//  Temporal
//
//  Created by Alumno-06 on 5/11/25.
//

import SwiftUI

struct ContentView: View {
    @ObservedObject var usuario: Usuario = Usuario();
    @ObservedObject var contador: Contador = Contador();
    var body: some View {
        VStack {
            // Text("Holam, \(usuario.nombre)")
            
            Text("\(contador.contador)").bold();
            
            /*
             Button("Cambiar nombre"){
             if (usuario.nombre == "Josué"){
             usuario.nombre = "Carlos";
             }
             else if (usuario.nombre == "Alberto"){
             usuario.nombre = "Josué";
             }
             else{
             usuario.cambiarNombre();
             }
             }.padding(10).background(Color.cyan).cornerRadius(10).foregroundColor(Color.white)
             */
            HStack{
                Button("Aumentar") {
                    contador.incrementar();
                }.padding(10).background(Color.cyan).cornerRadius(10).foregroundColor(Color.white)
                
                Button("Decrementar") {
                    contador.decrementar();
                }.padding(10).background(Color.cyan).cornerRadius(10).foregroundColor(Color.white)
            }

        }
        .padding()
    }
}

#Preview {
    ContentView()
}
