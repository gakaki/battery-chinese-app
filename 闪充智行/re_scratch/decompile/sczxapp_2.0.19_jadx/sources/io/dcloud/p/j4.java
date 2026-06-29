package io.dcloud.p;

import android.content.Context;
import android.content.SharedPreferences;
import android.text.TextUtils;
import io.dcloud.p.x0;
import io.dcloud.sdk.base.entry.AdData;
import java.io.File;
import java.io.IOException;
import java.io.OutputStream;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;

/* JADX INFO: compiled from: r8-map-id-4693bad0aaa94051d701483b5008bd96bc8e944ba1f0761f87775fd00bab3ef9 */
/* JADX INFO: loaded from: classes2.dex */
public class j4 {
    private static int a = 1;
    private static x0 b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static SharedPreferences f765c;
    private static j4 d;
    private static Map e = new ConcurrentHashMap();

    j4() {
    }

    private x0 a(Context context) {
        if (b == null) {
            synchronized (j4.class) {
                if (b == null) {
                    try {
                        b = x0.a(new File(context.getFilesDir(), "dcloudcache"), a, 1, 10240L);
                    } catch (IOException unused) {
                    }
                }
            }
        }
        return b;
    }

    private static void c(Context context) {
        if (f765c == null) {
            synchronized (j4.class) {
                if (f765c == null) {
                    f765c = context.getSharedPreferences("dcloudcache", 0);
                }
            }
        }
    }

    public Map b(Context context) {
        c(context);
        Map<String, ?> all = f765c.getAll();
        if (all != null) {
            for (String str : all.keySet()) {
                if (!TextUtils.isEmpty(str) && !e.containsKey(str)) {
                    io.dcloud.sdk.base.entry.a aVar = new io.dcloud.sdk.base.entry.a(str);
                    aVar.a((String) all.get(str));
                    e.put(str, aVar);
                }
            }
        }
        return e;
    }

    public static j4 a() {
        if (d == null) {
            synchronized (j4.class) {
                if (d == null) {
                    d = new j4();
                    e.clear();
                }
            }
        }
        return d;
    }

    public void b(Context context, String str) {
        e.remove(str);
        c(context);
        SharedPreferences.Editor editorEdit = f765c.edit();
        editorEdit.remove(str);
        editorEdit.apply();
        try {
            a(context).d(str);
        } catch (IOException unused) {
        }
    }

    private void a(Context context, String str, String str2) {
        c(context);
        SharedPreferences.Editor editorEdit = f765c.edit();
        editorEdit.putString(str, str2);
        editorEdit.apply();
    }

    public void a(Context context, AdData adData, String str) {
        io.dcloud.sdk.base.entry.a aVar = new io.dcloud.sdk.base.entry.a(adData.k());
        aVar.a(adData.h());
        aVar.a(adData);
        e.put(adData.k(), aVar);
        try {
            a(context, adData.k(), adData.h());
            x0.c cVarA = a(context).a(adData.k());
            OutputStream outputStreamA = cVarA.a(0);
            outputStreamA.write(str.getBytes());
            outputStreamA.close();
            cVarA.b();
            a(context).flush();
        } catch (Exception unused) {
        }
    }

    public String a(Context context, String str) {
        try {
            return a(context).b(str).getString(0);
        } catch (Exception unused) {
            return null;
        }
    }
}
