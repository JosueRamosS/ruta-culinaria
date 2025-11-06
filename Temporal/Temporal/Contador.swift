//
//  Contador.swift
//  Temporal
//
//  Created by Alumno-06 on 5/11/25.
//

import Foundation

class Contador:ObservableObject {
    @Published var contador = 0;
    
    func incrementar(){
        contador += 1;
    }
    
    func decrementar(){
        contador -= 1;
    }
}
