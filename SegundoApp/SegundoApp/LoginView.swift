import SwiftUI

struct LoginView: View {
    @State private var email: String = ""
    @State private var password: String = ""
    @State private var showError: Bool = false

    var body: some View {
        VStack(spacing: 20) {
            Text("Iniciar Sesión")
                .font(.largeTitle)
                .bold()

            TextField("Correo electrónico", text: $email)
                .textFieldStyle(RoundedBorderTextFieldStyle())
                .keyboardType(.emailAddress)

            SecureField("Contraseña", text: $password)
                .textFieldStyle(RoundedBorderTextFieldStyle())

            if showError {
                Text("Campos vacíos. Intenta de nuevo.")
                    .foregroundColor(.red)
                    .font(.caption)
            }

            Button(action: {
                if email.isEmpty || password.isEmpty {
                    showError = true
                } else {
                    showError = false
                    // Aquí podrías llamar a una función de autenticación
                    print("Iniciando sesión con \(email)")
                }
            }) {
                Text("Ingresar")
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(10)
            }

            Spacer()
        }
        .padding()
    }
}

#Preview {
    LoginView()
}
