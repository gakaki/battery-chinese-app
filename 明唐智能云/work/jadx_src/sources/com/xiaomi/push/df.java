package com.xiaomi.push;

import android.content.Context;
import android.content.SharedPreferences;
import com.xiaomi.push.ao;
import java.io.File;
import java.io.IOException;
import java.util.Date;
import java.util.HashMap;
import java.util.concurrent.ConcurrentLinkedQueue;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes2.dex */
public class df {
    private static volatile df a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private Context f667a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private final ConcurrentLinkedQueue<b> f668a;

    class a extends b {
        a() {
            super();
        }

        @Override // com.xiaomi.push.df.b, com.xiaomi.push.ao.b
        public void b() {
            df.this.b();
        }
    }

    class b extends ao.b {
        long a = System.currentTimeMillis();

        b() {
        }

        public boolean a() {
            return true;
        }

        @Override // com.xiaomi.push.ao.b
        public void b() {
        }

        /* JADX INFO: renamed from: b, reason: collision with other method in class */
        final boolean m413b() {
            return System.currentTimeMillis() - this.a > 172800000;
        }
    }

    class c extends b {
        int a;

        /* JADX INFO: renamed from: a, reason: collision with other field name */
        File f670a;

        /* JADX INFO: renamed from: a, reason: collision with other field name */
        String f671a;

        /* JADX INFO: renamed from: a, reason: collision with other field name */
        boolean f672a;
        String b;

        /* JADX INFO: renamed from: b, reason: collision with other field name */
        boolean f673b;

        c(String str, String str2, File file, boolean z) {
            super();
            this.f671a = str;
            this.b = str2;
            this.f670a = file;
            this.f673b = z;
        }

        private boolean c() {
            int i;
            int i2 = 0;
            SharedPreferences sharedPreferences = df.this.f667a.getSharedPreferences("log.timestamp", 0);
            String string = sharedPreferences.getString("log.requst", "");
            long jCurrentTimeMillis = System.currentTimeMillis();
            try {
                JSONObject jSONObject = new JSONObject(string);
                jCurrentTimeMillis = jSONObject.getLong("time");
                i = jSONObject.getInt("times");
            } catch (JSONException unused) {
                i = 0;
            }
            if (System.currentTimeMillis() - jCurrentTimeMillis >= 86400000) {
                jCurrentTimeMillis = System.currentTimeMillis();
            } else {
                if (i > 10) {
                    return false;
                }
                i2 = i;
            }
            JSONObject jSONObject2 = new JSONObject();
            try {
                jSONObject2.put("time", jCurrentTimeMillis);
                jSONObject2.put("times", i2 + 1);
                sharedPreferences.edit().putString("log.requst", jSONObject2.toString()).commit();
            } catch (JSONException e) {
                com.xiaomi.channel.commonutils.logger.b.c("JSONException on put " + e.getMessage());
            }
            return true;
        }

        @Override // com.xiaomi.push.df.b
        public boolean a() {
            return bj.e(df.this.f667a) || (this.f673b && bj.b(df.this.f667a));
        }

        @Override // com.xiaomi.push.df.b, com.xiaomi.push.ao.b
        public void b() {
            try {
                if (c()) {
                    HashMap map = new HashMap();
                    map.put("uid", com.xiaomi.push.service.bv.m855a());
                    map.put("token", this.b);
                    map.put("net", bj.m342a(df.this.f667a));
                    bj.a(this.f671a, map, this.f670a, "file");
                }
                this.f672a = true;
            } catch (IOException unused) {
            }
        }

        @Override // com.xiaomi.push.ao.b
        /* JADX INFO: renamed from: c, reason: collision with other method in class */
        public void mo414c() {
            if (!this.f672a) {
                int i = this.a + 1;
                this.a = i;
                if (i < 3) {
                    df.this.f668a.add(this);
                }
            }
            if (this.f672a || this.a >= 3) {
                this.f670a.delete();
            }
            df.this.a((1 << this.a) * 1000);
        }
    }

    private df(Context context) {
        ConcurrentLinkedQueue<b> concurrentLinkedQueue = new ConcurrentLinkedQueue<>();
        this.f668a = concurrentLinkedQueue;
        this.f667a = context;
        concurrentLinkedQueue.add(new a());
        b(0L);
    }

    public static df a(Context context) {
        if (a == null) {
            synchronized (df.class) {
                if (a == null) {
                    a = new df(context);
                }
            }
        }
        a.f667a = context;
        return a;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(long j) {
        b bVarPeek = this.f668a.peek();
        if (bVarPeek == null || !bVarPeek.a()) {
            return;
        }
        b(j);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void b() {
        if (ad.b() || ad.m309a()) {
            return;
        }
        try {
            File file = new File(this.f667a.getExternalFilesDir(null) + "/.logcache");
            if (file.exists() && file.isDirectory()) {
                for (File file2 : file.listFiles()) {
                    file2.delete();
                }
            }
        } catch (NullPointerException unused) {
        }
    }

    private void b(long j) {
        if (this.f668a.isEmpty()) {
            return;
        }
        gz.a(new dh(this), j);
    }

    private void c() {
        while (!this.f668a.isEmpty()) {
            b bVarPeek = this.f668a.peek();
            if (bVarPeek != null) {
                if (!bVarPeek.m413b() && this.f668a.size() <= 6) {
                    return;
                }
                com.xiaomi.channel.commonutils.logger.b.c("remove Expired task");
                this.f668a.remove(bVarPeek);
            }
        }
    }

    public void a() {
        c();
        a(0L);
    }

    public void a(String str, String str2, Date date, Date date2, int i, boolean z) {
        this.f668a.add(new dg(this, i, date, date2, str, str2, z));
        b(0L);
    }
}
