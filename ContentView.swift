import SwiftUI

struct ContentView: View {
    // MARK: - Estado da calculadora

    @State private var display = "0"
    @State private var storedValue: Double?
    @State private var pendingOperation: String?
    @State private var startsNewNumber = true
    @State private var hasError = false

    // MARK: - Cores da interface original

    private let numberColor = Color(red: 51 / 255, green: 51 / 255, blue: 51 / 255)
    private let functionColor = Color(red: 165 / 255, green: 165 / 255, blue: 165 / 255)
    private let operationColor = Color.orange

    var body: some View {
        VStack(spacing: 12) {
            Spacer(minLength: 20)

            // Visor principal
            HStack {
                Spacer()
                Text(display)
                    .font(.system(size: displayFontSize, weight: .light))
                    .foregroundColor(.white)
                    .lineLimit(1)
                    .minimumScaleFactor(0.35)
                    .contentTransition(.numericText())
            }
            .padding(.horizontal, 20)
            .frame(maxWidth: .infinity, minHeight: 110, alignment: .trailing)

            // Primeira linha: limpar, sinal, porcentagem e divisão
            HStack(spacing: 10) {
                calculatorButton("AC", color: functionColor, action: resetCalculator)
                calculatorButton("+/-", color: functionColor, action: toggleSign)
                calculatorButton("%", color: functionColor, action: applyPercentage)
                calculatorButton("/", color: operationColor) { chooseOperation("/") }
            }

            // Segunda linha de números
            HStack(spacing: 10) {
                calculatorButton("7", color: numberColor) { inputDigit(7) }
                calculatorButton("8", color: numberColor) { inputDigit(8) }
                calculatorButton("9", color: numberColor) { inputDigit(9) }
                calculatorButton("X", color: operationColor) { chooseOperation("*") }
            }

            // Terceira linha de números
            HStack(spacing: 10) {
                calculatorButton("4", color: numberColor) { inputDigit(4) }
                calculatorButton("5", color: numberColor) { inputDigit(5) }
                calculatorButton("6", color: numberColor) { inputDigit(6) }
                calculatorButton("-", color: operationColor) { chooseOperation("-") }
            }

            // Quarta linha de números
            HStack(spacing: 10) {
                calculatorButton("1", color: numberColor) { inputDigit(1) }
                calculatorButton("2", color: numberColor) { inputDigit(2) }
                calculatorButton("3", color: numberColor) { inputDigit(3) }
                calculatorButton("+", color: operationColor) { chooseOperation("+") }
            }

            // Última linha: zero ocupa metade da largura
            HStack(spacing: 10) {
                calculatorButton("0", color: numberColor, widthRatio: 2) { inputDigit(0) }
                calculatorButton(",", color: numberColor, action: inputDecimalSeparator)
                calculatorButton("=", color: operationColor, action: performCalculation)
            }
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 16)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.black.ignoresSafeArea())
    }

    // Ajusta o tamanho do texto para números maiores.
    private var displayFontSize: CGFloat {
        let count = display.count
        return min(84, max(34, 640 / CGFloat(count + 2)))
    }

    // Cria botões circulares mantendo o padrão visual original.
    private func calculatorButton(
        _ title: String,
        color: Color,
        widthRatio: CGFloat = 1,
        action: @escaping () -> Void
    ) -> some View {
        Button(action: action) {
            Text(title)
                .font(.system(size: 28, weight: .regular))
                .foregroundColor(.white)
                .frame(maxWidth: .infinity)
                .frame(height: 76)
                .background(color)
                .clipShape(Circle())
                .contentShape(Circle())
        }
        .buttonStyle(.plain)
        .frame(maxWidth: .infinity)
        .layoutPriority(Double(widthRatio))
    }

    // Converte o texto exibido em número, aceitando vírgula ou ponto.
    private func currentValue() -> Double {
        Double(display.replacingOccurrences(of: ",", with: ".")) ?? 0
    }

    // Formata o resultado sem casas decimais desnecessárias.
    private func formatted(_ value: Double) -> String {
        guard value.isFinite else { return "Erro" }
        if value == 0 { return "0" }

        let rounded = (value * 1_000_000_000).rounded() / 1_000_000_000
        return String(rounded)
    }

    // Limpa o visor e todos os estados da operação.
    private func resetCalculator() {
        display = "0"
        storedValue = nil
        pendingOperation = nil
        startsNewNumber = true
        hasError = false
    }

    // Insere um algarismo no número atual.
    private func inputDigit(_ digit: Int) {
        if hasError {
            resetCalculator()
        }

        if startsNewNumber {
            display = String(digit)
            startsNewNumber = false
            return
        }

        guard display.filter({ $0.isNumber }).count < 12 else { return }
        display = display == "0" ? String(digit) : display + String(digit)
    }

    // Adiciona a vírgula decimal apenas uma vez por número.
    private func inputDecimalSeparator() {
        if hasError {
            resetCalculator()
        }

        if startsNewNumber {
            display = "0,"
            startsNewNumber = false
        } else if !display.contains(",") && !display.contains(".") {
            display += ","
        }
    }

    // Inverte o sinal do número mostrado.
    private func toggleSign() {
        guard !hasError, currentValue() != 0 else { return }
        let value = -currentValue()
        display = formatted(value).replacingOccurrences(of: ".", with: ",")
    }

    // Converte o valor atual em porcentagem.
    private func applyPercentage() {
        guard !hasError else { return }
        display = formatted(currentValue() / 100).replacingOccurrences(of: ".", with: ",")
        startsNewNumber = true
    }

    // Seleciona uma operação e resolve a anterior, se existir.
    private func chooseOperation(_ operation: String) {
        guard !hasError else { return }

        if pendingOperation != nil && !startsNewNumber {
            performCalculation()
            guard !hasError else { return }
        }

        storedValue = currentValue()
        pendingOperation = operation
        startsNewNumber = true
    }

    // Executa a operação pendente e protege contra divisão por zero.
    private func performCalculation() {
        guard !hasError,
              let firstValue = storedValue,
              let operation = pendingOperation else { return }

        let secondValue = currentValue()
        let result: Double

        switch operation {
        case "+":
            result = firstValue + secondValue
        case "-":
            result = firstValue - secondValue
        case "*":
            result = firstValue * secondValue
        case "/":
            guard secondValue != 0 else {
                display = "Erro"
                hasError = true
                storedValue = nil
                pendingOperation = nil
                startsNewNumber = true
                return
            }
            result = firstValue / secondValue
        default:
            return
        }

        display = formatted(result).replacingOccurrences(of: ".", with: ",")
        storedValue = nil
        pendingOperation = nil
        startsNewNumber = true
    }
}

#Preview {
    ContentView()
}
