# Sistema de Roteamento de Entregas — ED / 📦 Delivery Routing System — Data Structures

## 🌎 Languages

* 🇧🇷 [Português](#-português)
* 🇺🇸 [English](#-english)

---

# 🇧🇷 Português

## 📋 Descrição

Sistema de gerenciamento de entregas urbanas para Cuiabá e Várzea Grande (MT), desenvolvido em **Flutter/Dart** como atividade da disciplina de **Estrutura de Dados**.

---

## 📋 Descrição do Problema

Uma empresa de entregas recebe pedidos continuamente por uma plataforma digital. Cada pedido possui endereço, coordenadas geográficas, horário de solicitação e nível de prioridade (normal ou alta). A empresa conta com **3 entregadores fixos** e precisa de um sistema para:

* Organizar os pedidos na ordem correta de atendimento;
* Dar preferência a pedidos de alta prioridade;
* Gerenciar a disponibilidade dos entregadores;
* Manter um histórico das entregas realizadas.

---

## 🎯 Objetivo

Aplicar na prática as estruturas de dados **Fila (FIFO)** e **Pilha (LIFO)** em um sistema funcional que simula a operação real de uma empresa de entregas.

---

## 🛠️ Tecnologias Utilizadas

| Tecnologia | Versão | Uso                      |
| ---------- | ------ | ------------------------ |
| Flutter    | ≥ 3.0  | Framework de UI          |
| Dart       | ≥ 3.0  | Linguagem de programação |
| Material 3 | —      | Design System            |

> Nenhuma biblioteca externa foi necessária. As estruturas de dados foram implementadas manualmente em Dart puro.

---

## 🗂️ Estrutura do Projeto

```text
lib/
├── main.dart                  # Ponto de entrada
├── models/
│   ├── pedido.dart            # Modelo de pedido
│   └── entregador.dart        # Modelo de entregador
├── structures/
│   ├── fila.dart              # Implementação manual da Fila (FIFO)
│   └── pilha.dart             # Implementação manual da Pilha (LIFO)
├── services/
│   └── sistema_entregas.dart  # Lógica central do sistema
└── screens/
    ├── home_screen.dart
    ├── pedidos_screen.dart
    ├── entregadores_screen.dart
    └── historico_screen.dart
```

---

## ▶️ Como Executar

**Pré-requisitos:** Flutter SDK instalado.

```bash
# Clone o repositório
git clone https://github.com/seu-usuario/roteamento-entregas-ed.git

cd roteamento-entregas-ed

# Instale as dependências
flutter pub get

# Execute o projeto
flutter run
```

Compatível com Android, iOS, Web e Desktop.

---

## 🧱 Estruturas de Dados Utilizadas

### Fila — `lib/structures/fila.dart`

Estrutura **FIFO (First In, First Out)**: o primeiro pedido a entrar é o primeiro a ser atendido.

```dart
class Fila<T> {
  final List<T> _itens = [];

  void enqueue(T item) => _itens.add(item);
  T dequeue() => _itens.removeAt(0);
}
```

**Uso no sistema:** controla os pedidos pendentes. Existem duas filas independentes: uma para pedidos de prioridade **alta** e outra para prioridade **normal**. A fila de alta prioridade sempre é atendida primeiro.

---

### Pilha — `lib/structures/pilha.dart`

Estrutura **LIFO (Last In, First Out)**: a última entrega concluída fica no topo do histórico.

```dart
class Pilha<T> {
  final List<T> _itens = [];

  void push(T item) => _itens.add(item);
  T pop() => _itens.removeLast();
}
```

**Uso no sistema:** armazena o histórico de entregas concluídas.

---

## 💡 Exemplos de Uso

### 1. Inserir um pedido normal

* Acesse a tela **Pedidos**
* Informe endereço e coordenadas
* Selecione prioridade **Normal**
* Clique em **Adicionar à Fila**

### 2. Inserir um pedido de alta prioridade

* Selecione prioridade **Alta**
* O pedido será inserido na fila prioritária

### 3. Atribuir pedido

* Acesse **Entregadores**
* Clique em **Atribuir próximo pedido**
* O sistema escolhe automaticamente o primeiro entregador disponível e o pedido de maior prioridade.

### 4. Finalizar entrega

* Clique em **Finalizar Entrega**
* O pedido é enviado para o histórico e o entregador volta a ficar disponível.

### 5. Consultar histórico

* Abra a tela **Histórico**
* As entregas aparecem seguindo a lógica **LIFO**.

---

## 📐 Decisões de Implementação

* Duas filas separadas para manter a lógica FIFO em cada prioridade.
* Serviço centralizado (`SistemaEntregas`) como fonte única.
* Estruturas implementadas manualmente, sem bibliotecas externas.
* Classes genéricas (`<T>`) para reutilização.

---

# 🇺🇸 English

## 📋 Description

A delivery management system for urban deliveries in Cuiabá and Várzea Grande (MT), developed in **Flutter/Dart** as a project for the **Data Structures** course.

---

## 📋 Problem Description

A delivery company continuously receives orders through a digital platform. Each order contains an address, geographic coordinates, request time, and a priority level (normal or high). The company has **three fixed delivery drivers** and needs a system to:

* Organize orders in the correct service sequence;
* Prioritize high-priority deliveries;
* Manage delivery driver availability;
* Keep a history of completed deliveries.

---

## 🎯 Objective

Apply the **Queue (FIFO)** and **Stack (LIFO)** data structures in a practical application that simulates the daily operation of a delivery company.

---

## 🛠️ Technologies Used

| Technology | Version | Purpose              |
| ---------- | ------- | -------------------- |
| Flutter    | ≥ 3.0   | UI Framework         |
| Dart       | ≥ 3.0   | Programming Language |
| Material 3 | —       | Design System        |

> No external packages were required. All data structures were manually implemented using pure Dart.

---

## 🗂️ Project Structure

```text
lib/
├── main.dart                  # Entry point
├── models/
│   ├── pedido.dart            # Order model
│   └── entregador.dart        # Delivery driver model
├── structures/
│   ├── fila.dart              # Queue (FIFO) implementation
│   └── pilha.dart             # Stack (LIFO) implementation
├── services/
│   └── sistema_entregas.dart  # Core business logic
└── screens/
    ├── home_screen.dart
    ├── pedidos_screen.dart
    ├── entregadores_screen.dart
    └── historico_screen.dart
```

---

## ▶️ Getting Started

**Prerequisites:** Flutter SDK installed.

```bash
# Clone the repository
git clone https://github.com/your-username/delivery-routing-system.git

cd delivery-routing-system

# Install dependencies
flutter pub get

# Run the project
flutter run
```

Compatible with Android, iOS, Web, and Desktop.

---

## 🧱 Data Structures Used

### Queue — `lib/structures/fila.dart`

Implements the **FIFO (First In, First Out)** principle.

```dart
class Fila<T> {
  final List<T> _itens = [];

  void enqueue(T item) => _itens.add(item);
  T dequeue() => _itens.removeAt(0);
}
```

**Usage:** manages pending orders. Two independent queues are maintained: one for **high-priority** orders and another for **normal-priority** orders. High-priority orders are always processed first.

---

### Stack — `lib/structures/pilha.dart`

Implements the **LIFO (Last In, First Out)** principle.

```dart
class Pilha<T> {
  final List<T> _itens = [];

  void push(T item) => _itens.add(item);
  T pop() => _itens.removeLast();
}
```

**Usage:** stores completed deliveries, keeping the most recent one at the top.

---

## 💡 Usage Examples

### 1. Add a normal-priority order

* Open the **Orders** screen
* Enter the address and coordinates
* Select **Normal** priority
* Click **Add to Queue**

### 2. Add a high-priority order

* Select **High** priority
* The order will be placed in the priority queue.

### 3. Assign an order

* Open the **Delivery Drivers** screen
* Click **Assign Next Order**
* The system automatically selects the first available driver and the highest-priority pending order.

### 4. Complete a delivery

* Click **Complete Delivery**
* The order is moved to the history stack and the driver becomes available again.

### 5. View history

* Open the **History** screen
* Deliveries are displayed following the **LIFO** principle.

---

## 📐 Design Decisions

* Two independent queues preserve FIFO behavior within each priority level.
* A centralized `SistemaEntregas` service acts as the application's single source.
* No external libraries were used for the data structures.
* Generic classes (`<T>`) allow reuse with any data type.

