# Sistema para Oficina Mecânica

Aplicação desktop em Java Swing para cadastro de clientes, usuários e ordens de serviço. O banco de dados utilizado é MySQL.

> **Estado do projeto:** protótipo. Ainda não está pronto para uso em produção nem para implantação direta em hospedagem compartilhada.

## Tecnologias

- Java Swing (projeto NetBeans/Ant; código-fonte configurado para Java 8).
- MySQL por JDBC.
- MySQL Connector/J e `rs2xml.jar`.

## Requisitos para desenvolvimento local

- JDK 8 ou superior.
- MySQL Server.
- MySQL Workbench (opcional, para executar o script e administrar o banco).
- NetBeans com suporte a projetos Java/Ant, ou Apache Ant.
- Bibliotecas MySQL Connector/J 8.x e `rs2xml.jar`.

As referências às bibliotecas no `nbproject/project.properties` apontam para pastas locais do computador de desenvolvimento. Configure essas dependências no seu ambiente antes de compilar; elas ainda não estão organizadas em um local portátil no repositório.

## Preparar o banco local

1. Inicie o MySQL Server.
2. Abra `database/mecanica1.sql` no MySQL Workbench e execute o script.
3. O script cria o banco `dboficina` e as tabelas `tbusuarios`, `tbclientes` e `tbos`.
4. O script não cadastra um usuário inicial. Para um teste local, crie um usuário administrador substituindo o valor de senha abaixo por uma senha temporária:

   ```sql
   INSERT INTO tbusuarios (iduser, usuario, fone, login, senha, perfil)
   VALUES (1, 'Administrador', '', 'admin', 'SENHA_TEMPORARIA', 'admin');
   ```

   A aplicação atualmente armazena senhas sem hash. Use apenas dados de teste; não use essa instrução com uma senha real ou em produção.

O script usa `CREATE TABLE IF NOT EXISTS`: se as tabelas já existirem, ele não as altera nem migra. Faça backup e prepare uma migração antes de atualizar um banco existente.

## Executar

Abra o projeto no NetBeans e use **Clean and Build**; a classe principal configurada é `br.com.oficina.telas.TelaLogin`. A execução depende de o MySQL estar disponível e das bibliotecas JDBC configuradas corretamente.

## Segurança e limitações conhecidas

- A conexão JDBC está configurada diretamente em `src/br/com/oficina/dal/ModuloConexao.java`, com host, usuário e senha fixos. Não publique nem reutilize credenciais reais; antes de qualquer implantação, revogue a senha exposta e mova a configuração para um mecanismo seguro de segredos.
- A aplicação compara e armazena senhas em texto puro. Implemente hash de senha com salt antes de usar com contas reais.
- O aplicativo é desktop e conecta diretamente ao MySQL; não possui API web nem interface de navegador.
- O arquivo visual `database/Modelo.mwb` pode não refletir o esquema atual. O script SQL é a referência de criação do banco até o modelo ser atualizado.
- Não há procedimento automatizado de migração, backup/restauração ou testes de implantação documentados.

## Hospedagem na Shard Cloud

A Shard Cloud oferece [execução de JARs Java](https://shardcloud.app/pt-br/resources/java-hosting) e [MySQL gerenciado](https://shardcloud.app/pt-br/resources/mysql-hosting), com conexões TLS e rede privada entre aplicações hospedadas na plataforma. Isso, porém, não torna este projeto um site: ele abre janelas Swing e não atende requisições HTTP. O runtime Java da Shard Cloud é para processos Java; aplicações web hospedadas ali precisam atender HTTP na porta indicada pela plataforma.

Como você quer acesso pelo navegador, o caminho recomendado é transformar o sistema em uma aplicação web:

1. **Separar a aplicação em duas partes:** criar um backend Java (por exemplo, Spring Boot com API REST) para autenticação e operações de clientes/OS; criar uma interface web para os usuários. A interface Swing atual não é reaproveitada automaticamente no navegador.
2. **Preparar o banco:** provisionar MySQL gerenciado na Shard Cloud, aplicar migrações versionadas e importar os dados somente após testar em uma cópia. O script atual é para uma instalação nova; `IF NOT EXISTS` não atualiza tabelas existentes e ele não cria o usuário inicial.
3. **Proteger as conexões:** configurar o backend com a URL e as credenciais do banco por variáveis/segredos do ambiente, usando a conexão TLS e, quando possível, a rede privada da Shard Cloud. Não colocar credenciais do banco no navegador nem no repositório.
4. **Proteger as contas:** substituir o armazenamento de senhas em texto puro por hash com salt; criar um fluxo seguro para provisionar o primeiro administrador; usar autorização no backend.
5. **Publicar e testar:** empacotar o backend como JAR executável, configurar o runtime Java conforme o guia da Shard Cloud e garantir que o serviço HTTP escute na porta exigida pela plataforma. Publicar a interface web e validar login, cadastros, ordens, logs, backups e restauração.

**Não envie este projeto atual diretamente para produção.** Antes, também será necessário remover as credenciais MySQL fixas de `ModuloConexao.java`, revogar a senha já exposta, corrigir as dependências locais do NetBeans e validar compilação e implantação.

Se decidir manter o programa desktop em vez de migrar para web, instale-o nos computadores dos funcionários e conecte-o a um backend protegido ou, após uma revisão de segurança, a um banco remoto usando TLS. Não exponha a porta `3306` diretamente à Internet nem distribua uma senha privilegiada dentro do aplicativo.
