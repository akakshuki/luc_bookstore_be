package com.bookstore.utils;

import com.bookstore.dto.AbstractDTO;
import com.bookstore.model.AbstractModel;
import com.bookstore.model.Product;

import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.Arrays;
import java.util.Map;

public class SystemUtils {

    private static SystemUtils systemUtils;

    public static SystemUtils getInstance() {
        if (systemUtils == null) {
            systemUtils = new SystemUtils();
        }
        return systemUtils;
    }

    public String buildFieldGetter(String fieldName) {
        char[] fieldNameChars = fieldName.toCharArray();
        fieldNameChars[0] = Character.toUpperCase(fieldNameChars[0]);

        return "get" + new String(fieldNameChars);
    }

    public String buildFieldSetter(String fieldName) {
        char[] fieldNameChars = fieldName.toCharArray();
        fieldNameChars[0] = Character.toUpperCase(fieldNameChars[0]);

        return "set" + new String(fieldNameChars);
    }

//    public static void printFieldName(AbstractModel model) {
//        Product product = new Product();
//        Method[] methods = product.getClass().getMethods();
//        for(Method method: methods) {
//            String name = method.getName();
//            char[] methodNames = name.substring(3).toCharArray();
//            methodNames[0] = Character.toLowerCase(methodNames[0]);
//            if(name.startsWith("set")) {
//                System.out.println(new String(methodNames));
//            }
//        }
//    }
}
