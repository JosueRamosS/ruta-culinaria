//
//  Usuario.swift
//  Temporal
//
//  Created by Alumno-06 on 5/11/25.
//

import SwiftUI
import Foundation
import Combine

class Usuario:ObservableObject {
    @Published var nombre = "Josué" // Genera una notificación automática cada vez que esta variable cambia.
    @Published var apellido = "Ramos"
    
    func cambiarNombre() {
        self.nombre = "Alberto"
    }
}
