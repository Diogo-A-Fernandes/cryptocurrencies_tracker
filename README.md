# 📈 Cryptocurrencies Tracker
Aplicação iOS para acompanhar em tempo real os preços de várias criptomoedas utilizando a API WebSocket da Binance.

## 🚀 Visão Geral
Cryptocurrencies Tracker é uma aplicação iOS que apresenta preços de criptomoedas em tempo real, com atualizações instantâneas, variação percentual, ecrã de detalhe e indicadores visuais de movimento do mercado. Foi desenvolvida como parte de um desafio técnico e segue padrões modernos de desenvolvimento iOS, como MVVM-C, Combine, ViewCode (UI programática) e WebSocket Streams da Binance.

## 🛠 Funcionalidades
- Atualizações em tempo real usando WebSocket da Binance  
- Lista de criptomoedas com preço, variação percentual e indicadores visuais  
- Ecrã de detalhe com informações adicionais  
- Gestão robusta do WebSocket (reconexão, estados de erro)  
- Inclui testes unitários (ViewModels, lógica e formatadores)

## 📡 Fonte de Dados
A app utiliza os Ticker Streams da Binance:

`wss://stream.binance.com:9443/ws/{symbol}@ticker`

Exemplo com vários streams:

`wss://stream.binance.com:9443/ws/btcusdt@ticker/ethusdt@ticker/adausdt@ticker`

## 🧱 Estrutura do Projeto

```txt

 cryptocurrencies_tracker
│
├── Application/
│ ├── AppCoordinator.swift
│ ├── AppDelegate.swift
│ ├── Coordinator.swift
│
├── Features/
│ ├── HomeScreen/
│ ├── DetailsScreen/
│
├── Shared/
│ ├── Services/
│ ├── Utils/
│ ├── UIComponents/
│ ├── Models/
│
└── Tests/
```
## 📲 Requisitos
- Xcode 15+  
- iOS 15+  
- Swift 5.9  
- Ligação à Internet

## 🧩 Como Construir e Executar
1. Clonar o repositório:  
`git clone https://github.com/Diogo-A-Fernandes/cryptocurrencies-tracker.git`

2. Abrir o projeto:  
`open CryptocurrenciesTracker.xcodeproj`

3. Executar a aplicação:  
Selecionar um simulador → Premir **Cmd + R**

## 🧪 Executar Testes Unitários
Executar todos os testes no Xcode com:  
`Cmd + U`

## 📦 Dependências
Sem dependências externas. Utiliza apenas frameworks nativas Apple:
- Combine  
- UIKit  
- Foundation  

## 🧑‍💻 Arquitetura
Arquitetura utilizada: **MVVM-C**

### MVVM
- ViewControllers → UI e apresentação  
- ViewModels → lógica de negócio e gestão do estado  
- Models → representam os dados de cada criptomoeda  

### Coordinator
- Gere a navegação  
- Mantém os ViewControllers desacoplados  

## 📜 Licença
Este projeto é fornecido apenas para fins de avaliação técnica.

---------------------------------------------------------------------------------------------------------------------------------------------------------------

# 📈 Cryptocurrencies Tracker
Real-time iOS application for tracking multiple cryptocurrency prices using the Binance WebSocket API.

## 🚀 Overview
Cryptocurrencies Tracker is an iOS application that displays live cryptocurrency prices, showing real-time updates, percentage changes, detail screens, and visual indicators for market movement. It was developed as part of an iOS Developer Challenge and follows modern iOS development patterns such as MVVM-C, Combine, ViewCode (programmatic UI) and Binance WebSocket Streams.

## 🛠 Features
- Real-time updates using Binance WebSocket streams  
- List of cryptocurrencies with price, percentage change and visual indicators  
- Detail screen with extended information  
- Robust WebSocket handling (reconnect, error states)  
- Includes unit tests (ViewModels, logic and formatters)
  
## 📡 Data Source
Using Binance WebSocket Ticker Streams:  
`wss://stream.binance.com:9443/ws/{symbol}@ticker`  
Multi-stream example:  
`git clone https://github.com/Diogo-A-Fernandes/cryptocurrencies-tracker.git`

## 🧱 Project Structure

```txt

 cryptocurrencies_tracker
│
├── Application/
│ ├── AppCoordinator.swift
│ ├── AppDelegate.swift
│ ├── Coordinator.swift
│
├── Features/
│ ├── HomeScreen/
│ ├── DetailsScreen/
│
├── Shared/
│ ├── Services/
│ ├── Utils/
│ ├── UIComponents/
│ ├── Models/
│
└── Tests/
```

## 📲 Requirements
- Xcode 15+  
- iOS 15+  
- Swift 5.9  
- Internet connection
  
## 🧩 How to Build & Run
1. Clone the repository:  
`git clone https://github.com/yourusername/cryptocurrencies-tracker.git`
2. Open the project:  
`open CryptocurrenciesTracker.xcodeproj`
3. Run the app:  
Select a simulator → Press **Cmd + R**

## 🧪 Running Unit Tests
Run all tests via Xcode with:  
`Cmd + U` 

## 📦 Dependencies
No external dependencies. Uses only native Apple frameworks:
- Combine  
- UIKit  
- Foundation
- 
## 🧑‍💻 Architecture
Architecture used: **MVVM-C**
### MVVM
- ViewControllers → UI and rendering  
- ViewModels → business logic & state management  
- Models → represent cryptocurrency data  
### Coordinator
- Handles navigation  
- Keeps ViewControllers decoupled
    
## 📜 License
This project is provided for technical evaluation purposes only.
