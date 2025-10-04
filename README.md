# Flutter Clean Template

Template Flutter com arquitetura limpa, modular e escalável, preparado para aplicações mobile multi-plataforma (iOS, iPadOS, Android).

## 🎯 Características

- ✅ **Arquitetura Limpa**: Separação clara entre camadas (Presentation, Domain, Data)
- ✅ **Modularidade**: Estrutura baseada em features/domínios
- ✅ **Gerenciamento de Estado**: Riverpod com code generation
- ✅ **Roteamento**: GoRouter configurado
- ✅ **Injeção de Dependências**: GetIt + Injectable
- ✅ **Responsividade**: Suporte a múltiplas resoluções (mobile, tablet, desktop)
- ✅ **Temas**: Suporte a tema claro/escuro
- ✅ **Code Generation**: Freezed, JsonSerializable, Riverpod Generator
- ✅ **Linting Rigoroso**: Very Good Analysis + regras customizadas
- ✅ **Git Hooks**: Formatação e análise automática no pre-commit
- ✅ **Testes**: Estrutura de testes configurada
- ✅ **Configuração de Ambiente**: Variáveis de ambiente com flutter_dotenv

## 📁 Estrutura do Projeto

```
lib/
├── core/                      # Código compartilhado
│   ├── config/               # Configurações (env, router)
│   ├── constants/            # Constantes da aplicação
│   ├── di/                   # Injeção de dependências
│   ├── errors/               # Tratamento de erros
│   ├── extensions/           # Extensões úteis
│   ├── theme/                # Temas e estilos
│   ├── utils/                # Utilitários
│   └── widgets/              # Widgets compartilhados
│
├── features/                 # Features da aplicação
│   ├── home/
│   │   ├── presentation/     # UI (pages, widgets, providers)
│   │   ├── domain/          # Lógica de negócio (entities, repositories, usecases)
│   │   └── data/            # Dados (models, repositories, datasources)
│   └── settings/
│       ├── presentation/
│       ├── domain/
│       └── data/
│
├── shared/                   # Código compartilhado entre features
│   ├── presentation/
│   ├── domain/
│   └── data/
│
└── main.dart                # Entry point

test/                        # Testes (espelha estrutura de lib/)
```

## 🚀 Como Começar

### Pré-requisitos

- Flutter SDK >= 3.9.2
- Dart SDK >= 3.9.2

### Instalação

1. **Clone ou use este template**

```bash
git clone <seu-repositorio>
cd flutter_clean_template
```

2. **Instale as dependências**

```bash
make setup
# ou
flutter pub get
dart run build_runner build --delete-conflicting-outputs
```

3. **Configure o ambiente**

```bash
cp .env.example .env
# Edite o arquivo .env com suas configurações
```

4. **Rode o projeto**

```bash
flutter run
# ou
make run-dev
```

## 🛠️ Comandos Úteis

O projeto inclui um `Makefile` com comandos úteis:

```bash
make help              # Mostra todos os comandos disponíveis
make setup             # Setup inicial do projeto
make get               # Baixa dependências
make build-runner      # Gera código (freezed, json_serializable, etc)
make watch             # Build runner em modo watch
make format            # Formata o código
make analyze           # Analisa o código
make test              # Roda os testes
make test-coverage     # Gera relatório de cobertura
make run-dev           # Roda em modo desenvolvimento
make run-prod          # Roda em modo produção
make build-apk         # Gera APK (Android)
make build-ios         # Gera build iOS
make check             # Roda format + analyze + test
make hooks             # Instala git hooks
```

## 🎨 Desenvolvimento

### Adicionando uma Nova Feature

1. Crie a estrutura de pastas:
```bash
mkdir -p lib/features/nova_feature/{presentation/{pages,widgets,providers},domain/{entities,repositories,usecases},data/{models,repositories,datasources}}
```

2. Implemente seguindo a arquitetura limpa:
   - **Presentation**: UI e lógica de apresentação
   - **Domain**: Entidades e casos de uso (lógica de negócio)
   - **Data**: Implementação de repositórios e fontes de dados

3. Adicione a rota em `lib/core/config/router_config.dart`

4. Rode o build_runner se usar code generation:
```bash
make build-runner
```

### Code Generation

O projeto usa code generation para:
- **Freezed**: Classes imutáveis e union types
- **JsonSerializable**: Serialização JSON
- **Injectable**: Injeção de dependências
- **Riverpod Generator**: Providers com type-safety

Para gerar código:
```bash
dart run build_runner build --delete-conflicting-outputs
# ou modo watch
dart run build_runner watch --delete-conflicting-outputs
```

### Gerenciamento de Estado

Exemplo de provider com Riverpod:

```dart
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'exemplo_provider.g.dart';

@riverpod
class Counter extends _$Counter {
  @override
  int build() => 0;

  void increment() => state++;
}
```

### Temas

O tema é gerenciado pelo `ThemeModeNotifier`. Para alternar:

```dart
ref.read(themeModeNotifierProvider.notifier).toggleTheme();
```

### Responsividade

Use as classes utilitárias para responsividade:

```dart
// Com Responsive utility
if (Responsive.isMobile(context)) {
  // Layout mobile
}

// Com ResponsiveBuilder widget
ResponsiveBuilder(
  mobile: MobileWidget(),
  tablet: TabletWidget(),
  desktop: DesktopWidget(),
)

// Com extensions
if (context.isMobile) {
  // Layout mobile
}
```

## 🧪 Testes

```bash
# Rodar todos os testes
flutter test

# Com cobertura
flutter test --coverage
genhtml coverage/lcov.info -o coverage/html
```

Estrutura de testes espelha `lib/`:
- Testes unitários: lógica pura
- Testes de widget: UI components
- Testes de integração: fluxos completos

## 📦 Build para Produção

### Android

```bash
# APK
flutter build apk --release --split-per-abi

# AAB (Google Play)
flutter build appbundle --release
```

### iOS

```bash
# Build
flutter build ios --release

# IPA
flutter build ipa --release
```

## 🔧 Configuração Adicional

### Git Hooks

Para ativar os git hooks (formatação e análise no pre-commit):

```bash
make hooks
# ou
git config core.hooksPath .husky
```

### Variáveis de Ambiente

Edite `.env` para configurar:
- URLs de API
- Feature flags
- Configurações de ambiente

## 📚 Tecnologias Principais

- **Flutter/Dart**: Framework
- **Riverpod**: State management
- **GoRouter**: Roteamento
- **GetIt/Injectable**: Injeção de dependências
- **Freezed**: Imutabilidade e unions
- **Dio**: HTTP client
- **SharedPreferences/FlutterSecureStorage**: Persistência local
- **flutter_screenutil**: Responsividade
- **Very Good Analysis**: Linting

## 🎯 Próximos Passos

- [ ] Implementar suas features
- [ ] Configurar Firebase (se necessário)
- [ ] Adicionar internacionalização (i18n)
- [ ] Configurar analytics e crash reporting
- [ ] Adicionar testes de integração
- [ ] Configurar CI/CD

## 📄 Licença

Este é um template livre para uso em seus projetos.

## 🤝 Contribuindo

Este é um template inicial. Customize conforme suas necessidades!

---

**Desenvolvido com ❤️ usando Flutter**
