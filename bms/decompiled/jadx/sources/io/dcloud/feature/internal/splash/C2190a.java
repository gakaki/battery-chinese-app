package io.dcloud.feature.internal.splash;

import android.app.Activity;
import java.lang.ref.SoftReference;
import java.util.ArrayList;
import java.util.HashMap;

/* JADX INFO: renamed from: io.dcloud.feature.internal.splash.a */
/* JADX INFO: loaded from: classes2.dex */
public class C2190a {

    /* JADX INFO: renamed from: a */
    private static HashMap<String, SoftReference<Activity>> f5799a = new HashMap<>();

    /* JADX INFO: renamed from: b */
    static ArrayList<String> f5800b = new ArrayList<>();

    /* JADX INFO: renamed from: a */
    public static void m6118a(String str) {
        f5800b.add(str);
    }

    /* JADX INFO: renamed from: b */
    public static void m6119b(String str) {
        f5800b.remove(str);
    }
}
