package com.obms.onlinebookstoremanagementsystem.util;
import java.util.UUID;

public class UUIDGenerator {
    public static String generate() {
        return UUID.randomUUID().toString();
    }

    public static String generateAdminId() {
        return "ADM-" + generate().substring(0, 8).toUpperCase();
    }
}