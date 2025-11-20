String? email(String? email) {
  if (email == null || email.isEmpty) {
    return 'O campo email é obrigatório';
  }

  if (!email.contains('@')) {
    return 'É necessário é informar um email válido';
  }

  return null;
}

String? senha(String? senha) {
  if (senha == null || senha.isEmpty) {
    return 'Digite sua senha';
  }

  if (senha.length < 6) {
    return 'O campo precisa possuir, ao menos, 6 caractéres';
  }
  return null;
}
