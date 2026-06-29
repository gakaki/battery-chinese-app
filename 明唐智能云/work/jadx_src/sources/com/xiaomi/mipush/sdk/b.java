package com.xiaomi.mipush.sdk;

import android.content.Context;
import android.content.SharedPreferences;
import android.text.TextUtils;
import java.util.HashMap;
import java.util.Map;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes2.dex */
public class b {
    private static volatile b a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private Context f529a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private a f530a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    String f531a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private Map<String, a> f532a;

    public static class a {

        /* JADX INFO: renamed from: a, reason: collision with other field name */
        private Context f533a;

        /* JADX INFO: renamed from: a, reason: collision with other field name */
        public String f534a;
        public String b;
        public String c;
        public String d;
        public String e;
        public String f;
        public String g;
        public String h;

        /* JADX INFO: renamed from: a, reason: collision with other field name */
        public boolean f535a = true;

        /* JADX INFO: renamed from: b, reason: collision with other field name */
        public boolean f536b = false;
        public int a = 1;

        public a(Context context) {
            this.f533a = context;
        }

        public static a a(Context context, String str) {
            try {
                JSONObject jSONObject = new JSONObject(str);
                a aVar = new a(context);
                aVar.f534a = jSONObject.getString(com.aliyun.ams.emas.push.notification.f.APP_ID);
                aVar.b = jSONObject.getString("appToken");
                aVar.c = jSONObject.getString("regId");
                aVar.d = jSONObject.getString("regSec");
                aVar.f = jSONObject.getString("devId");
                aVar.e = jSONObject.getString("vName");
                aVar.f535a = jSONObject.getBoolean("valid");
                aVar.f536b = jSONObject.getBoolean("paused");
                aVar.a = jSONObject.getInt("envType");
                aVar.g = jSONObject.getString("regResource");
                return aVar;
            } catch (Throwable th) {
                com.xiaomi.channel.commonutils.logger.b.a(th);
                return null;
            }
        }

        private String a() {
            Context context = this.f533a;
            return com.xiaomi.push.h.m590a(context, context.getPackageName());
        }

        public static String a(a aVar) {
            try {
                JSONObject jSONObject = new JSONObject();
                jSONObject.put(com.aliyun.ams.emas.push.notification.f.APP_ID, aVar.f534a);
                jSONObject.put("appToken", aVar.b);
                jSONObject.put("regId", aVar.c);
                jSONObject.put("regSec", aVar.d);
                jSONObject.put("devId", aVar.f);
                jSONObject.put("vName", aVar.e);
                jSONObject.put("valid", aVar.f535a);
                jSONObject.put("paused", aVar.f536b);
                jSONObject.put("envType", aVar.a);
                jSONObject.put("regResource", aVar.g);
                return jSONObject.toString();
            } catch (Throwable th) {
                com.xiaomi.channel.commonutils.logger.b.a(th);
                return null;
            }
        }

        /* JADX INFO: renamed from: a, reason: collision with other method in class */
        public void m291a() {
            b.a(this.f533a).edit().clear().commit();
            this.f534a = null;
            this.b = null;
            this.c = null;
            this.d = null;
            this.f = null;
            this.e = null;
            this.f535a = false;
            this.f536b = false;
            this.h = null;
            this.a = 1;
        }

        public void a(int i) {
            this.a = i;
        }

        public void a(String str, String str2) {
            this.c = str;
            this.d = str2;
            this.f = com.xiaomi.push.j.j(this.f533a);
            this.e = a();
            this.f535a = true;
        }

        public void a(String str, String str2, String str3) {
            this.f534a = str;
            this.b = str2;
            this.g = str3;
            SharedPreferences.Editor editorEdit = b.a(this.f533a).edit();
            editorEdit.putString(com.aliyun.ams.emas.push.notification.f.APP_ID, this.f534a);
            editorEdit.putString("appToken", str2);
            editorEdit.putString("regResource", str3);
            editorEdit.commit();
        }

        public void a(boolean z) {
            this.f536b = z;
        }

        /* JADX INFO: renamed from: a, reason: collision with other method in class */
        public boolean m292a() {
            return m293a(this.f534a, this.b);
        }

        /* JADX INFO: renamed from: a, reason: collision with other method in class */
        public boolean m293a(String str, String str2) {
            boolean zEquals = TextUtils.equals(this.f534a, str);
            boolean zEquals2 = TextUtils.equals(this.b, str2);
            boolean z = !TextUtils.isEmpty(this.c);
            boolean z2 = !TextUtils.isEmpty(this.d);
            boolean z3 = TextUtils.equals(this.f, com.xiaomi.push.j.j(this.f533a)) || TextUtils.equals(this.f, com.xiaomi.push.j.i(this.f533a));
            boolean z4 = zEquals && zEquals2 && z && z2 && z3;
            if (!z4) {
                com.xiaomi.channel.commonutils.logger.b.e(String.format("register invalid, aid=%s;atn=%s;rid=%s;rse=%s;did=%s", Boolean.valueOf(zEquals), Boolean.valueOf(zEquals2), Boolean.valueOf(z), Boolean.valueOf(z2), Boolean.valueOf(z3)));
            }
            return z4;
        }

        public void b() {
            this.f535a = false;
            b.a(this.f533a).edit().putBoolean("valid", this.f535a).commit();
        }

        public void b(String str, String str2, String str3) {
            this.c = str;
            this.d = str2;
            this.f = com.xiaomi.push.j.j(this.f533a);
            this.e = a();
            this.f535a = true;
            this.h = str3;
            SharedPreferences.Editor editorEdit = b.a(this.f533a).edit();
            editorEdit.putString("regId", str);
            editorEdit.putString("regSec", str2);
            editorEdit.putString("devId", this.f);
            editorEdit.putString("vName", a());
            editorEdit.putBoolean("valid", true);
            editorEdit.putString("appRegion", str3);
            editorEdit.commit();
        }

