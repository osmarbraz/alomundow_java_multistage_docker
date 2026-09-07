# Alomundo Java WEB com Docker Multi-stage Build

Aplicação **Alomundo WEB** desenvolvida em **Java** e executada em um container Docker Multi-stage Build.

## Sobre o projeto

 - O projeto foi desenvolvido utilizando o **NetBeans**.
 - O nome do projeto deve ser **alomundow_java_docker**.
 - Utiliza o **Java 8**.
 - Utiliza o **Apache Tomcat 9** como servidor de aplicações Web.
 - Utiliza o **Apache Maven** para automatizar o processo de construção da aplicação.
 - A aplicação é empacotada no formato **WAR (Web Application Archive)**.
 - Utiliza múltiplas etapas de construção (**multi-stage build**) para compilar o código-fonte em uma etapa e executar a aplicação em outra.
 - A **etapa de compilação** contém as ferramentas e dependências necessárias para gerar a aplicação, enquanto a **etapa final** utiliza apenas os arquivos necessários para sua execução.
 - Dessa forma, é possível criar imagens menores, mais leves e com menos dependências, mantendo o ambiente de execução separado do ambiente de compilação.

## Comandos Docker
 - Utilizar o terminal do Windows Powershel em modo administrador.

### Construir a aplicação
 - ```docker build -t alomundow_java_multistage_docker .```

### Rodar a aplicação
 - ```docker run --rm -p 8080:8080 alomundow_java_multistage_docker```

### Abra o navegador em:
 - http://localhost:8080/
 ou
- http://localhost:8080/?nome=Java
 ou
 - http://localhost:8080/servlet/AloMundo
 ou
- http://localhost:8080/servlet/AloMundo?nome=Java

### Remover imagem
 - ```docker rmi alomundow_java_multistage_docker```

## Arquitetura do Sistema

![Arquitetura](arquitetura.png)

## Docker Hub
 - https://hub.docker.com/r/osmarbraz/alomundow_java_multistage_docker 
