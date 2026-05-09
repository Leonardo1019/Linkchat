import SwiftUI

struct CreateAccountView: View {

    @Environment(\.dismiss) private var dismiss

    @State private var name            = ""
    @State private var email           = ""
    @State private var password        = ""
    @State private var confirmPassword = ""

    @State private var showPassword        = false
    @State private var showConfirmPassword = false
    @State private var showHome            = false

    private let purple      = Color(red: 0.45, green: 0.25, blue: 1.0)
    private let purpleLight = Color(red: 0.62, green: 0.25, blue: 1.0)

    var passwordStrength: Int {
        var s = 0
        if password.count >= 8                                     { s += 1 }
        if password.rangeOfCharacter(from: .letters) != nil       { s += 1 }
        if password.rangeOfCharacter(from: .decimalDigits) != nil { s += 1 }
        if password.count >= 12                                    { s += 1 }
        return s
    }

    var body: some View {
        GeometryReader { geo in
            let h = geo.size.height
            let w = geo.size.width

            // ── Breakpoints ──────────────────────────────
            let isSE      = h < 680
            let isSmall   = h < 750
            let isRegular = h < 844

            // ── Tamaños adaptativos ──────────────────────
            let hPad:      CGFloat = w * 0.075
            let topPad:    CGFloat = isSE ? 12 : isSmall ? 16 : 20
            let backSize:  CGFloat = isSE ? 34 : 40
            let logoSize:  CGFloat = isSE ? 110 : isSmall ? 130 : isRegular ? 148 : 165
            let logoTop:   CGFloat = isSE ? 4   : isSmall ? 8   : isRegular ? 10  : 14
            let titleSize: CGFloat = isSE ? 24  : isSmall ? 26  : 30
            let subSize:   CGFloat = isSE ? 12  : isSmall ? 13  : 14
            let titleTop:  CGFloat = isSE ? 8   : isSmall ? 10  : 14
            let subTop:    CGFloat = isSE ? 4   : 6
            let fieldsTop: CGFloat = isSE ? 12  : isSmall ? 14  : isRegular ? 18 : 22
            let fieldH:    CGFloat = isSE ? 46  : isSmall ? 48  : 52
            let fieldGap:  CGFloat = isSE ? 9   : isSmall ? 10  : 12
            let btnH:      CGFloat = isSE ? 52  : isSmall ? 54  : 58
            // Espacio entre último campo y botón — proporcional pero cercano
            let btnTop:    CGFloat = isSE ? 18  : isSmall ? 20  : 24
            let bottomPad: CGFloat = isSE ? 28  : isSmall ? 32  : 40

            ZStack {
                // ── Fondo ────────────────────────────────
                Image("background")
                    .resizable()
                    .scaledToFill()
                    .ignoresSafeArea()

                LinearGradient(
                    colors: [
                        Color.black.opacity(0.18),
                        Color.black.opacity(0.52),
                        Color.black.opacity(0.92)
                    ],
                    startPoint: .top,
                    endPoint: .bottom
                )
                .ignoresSafeArea()

                // Glow morado superior
                Circle()
                    .fill(purple.opacity(0.26))
                    .frame(width: w * 0.9, height: w * 0.9)
                    .blur(radius: 88)
                    .offset(y: -h * 0.28)

                // ── Contenido scrollable completo ─────────
                ScrollView(showsIndicators: false) {
                    VStack(alignment: .leading, spacing: 0) {

                        // — Botón back —
                        Button { dismiss() } label: {
                            Image(systemName: "chevron.left")
                                .font(.system(size: isSE ? 14 : 17, weight: .bold))
                                .foregroundColor(.white)
                                .frame(width: backSize, height: backSize)
                                .background(Color.white.opacity(0.12))
                                .clipShape(Circle())
                        }
                        .padding(.top, topPad)
                        .padding(.leading, hPad)

                        // — Logo —
                        HStack {
                            Spacer()
                            Image("crear")
                                .resizable()
                                .scaledToFit()
                                .frame(width: logoSize, height: logoSize)
                                .shadow(color: purple.opacity(0.95), radius: 24)
                                .shadow(color: purple.opacity(0.50), radius: 55)
                                .shadow(color: purpleLight.opacity(0.30), radius: 70)
                            Spacer()
                        }
                        .padding(.top, logoTop)

                        // — Título —
                        HStack(spacing: 8) {
                            Spacer()
                            Text("Crear")
                                .foregroundColor(.white)
                            Text("cuenta")
                                .foregroundColor(purpleLight)
                                .shadow(color: purpleLight.opacity(0.80), radius: 14)
                            Spacer()
                        }
                        .font(.system(size: titleSize, weight: .bold))
                        .padding(.top, titleTop)

                        // — Subtítulo —
                        Text("Completa tus datos para comenzar\na chatear con otras personas.")
                            .font(.system(size: subSize, weight: .medium))
                            .foregroundColor(.white.opacity(0.60))
                            .multilineTextAlignment(.center)
                            .lineSpacing(4)
                            .frame(maxWidth: .infinity)
                            .padding(.top, subTop)

                        // — Campos + Botón en el mismo VStack —
                        VStack(spacing: fieldGap) {
                            InputFieldNeon(
                                title: "Nombre",
                                icon: "person",
                                placeholder: "Ingresa tu nombre",
                                text: $name,
                                fieldHeight: fieldH
                            )
                            InputFieldNeon(
                                title: "Email",
                                icon: "envelope",
                                placeholder: "Ingresa tu email",
                                text: $email,
                                fieldHeight: fieldH
                            )
                            PasswordFieldNeon(
                                title: "Contraseña",
                                placeholder: "Crea una contraseña",
                                text: $password,
                                showPassword: $showPassword,
                                fieldHeight: fieldH
                            )

                            // Barra de fortaleza
                            VStack(alignment: .leading, spacing: 5) {
                                HStack(spacing: 6) {
                                    ForEach(0..<4) { i in
                                        RoundedRectangle(cornerRadius: 4)
                                            .fill(i < passwordStrength
                                                  ? purpleLight
                                                  : Color.white.opacity(0.20))
                                            .frame(height: 3)
                                    }
                                }
                                Text("Usa al menos 8 caracteres con letras y números.")
                                    .font(.system(size: isSE ? 10.5 : 11.5))
                                    .foregroundColor(.white.opacity(0.48))
                            }

                            PasswordFieldNeon(
                                title: "Confirmar contraseña",
                                placeholder: "Confirma tu contraseña",
                                text: $confirmPassword,
                                showPassword: $showConfirmPassword,
                                fieldHeight: fieldH
                            )

                            // — Botón Registrarme (pegado al último campo) —
                            Button { showHome = true } label: {
                                HStack(spacing: 0) {
                                    Spacer()
                                    Text("Registrarme")
                                        .font(.system(size: isSE ? 17 : 19, weight: .bold))
                                        .foregroundColor(.white)
                                    Spacer()
                                    ZStack {
                                        Circle()
                                            .fill(Color.white.opacity(0.20))
                                            .frame(
                                                width:  isSE ? 36 : 40,
                                                height: isSE ? 36 : 40
                                            )
                                        Image(systemName: "arrow.right")
                                            .font(.system(size: isSE ? 15 : 17, weight: .bold))
                                            .foregroundColor(.white)
                                    }
                                    .padding(.trailing, 10)
                                }
                                .frame(height: btnH)
                                .background(
                                    LinearGradient(
                                        colors: [
                                            Color(red: 0.42, green: 0.18, blue: 0.95),
                                            Color(red: 0.60, green: 0.28, blue: 1.0)
                                        ],
                                        startPoint: .leading,
                                        endPoint: .trailing
                                    )
                                )
                                .cornerRadius(20)
                                .shadow(color: purple.opacity(0.60), radius: 20, y: 8)
                                .shadow(color: purple.opacity(0.28), radius: 36, y: 14)
                            }
                            .padding(.top, btnTop - fieldGap) // descuenta el gap ya aplicado
                        }
                        .padding(.horizontal, hPad)
                        .padding(.top, fieldsTop)

                        Spacer(minLength: bottomPad)
                    }
                }
            }
        }
        .fullScreenCover(isPresented: $showHome) {
            HomeView()
        }
    }
}

