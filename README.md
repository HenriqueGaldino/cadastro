# Formulário de Cadastro Completo - Flutter

Projeto desenvolvido para a atividade prática da Aula 10 de Desenvolvimento para Dispositivos Móveis.

## Funcionalidades implementadas

- Formulário com `Form` e `GlobalKey<FormState>`
- Uso de `TextFormField`
- Validação completa dos campos
- 8 campos obrigatórios:
  - Nome completo
  - E-mail
  - CPF
  - Telefone
  - Data de nascimento
  - Senha
  - Confirmar senha
  - Aceite dos termos de uso
- Gerenciamento de foco com `FocusNode`
- Navegação automática entre campos com `requestFocus`
- `dispose()` em todos os controllers e FocusNodes
- SnackBar verde para sucesso
- SnackBar vermelho para erro
- Loading com `CircularProgressIndicator`
- Botão desabilitado durante envio
- Validação assíncrona de e-mail já cadastrado
- Máscara para CPF
- Máscara para telefone
- Máscara para data de nascimento
- Dialog de confirmação com resumo dos dados cadastrados
- Layout responsivo com `SingleChildScrollView`
- Interface profissional com Material 3

## E-mails bloqueados para teste

Use algum destes e-mails para testar a validação assíncrona:

```txt
admin@gmail.com
teste@gmail.com
usuario@senac.com
```

## Como rodar o projeto

1. Abra a pasta no VS Code
2. Execute:

```bash
flutter pub get
flutter run
```

## Dependência utilizada

```yaml
mask_text_input_formatter: ^2.9.0
```

## Estrutura do projeto

```txt
lib/
 ├── main.dart
 ├── screens/
 │    └── cadastro_screen.dart
 └── validators/
      └── form_validators.dart
```

## Explicação rápida para prova oral

### Por que usar Form e GlobalKey?

Porque o `Form` agrupa todos os campos e a `GlobalKey<FormState>` permite validar tudo ao mesmo tempo com:

```dart
_formKey.currentState!.validate()
```

### Por que usar TextFormField?

Porque ele possui o atributo `validator`, permitindo validar cada campo dentro do formulário.

### Por que usar FocusNode?

Para melhorar a experiência do usuário, fazendo o foco passar automaticamente para o próximo campo.

### Por que usar dispose?

Para liberar memória e evitar vazamento de recursos quando a tela for fechada.

### Como funciona a validação?

Cada validador retorna:

- `null` quando o campo está correto
- uma `String` com mensagem quando o campo está errado

### Como funciona o loading?

A variável `_enviando` controla o estado do botão. Quando ela está `true`, aparece um `CircularProgressIndicator` e o botão fica desabilitado.

### Como funciona a validação assíncrona?

Quando o usuário sai do campo de e-mail, o sistema simula uma consulta com `Future.delayed` e verifica se o e-mail está em uma lista fake de e-mails cadastrados.
