// PXColor.swift
// Tokens de cor do Poupex. Gerado a partir de design-tokens/colors.tokens.json,
// que espelha as coleções de variáveis "Paleta" e "Cores" do Figma.
// Use sempre PXColor (semântico) nas telas; PXPalette só para casos especiais.

import SwiftUI
#if canImport(UIKit)
import UIKit
#endif

/// Paleta primitiva (tons 50–900). Não depende de modo claro/escuro.
public enum PXPalette {
    // Green
    public static let green50 = Color(pxHex: 0xF3FCF8)
    public static let green100 = Color(pxHex: 0xD5F5E8)
    public static let green200 = Color(pxHex: 0x94E5C6)
    public static let green300 = Color(pxHex: 0x40D4A6)
    public static let green400 = Color(pxHex: 0x25B289)
    public static let green500 = Color(pxHex: 0x258F6F)
    public static let green600 = Color(pxHex: 0x247B5F)
    public static let green700 = Color(pxHex: 0x226B54)
    public static let green800 = Color(pxHex: 0x1F5543)
    public static let green900 = Color(pxHex: 0x1B3F32)
    // Blue
    public static let blue50 = Color(pxHex: 0xFBF9FF)
    public static let blue100 = Color(pxHex: 0xF0EBFF)
    public static let blue200 = Color(pxHex: 0xD9CEFF)
    public static let blue300 = Color(pxHex: 0xC1B3FE)
    public static let blue400 = Color(pxHex: 0x9E8FFC)
    public static let blue500 = Color(pxHex: 0x726CF9)
    public static let blue600 = Color(pxHex: 0x4F57F8)
    public static let blue700 = Color(pxHex: 0x1E47F6)
    public static let blue800 = Color(pxHex: 0x253AC1)
    public static let blue900 = Color(pxHex: 0x262B88)
    // Purple
    public static let purple50 = Color(pxHex: 0xFCF9FE)
    public static let purple100 = Color(pxHex: 0xF5EAFD)
    public static let purple200 = Color(pxHex: 0xE6CAF9)
    public static let purple300 = Color(pxHex: 0xD8ACF6)
    public static let purple400 = Color(pxHex: 0xC482F2)
    public static let purple500 = Color(pxHex: 0xAE52EC)
    public static let purple600 = Color(pxHex: 0x9E30E9)
    public static let purple700 = Color(pxHex: 0x8D0AE5)
    public static let purple800 = Color(pxHex: 0x7102BD)
    public static let purple900 = Color(pxHex: 0x56028E)
    // Pink
    public static let pink50 = Color(pxHex: 0xFFF8FA)
    public static let pink100 = Color(pxHex: 0xFFE8EF)
    public static let pink200 = Color(pxHex: 0xFFC5D8)
    public static let pink300 = Color(pxHex: 0xFFA1C2)
    public static let pink400 = Color(pxHex: 0xFF69A3)
    public static let pink500 = Color(pxHex: 0xEB2A83)
    public static let pink600 = Color(pxHex: 0xC92970)
    public static let pink700 = Color(pxHex: 0xAF2862)
    public static let pink800 = Color(pxHex: 0x8A244E)
    public static let pink900 = Color(pxHex: 0x631F3A)
    // Gray
    public static let gray50 = Color(pxHex: 0xF8FAFB)
    public static let gray100 = Color(pxHex: 0xE9EEF3)
    public static let gray200 = Color(pxHex: 0xC9D7E2)
    public static let gray300 = Color(pxHex: 0xAAC0D1)
    public static let gray400 = Color(pxHex: 0x8DA0B1)
    public static let gray500 = Color(pxHex: 0x71818E)
    public static let gray600 = Color(pxHex: 0x616F7A)
    public static let gray700 = Color(pxHex: 0x55616B)
    public static let gray800 = Color(pxHex: 0x444D55)
    public static let gray900 = Color(pxHex: 0x32393F)
    // Neutros
    public static let white = Color(pxHex: 0xFFFFFF)
    public static let black = Color(pxHex: 0x000000)
    // Transparências
    public static let black40 = Color(pxHex: 0x000000).opacity(0.4)
}

