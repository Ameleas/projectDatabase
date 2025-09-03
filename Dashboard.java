package databaseClothingStore;

import Java.Repository;

public class Dashboard {

    public Dashboard () throws InterruptedException {
        Java.Repository r = new Repository() ;

        System.out.println("\n1\n" + r.getSweetpantsCostumer());
        System.out.println("\n2\n" + r.getTotalShoppingSum());
        System.out.println("\n3\n" + r.top5List());
    }

    public static void main(String[] args) throws InterruptedException {
        new Java.Dashboard();
    }
}
