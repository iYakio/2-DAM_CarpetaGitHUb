import javax.persistence.EntityManager;
import javax.swing.text.html.parser.Entity;
import java.util.List;

public class Main {
    public static void main(String[] args) throws Exception {
        EntityManager em = Conexion.conectar();
        
      //  em.getTransaction().begin();
        System.out.println("Conexion establecida");
        
      /*   Alumno a1 = new Alumno("Ana", 19, 8.5);
        Alumno a2 = new Alumno("Luis", 21, 6.2);
        Alumno a3 = new Alumno("Marta", 20, 9.1);
        Alumno a4 = new Alumno("Pedro", 18, 4.5);
        Alumno a5 = new Alumno("Laura", 22, 7.8);
        Alumno a6 = new Alumno("Carlos", 24, 3.9);
        Alumno a7 = new Alumno("Elena", 19, 9.5);
        Alumno a8 = new Alumno("David", 20, 5.0);
        Alumno a9 = new Alumno("Sofia", 23, 8.2);
        Alumno a10 = new Alumno("Miguel", 18, 6.7);

        em.persist(a1);
        em.persist(a2);
        em.persist(a3);
        em.persist(a4);
        em.persist(a5);
        em.persist(a6);
        em.persist(a7);
        em.persist(a8);
        em.persist(a9);
        em.persist(a10);

       em.getTransaction().commit();*/

        List<Alumno> alumnos = em.createQuery(
            "SELECT a from Alumno a",
            Alumno.class
            
        ).getResultList();

        for (Alumno alumno : alumnos){
            System.out.println(alumno);
        }
        
        // 1. Alumnos mayores de 20 años (esperado: 4)
        List<Alumno> mayores20 = em.createQuery(
            "select a from Alumno a where a.edad > 20", Alumno.class
        ).getResultList();
        System.out.println("Mayores de 20 años: " + mayores20.size());
        mayores20.forEach(System.out::println);
        
        // 2. Alumnos aprobados 
        List<Alumno> aprobados = em.createQuery(  
        "select a from Alumno a where a.nota >= 5", 
        Alumno.class).getResultList();

        System.out.println("Aprobados: " + aprobados.size());
        aprobados.forEach(System.out::println);

        // 3. Alumnos suspensos
        List<Alumno> suspensos = em.createQuery(
            "select a from Alumno a where nota <= 5",
            Alumno.class
        ).getResultList();
        System.out.println("Suspensos: " + suspensos.size());
        suspensos.forEach(System.out::println);

        // 4. Alumnos con notas superiores a 8
        List<Alumno> nota8 = em.createQuery(
            "select a from Alumno a where nota > 8",
            Alumno.class
        ).getResultList();

        System.out.println("Notas superiores a 8: " + nota8.size());
        nota8.forEach(System.out::println);

        // 5. Alumnos con edad de 18 años
        List<Alumno> alumno18 = em.createQuery(
            "select a from Alumno a where edad = 18",
            Alumno.class
        ).getResultList();

        System.out.println("Alumnos con 18 años: " + alumno18.size() + " alumnos");
        alumno18.forEach(System.out::println);


        // 6. Alumnos con nota igual a 5
        List<Alumno> alumno5 = em.createQuery(
            "select a from Alumno a where nota = 5",
            Alumno.class
        ).getResultList();

        System.out.println("Número de alumnos con nota igual a 5: " + alumno5.size() + " alumnos");
        alumno5.forEach(System.out::println);


        // 1. Menores de 21 años y nota superior a 8
        List<Alumno> menores21 = em.createQuery(
            "select a from Alumno a where a.edad < 21 and a.nota > 8",
            Alumno.class
        ).getResultList();

        System.out.println("Número de alumnos menores de 21 años y con una nota superior a 8: " + menores21.size() + " alumnos");
        menores21.forEach(System.out::println);

        // 2. Mayores de 22 años o suspensos
        List<Alumno> mayores22 = em.createQuery(
            "select a from Alumno a where a.edad > 22 or a.nota < 5",
            Alumno.class
        ).getResultList();

        System.out.println("Nº de alumnos mayores de 22 años o suspensos: " + mayores22.size()+ " alumnos") ;
        mayores22.forEach(System.out::println);

        // 3. Notas entre 6 y 8
        List<Alumno> notas6y8 = em.createQuery(
            "select a from Alumno a where a.nota between 6 and 8",
            Alumno.class
        ).getResultList();

        System.out.println("Número de alumnos con notas entre 6 y 8: " + notas6y8.size() + " alumnos");
        notas6y8.forEach(System.out::println);

        // 4. Nombres que comiencen por M
        List<Alumno> nombreM = em.createQuery(
            "select a from Alumno a where a.nombre like 'M%",
            Alumno.class
        ).getResultList();

        System.out.println("Número de alumnos que comiencen por M: " + nombreM.size() + " alumnos");
        nombreM.forEach(System.out::println);


        // 1. Alumnos ordenados alfabeticamente
        List<Alumno> alumnoAlfa = em.createQuery(
            "select a from Alumno a order by a.nombre asc",
            Alumno.class
        ).getResultList();

        System.out.println("Alumnado ordenados alfabeticamente: ");
        alumnoAlfa.forEach(System.out::println);

        // 2. Alumnos ordenados de menor a mayor edad
        List<Alumno> menormayor = em.createQuery(
            "select a from Alumno a order by a.edad asc",
            Alumno.class
        ).getResultList();

        System.out.println("Alumnos ordenados de menor a mayor edad");
        menormayor.forEach(System.out::println);

        // 3. Alumnos ordenados de mayor a menor nota
        List<Alumno> mayormenor = em.createQuery(
            "select a from Alumno a order by a.nota desc",
            Alumno.class
        ).getResultList();

        System.out.println("Alumnos ordenados de mayor a menor nota");
        mayormenor.forEach(System.out::println);

        // 4. Los tres mejores alumnos
        List<Alumno> tresmejores = em.createQuery(
            "select a from Alumno a order by a.nota desc",
            Alumno.class
        ).setMaxResults(3).getResultList();

        System.out.println("Mejores tres alumnos:");
        tresmejores.forEach(System.out::println);
        
        em.close();
        Conexion.cerrar();

        
    }
}
