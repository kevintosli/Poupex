# Tokens de cor do Poupex

A fonte da verdade é o Figma (arquivo Poupex), em duas coleções de variáveis:

- **Paleta**: 5 tons (Green, Blue, Purple, Pink, Gray) de 50 a 900, mais White e Black. Valores fixos, escondidos dos seletores do Figma.
- **Medidas**: espaçamentos, raios e espessuras (migrados da antiga coleção Theme).
- **Cores**: tokens semânticos com modos **Light** e **Dark**, todos apontando para a Paleta. A cor primária é o **pink**.

`colors.tokens.json` espelha essas coleções no formato W3C Design Tokens (útil para o webapp). `Poupex/DesignSystem/PXColor.swift` é a versão em SwiftUI.

## Como usar no app

```swift
Text("Sobrou este mês")
    .foregroundStyle(PXColor.contentPrimary)

Button("Salvar") { }
    .foregroundStyle(PXColor.brandOnPrimary)
    .background(PXColor.brandPrimary)

// tint do app inteiro
RootView().tint(PXColor.brandPrimary)
```

Use `PXColor` nas telas. `PXPalette` existe só para casos especiais (ilustrações, gráficos).

## Tokens semânticos

| Token | Claro | Escuro | Uso |
|---|---|---|---|
| brandPrimary | pink/500 | pink/400 | Botões, toggles, tint |
| brandPrimaryPressed | pink/600 | pink/300 | Estado pressionado |
| brandPrimarySubtle | pink/50 | pink/900 | Fundos suaves com a cor principal |
| brandOnPrimary | white | black | Texto e ícones sobre brandPrimary |
| brandAccent | pink/200 | pink/800 | Selos e seleção suaves |
| brandSecondary | purple/500 | purple/400 | Cor de apoio |
| contentPrimary | gray/900 | gray/50 | Texto principal |
| contentSecondary | gray/600 | gray/300 | Texto de apoio |
| contentDisabled | gray/300 | gray/700 | Desabilitado |
| contentInverted | white | gray/900 | Texto invertido |
| contentBrand | pink/600 | pink/300 | Texto e links na cor principal |
| backgroundPrimary | gray/50 | black | Fundo das telas |
| backgroundCard | white | gray/900 | Cards e listas |
| backgroundElevated | white | gray/800 | Sheets e menus |
| backgroundOverlay | black 40% | black 40% | Escurecer atrás de modais |
| borderDefault | gray/200 | gray/700 | Bordas |
| borderSubtle | gray/100 | gray/800 | Separadores |
| moneyExpense / Subtle | pink/600 · pink/100 | pink/300 · pink/900 | Gastei |
| moneyIncome / Subtle | green/600 · green/100 | green/300 · green/900 | Recebi |
| moneySavings / Subtle | blue/600 · blue/100 | blue/300 · blue/900 | Guardei |
| feedbackSuccess | green/600 | green/300 | Sucesso |
| feedbackDanger | pink/700 | pink/300 | Erro, ações destrutivas |
| feedbackInfo | blue/600 | blue/300 | Informação |

## Contraste

Os tons 600 têm contraste 5,2:1 com branco (AA para texto). O 500 tem 4,0:1: serve para fundos de botão com texto branco em negrito de 17 pt ou mais (AA para texto grande), mas não para texto pequeno sobre branco. Por isso texto colorido usa os tokens `content*`/`money*`, que apontam para o 600 no claro e para o 300 no escuro.

A paleta não tem vermelho: Gastei e erros usam o pink mais escuro.
