import 'package:flutter/material.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

import '../validators/form_validators.dart';

class CadastroScreen extends StatefulWidget {
  const CadastroScreen({super.key});

  @override
  State<CadastroScreen> createState() => _CadastroScreenState();
}

class _CadastroScreenState extends State<CadastroScreen> {
  final _formKey = GlobalKey<FormState>();

  final _nomeController = TextEditingController();
  final _emailController = TextEditingController();
  final _cpfController = TextEditingController();
  final _telefoneController = TextEditingController();
  final _dataNascimentoController = TextEditingController();
  final _senhaController = TextEditingController();
  final _confirmarSenhaController = TextEditingController();

  final _nomeFocus = FocusNode();
  final _emailFocus = FocusNode();
  final _cpfFocus = FocusNode();
  final _telefoneFocus = FocusNode();
  final _dataNascimentoFocus = FocusNode();
  final _senhaFocus = FocusNode();
  final _confirmarSenhaFocus = FocusNode();

  final _cpfMask = MaskTextInputFormatter(
    mask: '###.###.###-##',
    filter: {'#': RegExp(r'[0-9]')},
  );

  final _telefoneMask = MaskTextInputFormatter(
    mask: '(##) #####-####',
    filter: {'#': RegExp(r'[0-9]')},
  );

  final _dataMask = MaskTextInputFormatter(
    mask: '##/##/####',
    filter: {'#': RegExp(r'[0-9]')},
  );

  bool _aceitouTermos = false;
  bool _enviando = false;
  bool _verificandoEmail = false;
  String? _erroEmailExistente;

  final List<String> _emailsCadastrados = [
    'admin@gmail.com',
    'teste@gmail.com',
    'usuario@senac.com',
  ];

  @override
  void initState() {
    super.initState();

    _emailFocus.addListener(() {
      if (!_emailFocus.hasFocus) {
        _verificarEmailExistente();
      }
    });
  }

  Future<void> _verificarEmailExistente() async {
    final email = _emailController.text.trim().toLowerCase();

    if (email.isEmpty || !email.contains('@') || !email.contains('.')) {
      return;
    }

    setState(() {
      _verificandoEmail = true;
      _erroEmailExistente = null;
    });

    await Future.delayed(const Duration(seconds: 1));

    if (!mounted) return;

    setState(() {
      _verificandoEmail = false;

      if (_emailsCadastrados.contains(email)) {
        _erroEmailExistente = 'Este e-mail já está cadastrado.';
      } else {
        _erroEmailExistente = null;
      }
    });

    _formKey.currentState?.validate();
  }

  void _mostrarSnackBar({
    required String mensagem,
    required Color cor,
  }) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(mensagem),
        backgroundColor: cor,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  Future<void> _enviarFormulario() async {
    FocusScope.of(context).unfocus();

    await _verificarEmailExistente();

    final formularioValido = _formKey.currentState!.validate();

    if (!formularioValido || !_aceitouTermos) {
      _mostrarSnackBar(
        mensagem: !_aceitouTermos
            ? 'Você precisa aceitar os termos de uso.'
            : 'Revise os campos destacados em vermelho.',
        cor: Colors.red,
      );
      return;
    }

    setState(() {
      _enviando = true;
    });

    await Future.delayed(const Duration(seconds: 2));

    if (!mounted) return;

    setState(() {
      _enviando = false;
    });

    _mostrarSnackBar(
      mensagem: 'Cadastro realizado com sucesso!',
      cor: Colors.green,
    );

    _mostrarDialogConfirmacao();
  }

