//
//  RutaCulinariaApp.swift
//  RutaCulinaria
//
//  Created by Alumno-06 on 22/10/25.
//

import SwiftUI

@main
struct RutaCulinariaApp: App {
    @StateObject var appState = AppState()
    var body: some Scene {
        /*
        WindowGroup{
            if (!appState.isLoggedIn) {
                HomeView()
            } else {
                LoginView()
            }
        }
         */
        
        WindowGroup {
            //LoginView()
            ContentView().environmentObject(appState)
        }
    }
}
