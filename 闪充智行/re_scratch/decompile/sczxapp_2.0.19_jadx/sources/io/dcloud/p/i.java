package io.dcloud.p;

import java.util.ArrayList;
import java.util.HashMap;

/* JADX INFO: compiled from: r8-map-id-4693bad0aaa94051d701483b5008bd96bc8e944ba1f0761f87775fd00bab3ef9 */
/* JADX INFO: loaded from: classes2.dex */
public abstract class i {
    private static HashMap a = new HashMap();
    static ArrayList b = new ArrayList();

    public static void a(String str) {
        b.add(str);
    }

    public static void b(String str) {
        b.remove(str);
    }
}
