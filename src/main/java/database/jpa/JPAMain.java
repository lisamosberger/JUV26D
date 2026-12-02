package database.jpa;


import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityManagerFactory;
import jakarta.persistence.Persistence;
import jakarta.persistence.PersistenceConfiguration;

public class JPAMain {

    static void main() {

        PersistenceConfiguration config = new PersistenceConfiguration("mysql")
                .managedClass(Actor.class)
                .property("hibernate.show_sql", "true")
                .property("hibernate.format_sql", "true")
                .property("hibernate.highlight_sql","true")
                .property("jakarta.persistence.jdbc.url", System.getenv("MYSQL_URL"))
                .property("jakarta.persistence.jdbc.user", System.getenv("MYSQL_USER"))
                .property("jakarta.persistence.jdbc.password", System.getenv("MYSQL_PASS"));


        try (EntityManagerFactory emf = Persistence.createEntityManagerFactory(config)) {

            var ar = new ActorRepository(emf);

            //Insert a new actor into the database
            var newActor = new Actor();
            newActor.setFirstName("Kalle");
            newActor.setLastName("Anka");
            var inserted = ar.insert(newActor);
            System.out.println(inserted);

            //Update the actor we just inserted
            Actor changed = new Actor(inserted.getId(), "Donald", "Duck");
            ar.update(changed);

            //Find one actor by id
            var actor = ar.findById(inserted.getId());
            System.out.println("Actor with id: " + actor.getId() + " has name " +
                    actor.getFirstName() + " " + actor.getLastName() +
                    " " + actor.getLastUpdate());

            //Find many actors
            var actors = ar.findAll(10);
            actors.forEach(System.out::println);
        }
    }
}