// MARK: - InputFieldNeon
struct InputFieldNeon: View {
    let title:       String
    let icon:        String
    let placeholder: String
    @Binding var text: String
    var fieldHeight: CGFloat = 52

    private let purple = Color(red: 0.45, green: 0.25, blue: 1.0)

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(title)
                .font(.system(size: 15, weight: .bold))
                .foregroundColor(.white)

            HStack(spacing: 12) {
                Image(systemName: icon)
                    .font(.system(size: 18, weight: .medium))
                    .foregroundColor(purple)
                    .frame(width: 26)

                TextField("", text: $text)
                    .placeholder(when: text.isEmpty) {
                        Text(placeholder)
                            .foregroundColor(.white.opacity(0.48))
                    }
                    .font(.system(size: 15))
                    .foregroundColor(.white)
                    .autocapitalization(.none)
                    .autocorrectionDisabled()
            }
            .padding(.horizontal, 14)
            .frame(height: fieldHeight)
            .background(Color.black.opacity(0.20))
            .overlay(
                RoundedRectangle(cornerRadius: 16)
                    .stroke(purple.opacity(0.60), lineWidth: 1.2)
            )
            .cornerRadius(16)
        }
    }
}

// MARK: - PasswordFieldNeon
struct PasswordFieldNeon: View {
    let title:       String
    let placeholder: String
    @Binding var text:         String
    @Binding var showPassword: Bool
    var fieldHeight: CGFloat = 52

    private let purple = Color(red: 0.45, green: 0.25, blue: 1.0)

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(title)
                .font(.system(size: 15, weight: .bold))
                .foregroundColor(.white)

            HStack(spacing: 12) {
                Image(systemName: "lock")
                    .font(.system(size: 18, weight: .medium))
                    .foregroundColor(purple)
                    .frame(width: 26)

                Group {
                    if showPassword {
                        TextField("", text: $text)
                    } else {
                        SecureField("", text: $text)
                    }
                }
                .placeholder(when: text.isEmpty) {
                    Text(placeholder)
                        .foregroundColor(.white.opacity(0.48))
                }
                .font(.system(size: 15))
                .foregroundColor(.white)
                .autocapitalization(.none)
                .autocorrectionDisabled()

                Button {
                    showPassword.toggle()
                } label: {
                    Image(systemName: showPassword ? "eye.slash" : "eye")
                        .font(.system(size: 20, weight: .medium))
                        .foregroundColor(.white.opacity(0.55))
                }
            }
            .padding(.horizontal, 14)
            .frame(height: fieldHeight)
            .background(Color.black.opacity(0.20))
            .overlay(
                RoundedRectangle(cornerRadius: 16)
                    .stroke(purple.opacity(0.60), lineWidth: 1.2)
            )
            .cornerRadius(16)
        }
    }
}

// MARK: - Placeholder helper
extension View {
    func placeholder<Content: View>(
        when shouldShow: Bool,
        alignment: Alignment = .leading,
        @ViewBuilder placeholder: () -> Content
    ) -> some View {
        ZStack(alignment: alignment) {
            placeholder().opacity(shouldShow ? 1 : 0)
            self
        }
    }
}

#Preview {
    CreateAccountView()
}
