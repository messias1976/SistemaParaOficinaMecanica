/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package br.com.oficina.dal;

import java.sql.*;

/**
 *
 * @author Messias
 */
public class ModuloConexao {
    //método responsavel pela conexao co o banco
    public static Connection conector(){
        java.sql.Connection conexao = null;
        // alinha abaixo chama o driver importado
        String driver ="com.mysql.cj.jdbc.Driver";
        // armazenando informações referente ao banco
        String url="jdbc:mysql://localhost:3306/dboficina";
        String user="root";
        String password="#Messias1976";
        // estabelecendo a conexao com o banco
        try {
            Class.forName(driver);
            conexao = DriverManager.getConnection(url, user, password);
            return conexao;
        } catch (Exception e) {
            // a linha abaixo serve de apoio para esclarecer o erro 
           // System.out.println(e);
            return null;
        }
    }
}
