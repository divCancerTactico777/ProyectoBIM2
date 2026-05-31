/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package org.christiangarcia.view;
import java.util.Scanner;
import org.christiangarcia.controller.CategoriaController;
import org.christiangarcia.model.conexion.Conexion;
public class MenuPrincipal {
    
    //herramienta scanner
    private final Scanner leer = new Scanner(System.in);
    
    public void iniciarSistema(){
        int opcion;
        do{ 
            System.out.println("-------------------------");
            System.out.println(" SISTEMA CENTRAL LIBRERIA");
            System.out.println("-------------------------");
            System.out.println("1. Entrar a CATEGORIAS");
            System.out.println("2. Entrar a CURSOS");
            System.out.println("3. Entrar a ESTUDIANTES");
            System.out.println("4. SALIR DEL SISTEMA ");
            System.out.println(" Seleccione una opcion: ");
            
            opcion = Integer.parseInt(leer.nextLine());
            
            switch (opcion) {
                case 1:
                    //instanciar vista CATEGORIA
                    CategoriaView vista = new CategoriaView();
                    CategoriaController control = new CategoriaController(vista);
                    control.iniciar();
                    break;
                case 2:
                   //instanciar vista EDITORIALES
                    System.out.println("CURSOS");
                    break;
                case 3:
                    //instanciar vista LIBROS
                    System.out.println("ESTUDIANTES");
                    break;
                case 4:
                    System.out.println("\n HASTA LA PRÓXIMA");
                    break;
                default:
                    System.out.println("no existe esta opción");
            }
        } while (opcion != 4);
    }
}

