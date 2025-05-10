package com.obms.onlinebookstoremanagementsystem.listener;


import com.obms.onlinebookstoremanagementsystem.util.FileNames;
import com.obms.onlinebookstoremanagementsystem.util.JsonFileActions;
import jakarta.servlet.ServletContextEvent;
import jakarta.servlet.ServletContextListener;
import jakarta.servlet.annotation.WebListener;

@WebListener
public class JsonFileInitializer implements ServletContextListener {

    @Override
    public void contextInitialized(ServletContextEvent sce) {
        System.out.println("Initializing data storage...");
        JsonFileActions jsonFileActions = new JsonFileActions();
        System.out.println("books.json Create: " + jsonFileActions.dataStorageInitialization(FileNames.BOOKS));
        System.out.println("admin.json Create: " + jsonFileActions.dataStorageInitialization(FileNames.ADMIN));
        System.out.println("customer.json Create: " + jsonFileActions.dataStorageInitialization(FileNames.CUSTOMER));
        System.out.println("order.json Create: " + jsonFileActions.dataStorageInitialization(FileNames.ORDER));
    }

    @Override
    public void contextDestroyed(ServletContextEvent sce) {
        System.out.println("Closing data storage...");
    }
}