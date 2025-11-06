//
//  LoginView.swift
//  RutaCulinaria
//
//  Created by Alumno-06 on 22/10/25.
//

import SwiftUI

struct LoginView: View {
    
    @EnvironmentObject var appState:AppState;
    @State private var user = "";
    @State private var password = "";
    @State private var message = "";

    var body: some View {
        // sirve para que todo lo que coloque dentro se va a alinear de manera vertical, HStack es para vertical
        VStack{
            Spacer()
            // Image("rocoto-relleno")
            // Image("rocoto-relleno").resizable()
            Text("Bienvenido a Ruta Culinaria").font(.title).foregroundColor(Color.cyan).bold()
            Image("rocoto-relleno").resizable().scaledToFit().frame(width: 180, height: 250).clipShape(Circle())
            
            TextField("Usuario", text:$user).textFieldStyle(RoundedBorderTextFieldStyle()).padding().frame(width: 250, height: 50)
            SecureField("Contraseña", text:$password).textFieldStyle(RoundedBorderTextFieldStyle()).padding().frame(width: 250, height: 50)
            
            Button("Ingresar"){
                validarLogin()
                // print("Se presionó el botón")
                /*

                */
            }.padding(10).background(Color.cyan).cornerRadius(10).foregroundColor(Color.white).bold()
            
            Text(message).padding(.top, 40)
            
            Spacer()
        }
    }
    
    func validarLogin() {
        if user == "Admin" && password == "1234"{
            appState.isLoggedIn = true
            message = "Bienvenido \(user)!"
        } else {
            message = "Credenciales incorrectas..."
        }
    }
}

#Preview {
    LoginView()
}


/*
import SwiftUI

struct LoginView: View {
    var body: some View {
        
        ZStack {
            //Image("rocoto-relleno")
            
            Image("food-1")
                .resizable()
                .scaledToFill()
                .ignoresSafeArea()
        
            
            VStack {
                Text("Bienvenido a Ruta Culinaria")
                    .font(.title)
                    .foregroundColor(.black)
                    .bold()
                    .background(Color.white)
                    .padding(.bottom, 100)
                
                VStack(spacing: 16){
                    TextField("Usuario", text: .constant(""))
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                        .padding(10)
                        .frame(width: 250, height: 50)
                    
                    SecureField("Contraseña", text: .constant(""))
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                        .padding(10)
                        .frame(width: 250, height: 50)
                }.padding(.bottom, 50)

                Button("Ingresar") {
                    print("Se presionó el botón")
                }
                .padding(.vertical, 10)
                .padding(.horizontal, 10)
                .background(Color.green)
                .cornerRadius(10)
                .foregroundColor(.white)
                .bold()
                
            }
        }
    }
}

#Preview {
    LoginView()
}
*/