        public void c(String str, String str2, String str3) {
            this.f534a = str;
            this.b = str2;
            this.g = str3;
        }
    }

    private b(Context context) {
        this.f529a = context;
        c();
    }

    public static SharedPreferences a(Context context) {
        return context.getSharedPreferences("mipush", 0);
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public static b m278a(Context context) {
        if (a == null) {
            synchronized (b.class) {
                if (a == null) {
                    a = new b(context);
                }
            }
        }
        return a;
    }

    private void c() {
        this.f530a = new a(this.f529a);
        this.f532a = new HashMap();
        SharedPreferences sharedPreferencesA = a(this.f529a);
        this.f530a.f534a = sharedPreferencesA.getString(com.aliyun.ams.emas.push.notification.f.APP_ID, null);
        this.f530a.b = sharedPreferencesA.getString("appToken", null);
        this.f530a.c = sharedPreferencesA.getString("regId", null);
        this.f530a.d = sharedPreferencesA.getString("regSec", null);
        this.f530a.f = sharedPreferencesA.getString("devId", null);
        if (!TextUtils.isEmpty(this.f530a.f) && com.xiaomi.push.j.a(this.f530a.f)) {
            this.f530a.f = com.xiaomi.push.j.j(this.f529a);
            sharedPreferencesA.edit().putString("devId", this.f530a.f).commit();
        }
        this.f530a.e = sharedPreferencesA.getString("vName", null);
        this.f530a.f535a = sharedPreferencesA.getBoolean("valid", true);
        this.f530a.f536b = sharedPreferencesA.getBoolean("paused", false);
        this.f530a.a = sharedPreferencesA.getInt("envType", 1);
        this.f530a.g = sharedPreferencesA.getString("regResource", null);
        this.f530a.h = sharedPreferencesA.getString("appRegion", null);
    }

    public int a() {
        return this.f530a.a;
    }

    public a a(String str) {
        if (this.f532a.containsKey(str)) {
            return this.f532a.get(str);
        }
        String str2 = "hybrid_app_info_" + str;
        SharedPreferences sharedPreferencesA = a(this.f529a);
        if (!sharedPreferencesA.contains(str2)) {
            return null;
        }
        a aVarA = a.a(this.f529a, sharedPreferencesA.getString(str2, ""));
        this.f532a.put(str2, aVarA);
        return aVarA;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public String m279a() {
        return this.f530a.f534a;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public void m280a() {
        this.f530a.m291a();
    }

    public void a(int i) {
        this.f530a.a(i);
        a(this.f529a).edit().putInt("envType", i).commit();
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public void m281a(String str) {
        SharedPreferences.Editor editorEdit = a(this.f529a).edit();
        editorEdit.putString("vName", str);
        editorEdit.commit();
        this.f530a.e = str;
    }

    public void a(String str, a aVar) {
        this.f532a.put(str, aVar);
        a(this.f529a).edit().putString("hybrid_app_info_" + str, a.a(aVar)).commit();
    }

    public void a(String str, String str2, String str3) {
        this.f530a.a(str, str2, str3);
    }

    public void a(boolean z) {
        this.f530a.a(z);
        a(this.f529a).edit().putBoolean("paused", z).commit();
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public boolean m282a() {
        Context context = this.f529a;
        return !TextUtils.equals(com.xiaomi.push.h.m590a(context, context.getPackageName()), this.f530a.e);
    }

    public boolean a(String str, String str2) {
        return this.f530a.m293a(str, str2);
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public boolean m283a(String str, String str2, String str3) {
        a aVarA = a(str3);
        return aVarA != null && TextUtils.equals(str, aVarA.f534a) && TextUtils.equals(str2, aVarA.b);
    }

    public String b() {
        return this.f530a.b;
    }

    /* JADX INFO: renamed from: b, reason: collision with other method in class */
    public void m284b() {
        this.f530a.b();
    }

    public void b(String str) {
        this.f532a.remove(str);
        a(this.f529a).edit().remove("hybrid_app_info_" + str).commit();
    }

    public void b(String str, String str2, String str3) {
        this.f530a.b(str, str2, str3);
    }

    /* JADX INFO: renamed from: b, reason: collision with other method in class */
    public boolean m285b() {
        if (this.f530a.m292a()) {
            return true;
        }
        com.xiaomi.channel.commonutils.logger.b.m235a("Don't send message before initialization succeeded!");
        return false;
    }

    /* JADX INFO: renamed from: c, reason: collision with other method in class */
    public String m286c() {
        return this.f530a.c;
    }

    /* JADX INFO: renamed from: c, reason: collision with other method in class */
    public boolean m287c() {
        return this.f530a.m292a();
    }

    public String d() {
        return this.f530a.d;
    }

    /* JADX INFO: renamed from: d, reason: collision with other method in class */
    public boolean m288d() {
        return (TextUtils.isEmpty(this.f530a.f534a) || TextUtils.isEmpty(this.f530a.b) || TextUtils.isEmpty(this.f530a.c) || TextUtils.isEmpty(this.f530a.d)) ? false : true;
    }

    public String e() {
        return this.f530a.g;
    }

    /* JADX INFO: renamed from: e, reason: collision with other method in class */
    public boolean m289e() {
        return this.f530a.f536b;
    }

    public String f() {
        return this.f530a.h;
    }

    /* JADX INFO: renamed from: f, reason: collision with other method in class */
    public boolean m290f() {
        return !this.f530a.f535a;
    }
}
