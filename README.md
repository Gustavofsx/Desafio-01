# Simulador de Status Online

Este projeto demonstra a implementação de gerenciamento de estado em Flutter usando Provider e Riverpod, seguindo o padrão MVVM.

## Funcionalidades

- ✅ Lista de usuários com status online/offline
- ✅ Alternância de status ao tocar no usuário
- ✅ Busca/filtro de usuários em tempo real (Riverpod)
- ✅ Arquitetura MVVM com separação clara de responsabilidades
- ✅ Testes unitários para o StateNotifier

## Estrutura do Projeto

```
lib/
├── models/
│   └── user.dart                    # Modelo de dados User
├── viewmodels/
│   ├── online_users_notifier.dart   # Notifier para Provider
│   ├── online_users_state_notifier.dart # StateNotifier para Riverpod
│   └── providers.dart              # Definição dos providers
├── views/
│   ├── home_screen.dart            # Tela principal
│   ├── provider_view.dart          # Widget que usa Provider
│   ├── riverpod_view.dart          # Widget que usa Riverpod
│   └── widgets/
│       └── user_tile.dart         # Widget reutilizável para usuário
└── main.dart                       # Ponto de entrada da aplicação

test/
└── online_users_state_notifier_test.dart # Testes unitários
```

## Tecnologias Utilizadas

- **Flutter**: Framework de desenvolvimento
- **Provider**: Gerenciamento de estado (parte superior)
- **Riverpod**: Gerenciamento de estado moderno (parte inferior)
- **Testes**: Testes unitários com flutter_test

## Como Executar

1. Instale as dependências:
```bash
flutter pub get
```

2. Execute os testes:
```bash
flutter test
```

3. Execute a aplicação:
```bash
flutter run
```

## Funcionalidades Implementadas

### Provider (Parte Superior)
- Lista de usuários com status
- Alternância de status ao tocar
- Reconstrução automática da UI

### Riverpod (Parte Inferior)
- Lista de usuários com status
- Alternância de status ao tocar
- **Campo de busca** para filtrar usuários em tempo real
- Reconstrução automática da UI

## Padrão MVVM

O projeto segue o padrão Model-View-ViewModel:

- **Models**: Classes de dados simples (`User`)
- **Views**: Widgets da interface (`HomeScreen`, `ProviderView`, `RiverpodView`)
- **ViewModels**: Gerenciadores de estado (`OnlineUsersNotifier`, `OnlineUsersStateNotifier`)

## Testes

Os testes unitários cobrem:
- Inicialização do StateNotifier
- Alternância de status de usuários
- Funcionalidade de busca/filtro
- Imutabilidade do estado
