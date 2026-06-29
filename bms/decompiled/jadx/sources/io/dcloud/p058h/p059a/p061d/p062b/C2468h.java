package io.dcloud.p058h.p059a.p061d.p062b;

import android.content.Context;
import android.content.SharedPreferences;
import android.text.TextUtils;
import io.dcloud.p058h.p065b.C2479a;
import io.dcloud.sdk.base.entry.AdData;
import io.dcloud.sdk.base.entry.C2644a;
import java.io.File;
import java.io.IOException;
import java.io.OutputStream;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;

/* JADX INFO: renamed from: io.dcloud.h.a.d.b.h */
/* JADX INFO: loaded from: classes2.dex */
public class C2468h {

    /* JADX INFO: renamed from: a */
    private static int f6317a = 1;

    /* JADX INFO: renamed from: b */
    private static C2479a f6318b;

    /* JADX INFO: renamed from: c */
    private static SharedPreferences f6319c;

    /* JADX INFO: renamed from: d */
    private static C2468h f6320d;

    /* JADX INFO: renamed from: e */
    private static Map<String, C2644a> f6321e = new ConcurrentHashMap();

    C2468h() {
    }

    /* JADX INFO: renamed from: b */
    public Map<String, C2644a> m6521b(Context context) {
        m6518c(context);
        Map<String, ?> all = f6319c.getAll();
        if (all != null) {
            for (String str : all.keySet()) {
                if (!TextUtils.isEmpty(str) && !f6321e.containsKey(str)) {
                    C2644a c2644a = new C2644a(str);
                    c2644a.m7394a((String) all.get(str));
                    f6321e.put(str, c2644a);
                }
            }
        }
        return f6321e;
    }

    /* JADX INFO: renamed from: a */
    private C2479a m6516a(Context context) {
        if (f6318b == null) {
            synchronized (C2468h.class) {
                if (f6318b == null) {
                    try {
                        f6318b = C2479a.m6561a(new File(context.getFilesDir(), "dcloudcache"), f6317a, 1, 10240L);
                    } catch (IOException unused) {
                    }
                }
            }
        }
        return f6318b;
    }

    /* JADX INFO: renamed from: c */
    private static void m6518c(Context context) {
        if (f6319c == null) {
            synchronized (C2468h.class) {
                if (f6319c == null) {
                    f6319c = context.getSharedPreferences("dcloudcache", 0);
                }
            }
        }
    }

    /* JADX INFO: renamed from: a */
    public static C2468h m6515a() {
        if (f6320d == null) {
            synchronized (C2468h.class) {
                if (f6320d == null) {
                    f6320d = new C2468h();
                    f6321e.clear();
                }
            }
        }
        return f6320d;
    }

    /* JADX INFO: renamed from: b */
    public void m6522b(Context context, String str) {
        f6321e.remove(str);
        m6518c(context);
        SharedPreferences.Editor editorEdit = f6319c.edit();
        editorEdit.remove(str);
        editorEdit.apply();
        try {
            m6516a(context).m6586d(str);
        } catch (IOException unused) {
        }
    }

    /* JADX INFO: renamed from: a */
    private void m6517a(Context context, String str, String str2) {
        m6518c(context);
        SharedPreferences.Editor editorEdit = f6319c.edit();
        editorEdit.putString(str, str2);
        editorEdit.apply();
    }

    /* JADX INFO: renamed from: a */
    public void m6520a(Context context, AdData adData, String str) {
        C2644a c2644a = new C2644a(adData.m7380k());
        c2644a.m7394a(adData.m7377h());
        c2644a.m7393a(adData);
        f6321e.put(adData.m7380k(), c2644a);
        try {
            m6517a(context, adData.m7380k(), adData.m7377h());
            C2479a.c cVarM6583a = m6516a(context).m6583a(adData.m7380k());
            OutputStream outputStreamM6591a = cVarM6583a.m6591a(0);
            outputStreamM6591a.write(str.getBytes());
            outputStreamM6591a.close();
            cVarM6583a.m6593b();
            m6516a(context).flush();
        } catch (Exception unused) {
        }
    }

    /* JADX INFO: renamed from: a */
    public String m6519a(Context context, String str) {
        try {
            return m6516a(context).m6584b(str).m6609b(0);
        } catch (Exception unused) {
            return null;
        }
    }
}
