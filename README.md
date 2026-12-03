# Calculadora Swift

Aplicativo de calculadora desenvolvido em **Swift** com **SwiftUI**.

## Sobre o projeto

Este repositório contém o código-fonte inicial da interface da calculadora. A tela utiliza uma composição de botões em linhas, visor numérico e estado local com `@State`.

## Tecnologias

- Swift
- SwiftUI
- Xcode

## Estrutura atual

```text
calculadora-swift/
├── ContentView.swift
├── README.md
└── .gitignore
```

## Como abrir

1. Abra o Xcode no macOS.
2. Crie ou abra um projeto **App** usando SwiftUI.
3. Substitua o conteúdo do arquivo `ContentView.swift` pelo arquivo deste repositório.
4. Selecione um simulador ou dispositivo e execute o projeto.

> Observação: o código enviado foi preservado como ponto de partida. Alguns controles visuais (porcentagem, inversão de sinal e separador decimal) ainda não possuem implementação; a divisão também precisa de proteção contra divisor zero. A próxima etapa pode ser completar e testar essas funcionalidades.

## Próximos passos

- Completar os operadores ainda sem ação.
- Tratar divisão por zero.
- Adicionar suporte a números decimais.
- Criar testes para as operações.
