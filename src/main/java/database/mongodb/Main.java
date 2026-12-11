package database.mongodb;

import com.mongodb.client.MongoClient;
import com.mongodb.client.MongoClients;
import com.mongodb.client.model.Filters;

import java.util.stream.StreamSupport;

public class Main {
    static void main () {

        String url = "mongodb://localhost:27017";

        try (MongoClient client = MongoClients.create(url)){
            var database = client.getDatabase("test");
            var collection = database.getCollection("users");

            var document = collection.find().first();
            if (document == null) {
                IO.println("No user detected");
            }
            else {
                IO.println(document.toJson());
                document.append("Country", "Sweden");
                var filter = Filters.eq("_id", document.getObjectId("_id"));
                collection.replaceOne(filter, document);
            }

            var result = collection.find();
            //Iteratable
            for (var doc: result){
                IO.println(doc.toJson());
            }
            //Stream
            StreamSupport.stream(result.spliterator(), false)
                    .map(d -> d.get("name"))
                    .forEach(IO::println);


        }
    }
}
