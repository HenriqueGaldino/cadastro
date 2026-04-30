class FormValidators {
  static String? nome(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Informe seu nome completo.';
    }

    if (value.trim().length < 3) {
      return 'O nome deve ter no mínimo 3 caracteres.';
    }

    return null;
  }

  static String? email(String? value, {String? erroEmailExistente}) {
    if (value == null || value.trim().isEmpty) {
      return 'Informe seu e-mail.';
    }

    if (!value.contains('@') || !value.contains('.')) {
      return 'Informe um e-mail válido.';
    }

    if (erroEmailExistente != null) {
      return erroEmailExistente;
    }

    return null;
  }

  static String? cpf(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Informe seu CPF.';
    }

    final somenteNumeros = value.replaceAll(RegExp(r'[^0-9]'), '');

    if (somenteNumeros.length != 11) {
      return 'O CPF deve conter 11 dígitos.';
    }

    return null;
  }

  static String? telefone(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Informe seu telefone.';
    }

    final somenteNumeros = value.replaceAll(RegExp(r'[^0-9]'), '');

    if (somenteNumeros.length != 11) {
      return 'Informe o telefone no formato (XX) XXXXX-XXXX.';
    }

    return null;
  }

  static String? dataNascimento(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Informe sua data de nascimento.';
    }

    final regex = RegExp(r'^\d{2}/\d{2}/\d{4}$');

    if (!regex.hasMatch(value)) {
      return 'Use o formato DD/MM/AAAA.';
    }

    final partes = value.split('/');
    final dia = int.tryParse(partes[0]);
    final mes = int.tryParse(partes[1]);
    final ano = int.tryParse(partes[2]);

    if (dia == null || mes == null || ano == null) {
      return 'Data inválida.';
    }

    if (dia < 1 || dia > 31 || mes < 1 || mes > 12 || ano < 1900) {
      return 'Data inválida.';
    }

    final anoAtual = DateTime.now().year;

    if (ano > anoAtual) {
      return 'O ano não pode ser maior que o ano atual.';
    }

    return null;
  }

  static String? senha(String? value) {
    if (value == null || value.isEmpty) {
      return 'Informe sua senha.';
    }

    if (value.length < 6) {
      return 'A senha deve ter no mínimo 6 caracteres.';
    }

    return null;
  }

  static String? confirmarSenha(String? value, String senha) {
    if (value == null || value.isEmpty) {
      return 'Confirme sua senha.';
    }

    if (value != senha) {
      return 'As senhas não são iguais.';
    }

    return null;
  }
}
