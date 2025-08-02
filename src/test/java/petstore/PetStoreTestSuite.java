import com.intuit.karate.junit5.Karate;

class PetStoreTestSuite {

    @Karate.Test
    Karate testAll() {
        return Karate.run("classpath:petstore").relativeTo(getClass());
    }
}
