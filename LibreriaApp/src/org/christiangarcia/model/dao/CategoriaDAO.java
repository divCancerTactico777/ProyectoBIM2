package org.christiangarcia.model.dao;
 
import java.util.List;
import org.christiangarcia.model.Categoria;
 
public interface CategoriaDAO {
    //guardar la firma de metodo: es un metodo sin contenido 
    // sirven para implementar obligatoeiamente las firmas de metodo
    //CRUD

    boolean insertar (Categoria categoria);
    List<Categoria> listar();
    Categoria buscar(int id);
    boolean actualizar(Categoria categoria);
    boolean eliminar(int id);
}