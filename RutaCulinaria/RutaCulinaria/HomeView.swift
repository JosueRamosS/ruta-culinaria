//
//  HomeView.swift
//  RutaCulinaria
//
//  Created by Alumno-06 on 5/11/25.
//

import SwiftUI

struct HomeView: View {
    var body: some View {
        NavigationStack{
            ScrollView{
                VStack {
                    
                    Text("Bienvenido a la app de Ruta Culinaria").padding(.top, 25).padding(.bottom, 25);
                    //Spacer();
                    
                    //NavigationLink(destination:PlatosView()){
                        ZStack{
                            Image("platos")
                                .resizable()
                            //.scaledToFill()
                                .aspectRatio(contentMode: .fill)
                                .frame(width: 150, height: 150);
                            NavigationLink("Recomendación del Chef", destination: PlatosView())
                                .font(.headline)
                                .padding(10)
                                .foregroundColor(.white)
                                .background(Color.black.opacity(0.3))
                                .cornerRadius(8)
                                .padding(10);
                        }.padding(.top, 32.5);
                    //}
                    //Spacer();
                    ZStack{
                        Image("c4")
                            .resizable()
                            .aspectRatio(contentMode: .fill)
                        //.scaledToFill()
                            .frame(width: 150, height: 150);
                        Text("Chef del día")
                            .font(.headline)
                            .padding(10)
                            .foregroundColor(.white)
                            .background(Color.black.opacity(0.3))
                            .cornerRadius(8)
                            .padding(10);
                    }.padding(.top, 65);
                    
                    //Spacer()
                    ZStack{
                        Image("mapa")
                            .resizable()
                        //.scaledToFill()
                            .aspectRatio(contentMode: .fill)
                            .frame(width: 150, height: 150);
                        Text("Ubicación del restaurante")
                            .font(.headline)
                            .padding(10)
                            .foregroundColor(.white)
                            .background(Color.black.opacity(0.3))
                            .cornerRadius(8)
                            .padding(10);
                    }.padding(.top, 65);
                    
                }.frame(maxWidth: .infinity)
            }
        }
    }
}
