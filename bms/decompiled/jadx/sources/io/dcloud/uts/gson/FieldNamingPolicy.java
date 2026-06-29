package io.dcloud.uts.gson;

import com.taobao.weex.p023el.parse.Operators;
import java.lang.reflect.Field;
import java.util.Locale;

/* JADX INFO: loaded from: classes2.dex */
public enum FieldNamingPolicy implements FieldNamingStrategy {
    IDENTITY { // from class: io.dcloud.uts.gson.FieldNamingPolicy.1
        @Override // io.dcloud.uts.gson.FieldNamingStrategy
        public String translateName(Field f) {
            return f.getName();
        }
    },
    UPPER_CAMEL_CASE { // from class: io.dcloud.uts.gson.FieldNamingPolicy.2
        @Override // io.dcloud.uts.gson.FieldNamingStrategy
        public String translateName(Field f) {
            return upperCaseFirstLetter(f.getName());
        }
    },
    UPPER_CAMEL_CASE_WITH_SPACES { // from class: io.dcloud.uts.gson.FieldNamingPolicy.3
        @Override // io.dcloud.uts.gson.FieldNamingStrategy
        public String translateName(Field f) {
            return upperCaseFirstLetter(separateCamelCase(f.getName(), Operators.SPACE_STR));
        }
    },
    LOWER_CASE_WITH_UNDERSCORES { // from class: io.dcloud.uts.gson.FieldNamingPolicy.4
        @Override // io.dcloud.uts.gson.FieldNamingStrategy
        public String translateName(Field f) {
            return separateCamelCase(f.getName(), "_").toLowerCase(Locale.ENGLISH);
        }
    },
    LOWER_CASE_WITH_DASHES { // from class: io.dcloud.uts.gson.FieldNamingPolicy.5
        @Override // io.dcloud.uts.gson.FieldNamingStrategy
        public String translateName(Field f) {
            return separateCamelCase(f.getName(), Operators.SUB).toLowerCase(Locale.ENGLISH);
        }
    },
    LOWER_CASE_WITH_DOTS { // from class: io.dcloud.uts.gson.FieldNamingPolicy.6
        @Override // io.dcloud.uts.gson.FieldNamingStrategy
        public String translateName(Field f) {
            return separateCamelCase(f.getName(), Operators.DOT_STR).toLowerCase(Locale.ENGLISH);
        }
    };

    static String separateCamelCase(String name, String separator) {
        StringBuilder sb = new StringBuilder();
        int length = name.length();
        for (int i = 0; i < length; i++) {
            char cCharAt = name.charAt(i);
            if (Character.isUpperCase(cCharAt) && sb.length() != 0) {
                sb.append(separator);
            }
            sb.append(cCharAt);
        }
        return sb.toString();
    }

    static String upperCaseFirstLetter(String name) {
        int length = name.length() - 1;
        int i = 0;
        while (!Character.isLetter(name.charAt(i)) && i < length) {
            i++;
        }
        char cCharAt = name.charAt(i);
        if (Character.isUpperCase(cCharAt)) {
            return name;
        }
        char upperCase = Character.toUpperCase(cCharAt);
        if (i == 0) {
            return upperCase + name.substring(1);
        }
        return name.substring(0, i) + upperCase + name.substring(i + 1);
    }
}