  void _mostrarDialogConfirmacao() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return AlertDialog(
          title: const Text('Confirmar cadastro'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Nome: ${_nomeController.text}'),
              Text('E-mail: ${_emailController.text}'),
              Text('CPF: ${_cpfController.text}'),
              Text('Telefone: ${_telefoneController.text}'),
              Text('Nascimento: ${_dataNascimentoController.text}'),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Editar'),
            ),
            FilledButton(
              onPressed: () {
                Navigator.pop(context);
                _limparFormulario();
              },
              child: const Text('Confirmar'),
            ),
          ],
        );
      },
    );
  }

  void _limparFormulario() {
    _formKey.currentState?.reset();

    _nomeController.clear();
    _emailController.clear();
    _cpfController.clear();
    _telefoneController.clear();
    _dataNascimentoController.clear();
    _senhaController.clear();
    _confirmarSenhaController.clear();

    setState(() {
      _aceitouTermos = false;
      _erroEmailExistente = null;
    });
  }

  @override
  void dispose() {
    _nomeController.dispose();
    _emailController.dispose();
    _cpfController.dispose();
    _telefoneController.dispose();
    _dataNascimentoController.dispose();
    _senhaController.dispose();
    _confirmarSenhaController.dispose();

    _nomeFocus.dispose();
    _emailFocus.dispose();
    _cpfFocus.dispose();
    _telefoneFocus.dispose();
    _dataNascimentoFocus.dispose();
    _senhaFocus.dispose();
    _confirmarSenhaFocus.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff5f6fa),
      appBar: AppBar(
        title: const Text('Formulário de Cadastro'),
        centerTitle: true,
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(18),
          child: Card(
            elevation: 6,
            shadowColor: Colors.black26,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(22),
            ),
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    const Icon(
                      Icons.person_add_alt_1,
                      size: 64,
                      color: Colors.indigo,
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Cadastro de Usuário',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Preencha os dados abaixo para finalizar seu cadastro.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.grey.shade700),
                    ),
                    const SizedBox(height: 22),

                    TextFormField(
                      controller: _nomeController,
                      focusNode: _nomeFocus,
                      keyboardType: TextInputType.name,
                      textInputAction: TextInputAction.next,
                      decoration: const InputDecoration(
                        labelText: 'Nome completo',
                        hintText: 'Ex: João da Silva',
                        prefixIcon: Icon(Icons.person),
                      ),
                      validator: FormValidators.nome,
                      onFieldSubmitted: (_) {
                        FocusScope.of(context).requestFocus(_emailFocus);
                      },
                    ),
                    const SizedBox(height: 14),

                    TextFormField(
                      controller: _emailController,
                      focusNode: _emailFocus,
                      keyboardType: TextInputType.emailAddress,
                      textInputAction: TextInputAction.next,
                      decoration: InputDecoration(
                        labelText: 'E-mail',
                        hintText: 'Ex: exemplo@gmail.com',
                        prefixIcon: const Icon(Icons.email),
                        suffixIcon: _verificandoEmail
                            ? const Padding(
                                padding: EdgeInsets.all(12),
                                child: SizedBox(
                                  width: 18,
                                  height: 18,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                  ),
                                ),
                              )
                            : null,
                      ),
                      validator: (value) => FormValidators.email(
                        value,
                        erroEmailExistente: _erroEmailExistente,
                      ),
                      onFieldSubmitted: (_) {
                        FocusScope.of(context).requestFocus(_cpfFocus);
                      },
                    ),
                    const SizedBox(height: 14),

                    TextFormField(
                      controller: _cpfController,
                      focusNode: _cpfFocus,
                      keyboardType: TextInputType.number,
                      textInputAction: TextInputAction.next,
                      inputFormatters: [_cpfMask],
                      decoration: const InputDecoration(
                        labelText: 'CPF',
                        hintText: '000.000.000-00',
                        prefixIcon: Icon(Icons.badge),
                      ),
                      validator: FormValidators.cpf,
                      onFieldSubmitted: (_) {
                        FocusScope.of(context).requestFocus(_telefoneFocus);
                      },
                    ),
                    const SizedBox(height: 14),

                    TextFormField(
                      controller: _telefoneController,
                      focusNode: _telefoneFocus,
                      keyboardType: TextInputType.phone,
                      textInputAction: TextInputAction.next,
                      inputFormatters: [_telefoneMask],
                      decoration: const InputDecoration(
                        labelText: 'Telefone',
                        hintText: '(47) 99999-9999',
                        prefixIcon: Icon(Icons.phone),
                      ),
                      validator: FormValidators.telefone,
                      onFieldSubmitted: (_) {
                        FocusScope.of(context)
                            .requestFocus(_dataNascimentoFocus);
                      },
                    ),
                    const SizedBox(height: 14),

                    TextFormField(
                      controller: _dataNascimentoController,
                      focusNode: _dataNascimentoFocus,
                      keyboardType: TextInputType.number,
                      textInputAction: TextInputAction.next,
                      inputFormatters: [_dataMask],
                      decoration: const InputDecoration(
                        labelText: 'Data de nascimento',
                        hintText: 'DD/MM/AAAA',
                        prefixIcon: Icon(Icons.calendar_month),
                      ),
                      validator: FormValidators.dataNascimento,
                      onFieldSubmitted: (_) {
                        FocusScope.of(context).requestFocus(_senhaFocus);
                      },
                    ),
                    const SizedBox(height: 14),

                    TextFormField(
                      controller: _senhaController,
                      focusNode: _senhaFocus,
                      obscureText: true,
                      keyboardType: TextInputType.visiblePassword,
                      textInputAction: TextInputAction.next,
                      decoration: const InputDecoration(
                        labelText: 'Senha',
                        hintText: 'Mínimo 6 caracteres',
                        prefixIcon: Icon(Icons.lock),
                      ),
                      validator: FormValidators.senha,
                      onFieldSubmitted: (_) {
                        FocusScope.of(context)
                            .requestFocus(_confirmarSenhaFocus);
                      },
                    ),
                    const SizedBox(height: 14),

                    TextFormField(
                      controller: _confirmarSenhaController,
                      focusNode: _confirmarSenhaFocus,
                      obscureText: true,
                      keyboardType: TextInputType.visiblePassword,
                      textInputAction: TextInputAction.done,
                      decoration: const InputDecoration(
                        labelText: 'Confirmar senha',
                        hintText: 'Digite a senha novamente',
                        prefixIcon: Icon(Icons.lock_outline),
                      ),
                      validator: (value) => FormValidators.confirmarSenha(
                        value,
                        _senhaController.text,
                      ),
                      onFieldSubmitted: (_) => _enviarFormulario(),
                    ),
                    const SizedBox(height: 8),

                    CheckboxListTile(
                      value: _aceitouTermos,
                      activeColor: Colors.indigo,
                      contentPadding: EdgeInsets.zero,
                      title: const Text('Aceito os termos de uso'),
                      subtitle: !_aceitouTermos
                          ? const Text(
                              'Campo obrigatório para realizar o cadastro.',
                              style: TextStyle(color: Colors.red),
                            )
                          : null,
                      onChanged: _enviando
                          ? null
                          : (value) {
                              setState(() {
                                _aceitouTermos = value ?? false;
                              });
                            },
                    ),
                    const SizedBox(height: 18),

                    SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: FilledButton.icon(
                        onPressed: _enviando ? null : _enviarFormulario,
                        icon: _enviando
                            ? const SizedBox(
                                width: 22,
                                height: 22,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: Colors.white,
                                ),
                              )
                            : const Icon(Icons.check_circle),
                        label: Text(
                          _enviando ? 'Enviando...' : 'Cadastrar',
                          style: const TextStyle(fontSize: 16),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
