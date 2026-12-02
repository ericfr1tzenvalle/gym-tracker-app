# Assinatura dos APKs do LilGym

Os APKs que serão distribuídos precisam usar sempre a mesma chave, manter o
`applicationId` e aumentar o número após o `+` no campo `version` do
`pubspec.yaml`. Sem a chave de release, o Gradle não gera um APK de release.
`flutter run` e `flutter build apk --debug` continuam disponíveis para testes.

## Preparação única

Se precisar atualizar uma instalação existente sem perder o histórico, verifique
primeiro o certificado do APK instalado usando `apksigner verify --print-certs`
no APK correspondente. Se ainda tiver a chave privada original, confira se o
certificado dela corresponde antes de considerar usá-la. As versões 1.0.0 e
1.0.1 foram publicadas com assinaturas diferentes. Uma chave nova **não**
atualiza nenhuma instalação assinada com outra chave. Preserve a instalação
antiga se o histórico local for importante; teste a nova versão em outro
aparelho ou emulador. Não desinstale para tentar corrigir esse erro.

Para estabelecer uma assinatura nova, gere a chave fora do repositório:

```sh
keytool -genkeypair -v -storetype JKS -keyalg RSA -keysize 2048 \
  -validity 10000 -keystore "$HOME/lilgym-release.jks" -alias lilgym
```

Guarde o arquivo e as senhas em local seguro, com backup. Não compartilhe a chave
ou as senhas no chat e não faça commit de arquivos de assinatura.

Em **Settings → Secrets and variables → Actions**, configure os secrets:

- `LILGYM_KEYSTORE_B64`: o arquivo JKS em Base64 (Base64 não é criptografia).
- `LILGYM_STORE_PASSWORD`: senha do arquivo JKS.
- `LILGYM_KEY_ALIAS`: nome da chave, por exemplo `lilgym`.
- `LILGYM_KEY_PASSWORD`: senha da chave.

Em **Variables**, configure `LILGYM_SIGNER_SHA256` com a impressão SHA-256 do
certificado. Consulte a linha `SHA256` na saída de:

```sh
keytool -list -v -keystore "$HOME/lilgym-release.jks" -alias lilgym
```

## Gerar o próximo APK

1. Na `main`, aumente a versão e o número de build em `pubspec.yaml`.
2. Em **Actions → Android signing → Run workflow**, selecione `main`.
3. O workflow roda análise e testes, gera o APK e confirma o pacote e a
   impressão digital da assinatura. Baixe o artefato `lilgym-signed-apk`.
4. Antes de publicar manualmente em **Releases**, teste a instalação e, quando
   houver uma versão anterior com a mesma chave, teste uma atualização por
   cima com pelo menos um treino registrado.

O workflow não cria tags nem publica releases. Em pull requests ele usa uma
chave temporária, não acessa os secrets de release e não disponibiliza um APK
para distribuição.

Para gerar a mesma release localmente, configure no ambiente
`LILGYM_KEYSTORE_PATH` (caminho absoluto), `LILGYM_STORE_PASSWORD`,
`LILGYM_KEY_ALIAS` e `LILGYM_KEY_PASSWORD`, então execute:

```sh
flutter build apk --release --target-platform android-arm,android-arm64
```

Confira a assinatura antes de distribuir qualquer APK local.
