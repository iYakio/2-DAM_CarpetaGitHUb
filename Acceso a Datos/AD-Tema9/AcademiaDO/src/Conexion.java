import javax.persistence.Persistence;
import javax.persistence.EntityManager;
import javax.persistence.EntityManagerFactory;

public class Conexion {
    private static EntityManagerFactory emf =
        Persistence.createEntityManagerFactory("data/academia.odb");

    public static EntityManager conectar(){
        return emf.createEntityManager();

    }

    public static void cerrar(){
        emf.close();
    }
}


