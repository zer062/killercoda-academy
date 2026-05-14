# Seu primeiro container

Vamos rodar a imagem mais simples que existe: `hello-world`. Ela serve só para confirmar que o Docker está funcionando.

## O que fazer

No terminal ao lado, execute:

```
docker run hello-world
```

O Docker vai:
1. Procurar a imagem `hello-world` localmente (não vai encontrar)
2. Baixar do Docker Hub
3. Criar um container a partir dela
4. Executar o container (que apenas imprime uma mensagem e termina)

## Depois

Liste todos os containers, incluindo os que já terminaram:

```
docker ps -a
```

Você deve ver o container `hello-world` com status **Exited**.

Quando estiver pronto, clica em **Check** para validar.
