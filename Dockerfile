# ETAPA 1 - COMPILAÇÃO DA APLICAÇÃO
# Define a imagem base utilizada para compilar a aplicação Web Java.
# A imagem contém o Maven e o JDK 8, necessários para realizar
# o processo de compilação e empacotamento da aplicação.
FROM maven:3.8.8-eclipse-temurin-8 AS build

# Define o diretório de trabalho dentro do container.
# Todos os comandos seguintes serão executados neste diretório.
WORKDIR /app

# Copia o arquivo pom.xml para o diretório de trabalho.
# O arquivo contém as configurações do projeto Maven e suas
# respectivas dependências.
COPY pom.xml .

# Faz o download das dependências necessárias para o projeto.
# Dessa forma, as dependências ficam disponíveis no ambiente
# utilizado durante a compilação.
RUN mvn dependency:go-offline

# Copia o código-fonte da aplicação para o container.
COPY src ./src

# Compila a aplicação e gera o arquivo WAR.
# O parâmetro "-DskipTests" evita a execução dos testes durante
# a construção da imagem.
RUN mvn clean package -DskipTests

# ETAPA 2 - EXECUÇÃO DA APLICAÇÃO
# Define a imagem base utilizada para executar a aplicação Web Java.
# A imagem contém o Apache Tomcat 9.0 com JDK 8.
#
# Esta é a imagem que será utilizada como base para a imagem final.
# As ferramentas utilizadas na compilação, como o Maven, não serão
# incluídas nesta etapa.
FROM tomcat:9.0-jdk8

# Copia o arquivo WAR gerado na etapa de compilação para o
# diretório de aplicações Web do Tomcat dentro do container.
#
# O arquivo é obtido diretamente da etapa "build", sem a
# necessidade de gerar previamente o WAR no computador.
#
# Arquivo de origem na etapa de compilação:
# /app/target/alomundow_java_multistage_docker-0.0.1.war
#
# Arquivo de destino dentro do container:
# /usr/local/tomcat/webapps/ROOT.war
#
# O nome ROOT.war faz com que o Tomcat disponibilize a aplicação
# diretamente na raiz do servidor Web.
#
# Dessa forma, a aplicação poderá ser acessada utilizando:
# http://localhost:8080
COPY --from=build /app/target/alomundow_java_multistage_docker-0.0.1.war /usr/local/tomcat/webapps/ROOT.war


# Informa que a aplicação Web utiliza a porta 8080 dentro do container.
#
# A porta 8080 é a porta HTTP padrão utilizada pelo Tomcat
# para receber as requisições da aplicação.
#
# IMPORTANTE:
# O comando EXPOSE apenas documenta a porta utilizada pelo
# container. Para acessar a aplicação pelo computador, é
# necessário publicar a porta utilizando o parâmetro -p
# no comando docker run ou a configuração ports no Docker Compose.
EXPOSE 8080

# Define o comando executado quando o container for iniciado.
#
# "catalina.sh" é o script utilizado pelo Tomcat para controlar
# o servidor de aplicações.
#
# O parâmetro "run" inicia o Tomcat em primeiro plano,
# mantendo o processo principal ativo dentro do container.
#
# Manter o Tomcat em primeiro plano é importante para que o
# Docker consiga acompanhar o processo principal do container.
CMD ["catalina.sh", "run"]
