# 🧪 Guia de Teste para Professor

## 🚀 Como Testar o Build

### Opção 1: SUPER FÁCIL ⭐
**Duplo-clique nos arquivos:**
- `TEST.bat` - Testa e builda o projeto
- `RUN.bat` - Executa a aplicação

### Opção 2: Comandos Manuais
```bash
# 1. Verificar Java
java -version

# 2. Limpar build
.\gradlew.bat clean

# 3. Executar testes
.\gradlew.bat test

# 4. Build completo
.\gradlew.bat build

# 5. Executar aplicação
java -jar build\libs\CardGeneratorVictorNicolauNeto-0.0.1-SNAPSHOT.jar
```

## ✅ Verificações de Sucesso

### 1. **Testes Unitários**
- ✅ CardGeneratorTest: 8 testes
- ✅ CardValidatorTest: 9 testes  
- ✅ CardControllerTest: 8 testes
- **Total**: 25+ testes passando

### 2. **Build JAR**
- ✅ Arquivo gerado: `build/libs/CardGeneratorVictorNicolauNeto-0.0.1-SNAPSHOT.jar`
- ✅ Tamanho: ~50MB (com dependências)

### 3. **Aplicação Funcionando**
- ✅ URL: http://localhost:8080
- ✅ Login funcional
- ✅ Geração de cartões
- ✅ Painel admin (senha: admin123)
- ✅ API REST ativa

## 🔍 Endpoints para Testar

### API Pública
```bash
# Listar cartões
curl http://localhost:8080/cards/listar

# Gerar cartão (precisa header X-CG-USER)
curl -X POST -H "X-CG-USER: Professor" http://localhost:8080/cards/gerar
```

### Console H2
- **URL**: http://localhost:8080/h2-console
- **JDBC**: `jdbc:h2:file:./data/carddb`
- **User**: `sa`
- **Password**: (vazio)

## 📊 Relatórios Gerados

### Testes
- **Localização**: `build/reports/tests/test/index.html`
- **Cobertura**: Classes principais testadas

### Build
- **JAR**: `build/libs/CardGeneratorVictorNicolauNeto-0.0.1-SNAPSHOT.jar`
- **Logs**: `build/reports/`

## 🎯 Demonstração Completa

1. **Execute**: `test-build.bat`
2. **Aguarde**: Build completo (~2-3 min)
3. **Acesse**: http://localhost:8080
4. **Teste**: Funcionalidades principais
5. **Verifique**: Console H2 e dados

## 📝 Evidências de Qualidade

- ✅ **25+ testes unitários** passando
- ✅ **Validações robustas** implementadas
- ✅ **Algoritmo de Luhn** para cartões válidos
- ✅ **Documentação completa** (API_DOCUMENTATION.md)
- ✅ **Deploy configurado** (Render, Docker)
- ✅ **Boas práticas** Spring Boot

## 🏆 Resultado Esperado

```
BUILD SUCCESSFUL in 2m 15s
8 actionable tasks: 8 executed

✓ Compilation: SUCCESS
✓ Tests: 25 passed, 0 failed
✓ JAR: Generated successfully
✓ Application: Running on port 8080
```