/// Cores semânticas. Cada uma troca sozinha entre claro e escuro.
public enum PXColor {
    // Brand
    /// Cor principal: botões, toggles, tint do app (claro: pink/500, escuro: pink/400)
    public static let brandPrimary = Color(light: PXPalette.pink500, dark: PXPalette.pink400)
    /// Estado pressionado da cor principal (claro: pink/600, escuro: pink/300)
    public static let brandPrimaryPressed = Color(light: PXPalette.pink600, dark: PXPalette.pink300)
    /// Fundo suave com a cor principal (chips, notas) (claro: pink/50, escuro: pink/900)
    public static let brandPrimarySubtle = Color(light: PXPalette.pink50, dark: PXPalette.pink900)
    /// Texto e ícones sobre Brand/Primary (claro: white, escuro: black)
    public static let brandOnPrimary = Color(light: PXPalette.white, dark: PXPalette.black)
    /// Cor de apoio / destaques secundários (claro: purple/500, escuro: purple/400)
    public static let brandSecondary = Color(light: PXPalette.purple500, dark: PXPalette.purple400)
    /// Destaques suaves na cor principal (selos, seleção) (claro: pink/200, escuro: pink/800)
    public static let brandAccent = Color(light: PXPalette.pink200, dark: PXPalette.pink800)
    // Content
    /// Texto principal (claro: gray/900, escuro: gray/50)
    public static let contentPrimary = Color(light: PXPalette.gray900, dark: PXPalette.gray50)
    /// Texto de apoio, legendas (claro: gray/600, escuro: gray/300)
    public static let contentSecondary = Color(light: PXPalette.gray600, dark: PXPalette.gray300)
    /// Texto e ícones desabilitados (claro: gray/300, escuro: gray/700)
    public static let contentDisabled = Color(light: PXPalette.gray300, dark: PXPalette.gray700)
    /// Texto sobre fundos escuros/claros invertidos (claro: white, escuro: gray/900)
    public static let contentInverted = Color(light: PXPalette.white, dark: PXPalette.gray900)
    /// Texto e links na cor principal (contraste AA) (claro: pink/600, escuro: pink/300)
    public static let contentBrand = Color(light: PXPalette.pink600, dark: PXPalette.pink300)
    // Background
    /// Fundo das telas (claro: gray/50, escuro: black)
    public static let backgroundPrimary = Color(light: PXPalette.gray50, dark: PXPalette.black)
    /// Cards e listas agrupadas (claro: white, escuro: gray/900)
    public static let backgroundCard = Color(light: PXPalette.white, dark: PXPalette.gray900)
    /// Sheets, menus e popovers (claro: white, escuro: gray/800)
    public static let backgroundElevated = Color(light: PXPalette.white, dark: PXPalette.gray800)
    /// Escurecimento atrás de sheets e modais (claro e escuro: black 40%)
    public static let backgroundOverlay = PXPalette.black40
    // Border
    /// Bordas de campos e cards (claro: gray/200, escuro: gray/700)
    public static let borderDefault = Color(light: PXPalette.gray200, dark: PXPalette.gray700)
    /// Separadores e divisórias (claro: gray/100, escuro: gray/800)
    public static let borderSubtle = Color(light: PXPalette.gray100, dark: PXPalette.gray800)
    // Money
    /// Gastei: valores e ícones de saída (claro: pink/600, escuro: pink/300)
    public static let moneyExpense = Color(light: PXPalette.pink600, dark: PXPalette.pink300)
    /// Gastei: fundo do ícone/chip (claro: pink/100, escuro: pink/900)
    public static let moneyExpenseSubtle = Color(light: PXPalette.pink100, dark: PXPalette.pink900)
    /// Recebi: valores e ícones de entrada (claro: green/600, escuro: green/300)
    public static let moneyIncome = Color(light: PXPalette.green600, dark: PXPalette.green300)
    /// Recebi: fundo do ícone/chip (claro: green/100, escuro: green/900)
    public static let moneyIncomeSubtle = Color(light: PXPalette.green100, dark: PXPalette.green900)
    /// Guardei: valores e ícones de economia (claro: blue/600, escuro: blue/300)
    public static let moneySavings = Color(light: PXPalette.blue600, dark: PXPalette.blue300)
    /// Guardei: fundo do ícone/chip (claro: blue/100, escuro: blue/900)
    public static let moneySavingsSubtle = Color(light: PXPalette.blue100, dark: PXPalette.blue900)
    // Feedback
    /// Sucesso, confirmações (claro: green/600, escuro: green/300)
    public static let feedbackSuccess = Color(light: PXPalette.green600, dark: PXPalette.green300)
    /// Erros e ações destrutivas (claro: pink/700, escuro: pink/300)
    public static let feedbackDanger = Color(light: PXPalette.pink700, dark: PXPalette.pink300)
    /// Informações e dicas (claro: blue/600, escuro: blue/300)
    public static let feedbackInfo = Color(light: PXPalette.blue600, dark: PXPalette.blue300)
}

extension Color {
    /// Cria uma cor a partir de um hex 0xRRGGBB.
    init(pxHex hex: UInt32) {
        self.init(
            .sRGB,
            red: Double((hex >> 16) & 0xFF) / 255,
            green: Double((hex >> 8) & 0xFF) / 255,
            blue: Double(hex & 0xFF) / 255,
            opacity: 1
        )
    }

    /// Cor dinâmica que segue o modo claro/escuro do sistema.
    init(light: Color, dark: Color) {
        #if canImport(UIKit)
        self.init(uiColor: UIColor { traits in
            traits.userInterfaceStyle == .dark ? UIColor(dark) : UIColor(light)
        })
        #else
        self = light
        #endif
    }
}
