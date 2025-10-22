//
//  LoginView.swift
//  RutaCulinaria
//
//  Created by Alumno-06 on 22/10/25.
//

import SwiftUI

struct LoginView: View {
    var body: some View {
        // sirve para que todo lo que coloque dentro se va a alinear de manera vertical, HStack es para vertical
        VStack{
            // Image("fork.knife.circle")
            Text("Bienvenido a Ruta Culinaria 🍲").font(.title).foregroundColor(Color.cyan).bold()
            
            TextField("Usuario", text:.constant("")).textFieldStyle(RoundedBorderTextFieldStyle()).padding(10).frame(width: 250, height: 50)
            SecureField("Contraseña", text:.constant("")).textFieldStyle(RoundedBorderTextFieldStyle()).padding(10).frame(width: 250, height: 50)
            
            Button("Ingresar"){
                print("Se presionó el botón")
            }.padding(10).background(Color.green).cornerRadius(10).foregroundColor(Color.white).bold()
        }
    }
}

#Preview {
    LoginView()
}
