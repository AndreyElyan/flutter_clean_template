# Makefile para automação de tarefas Flutter

.PHONY: help setup get clean build-runner format analyze test run-dev run-prod build-apk build-ios hooks

help: ## Mostra este menu de ajuda
	@echo "Comandos disponíveis:"
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*?## "}; {printf "\033[36m%-20s\033[0m %s\n", $$1, $$2}'

setup: ## Configura o projeto inicial
	@echo "📦 Instalando dependências..."
	flutter pub get
	@echo "🔧 Gerando código..."
	dart run build_runner build --delete-conflicting-outputs
	@echo "✅ Setup concluído!"

get: ## Baixa as dependências
	flutter pub get

clean: ## Limpa arquivos gerados
	flutter clean
	flutter pub get

build-runner: ## Executa build_runner para gerar código
	dart run build_runner build --delete-conflicting-outputs

watch: ## Executa build_runner em modo watch
	dart run build_runner watch --delete-conflicting-outputs

format: ## Formata o código
	dart format .

analyze: ## Analisa o código
	flutter analyze

test: ## Executa todos os testes
	flutter test

test-coverage: ## Executa testes com cobertura
	flutter test --coverage
	genhtml coverage/lcov.info -o coverage/html

run-dev: ## Executa em modo desenvolvimento
	flutter run --dart-define-from-file=.env

run-prod: ## Executa em modo produção
	flutter run --release --dart-define-from-file=.env.prod

build-apk: ## Gera APK para Android
	flutter build apk --release --split-per-abi

build-aab: ## Gera AAB para Android
	flutter build appbundle --release

build-ios: ## Gera build para iOS
	flutter build ios --release

build-ipa: ## Gera IPA para iOS
	flutter build ipa --release

hooks: ## Instala git hooks
	chmod +x .husky/pre-commit
	git config core.hooksPath .husky

check: format analyze test ## Executa format, analyze e test

all: clean get build-runner ## Limpa, baixa dependências e gera código
