package c.t.m.g;

import android.content.Context;
import android.content.SharedPreferences;
import android.os.Bundle;
import android.os.Handler;
import android.text.TextUtils;
import com.taobao.weex.el.parse.Operators;
import io.dcloud.WebAppActivity;
import java.util.HashMap;
import java.util.Iterator;
import net.lingala.zip4j.crypto.PBKDF2.BinTools;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class q0 extends k3 {
    public static volatile q0 g = null;
    public static Context h = null;
    public static boolean i = true;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public volatile boolean f165c = true;
    public volatile v2 d = v2.a;
    public volatile Handler e;
    public volatile String f;

    /* JADX INFO: compiled from: TML */
    public class a extends r4 {
        @Override // c.t.m.g.r4
        public void c() {
            try {
                q0.i();
                s0.a();
                r0.b();
                f5.b(s0.a().b(), "last_pull_time", (Object) String.valueOf(0));
                u4.c("TxCC", "last_pull_time is reset 0, " + r0.b().d("last_pull_time"));
            } catch (Throwable unused) {
            }
        }
    }

    /* JADX INFO: compiled from: TML */
    public class c implements Runnable {
        public c() {
        }

        @Override // java.lang.Runnable
        public void run() {
            h5.a(q0.this.new b());
        }

        public /* synthetic */ c(q0 q0Var, a aVar) {
            this();
        }
    }

    public q0() {
        Context context = h;
        if (context == null || context.getApplicationContext() == null) {
            throw new IllegalStateException("Please invoke initial(context,...) first when app started!");
        }
    }

    public static synchronized q0 i() {
        if (g == null) {
            synchronized (q0.class) {
                if (g == null) {
                    g = new q0();
                }
            }
        }
        return g;
    }

    @Override // c.t.m.g.k3
    public String a() {
        return "TxCC";
    }

    @Override // c.t.m.g.k3
    public int f() {
        this.e = new Handler(l4.c("th_loc_extra").getLooper());
        a(WebAppActivity.SPLASH_SECOND);
        return 0;
    }

    public final long h() {
        long jD = r0.b().d("cc_req_interval");
        u4.c("TxCC", "getDelayTime->cc interval: " + jD + ", maxInterval: cc_req_interval");
        if (jD > 86400000) {
            jD = 86400000;
        }
        if (jD < 1800000) {
            jD = 1800000;
        }
        u4.c("TxCC", "getDelayTime->getDelayTime: " + jD);
        return jD;
    }

    public final void j() {
        try {
            int iC = r0.b().c("cc_version");
            long jH = iC == -1 ? 10800000L : h();
            u4.a("TxCC", "schedule : locVer[" + iC + "],delayTime[" + jH + Operators.ARRAY_END_STR);
            a(jH);
        } catch (Throwable th) {
            u4.a("TxCC", "startSchedule error.", th);
        }
    }

    public void b(String str) {
        this.f = str;
    }

    @Override // c.t.m.g.k3
    public void d() {
        try {
            r0.b().f();
            u4.a("TxCC", "shutdown:pull immediately");
            n4.b(this.e);
            a(0L);
            l4.a("th_loc_extra", 100L);
            this.e = null;
        } catch (Throwable th) {
            u4.a("TxCC", "shutdown error.", th);
        }
    }

    public static void a(HashMap<String, String> map) {
        r0.a(map);
    }

    public static void a(Context context, String str, String str2) {
        if (context != null && context.getApplicationContext() != null) {
            Context applicationContext = context.getApplicationContext();
            h = applicationContext;
            x3.a(applicationContext);
            s0.a(str);
            r0.a(str, str2);
            i = true;
            h5.a(new a());
            return;
        }
        throw new NullPointerException("context cannot be null!");
    }

    public static void a(String str) {
        r0.f(str);
    }

    public void a(String str, String str2) {
        try {
            if ("SET_CC_USE_HTTPS".equals(str)) {
                this.f165c = Boolean.parseBoolean(str2);
            }
        } catch (Throwable th) {
            u4.a("TxCC", "set setting data[" + str + "," + str2 + "] error.", th);
        }
    }

    public final void a(long j) {
        if (this.e == null) {
            return;
        }
        Handler handler = this.e;
        c cVar = new c(this, null);
        if (j < 0) {
            j = 0;
        }
        n4.a(handler, cVar, j);
    }

    /* JADX INFO: compiled from: TML */
    public class b extends r4 {

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final JSONObject f166c = new JSONObject();
        public r0 d;
        public s0 e;

        public b() {
            this.d = null;
            this.e = null;
            this.d = r0.b();
            this.e = s0.a();
        }

        public final void a(JSONObject jSONObject) throws JSONException {
            int i;
            SharedPreferences sharedPreferencesB = this.e.b();
            if (sharedPreferencesB == null) {
                return;
            }
            int iC = this.d.c("cc_version");
            try {
                i = Integer.parseInt(jSONObject.optString("version", this.d.e("cc_version")));
            } catch (Throwable unused) {
                i = iC;
            }
            u4.a("TxCC", "locVer:" + iC + ",serVer:" + i);
            if (i == iC) {
                return;
            }
            u4.a("TxCC", "locVer != serVer, clear sp.");
            sharedPreferencesB.edit().clear().apply();
            JSONObject jSONObjectOptJSONObject = jSONObject.optJSONObject("data");
            if (jSONObjectOptJSONObject == null) {
                jSONObjectOptJSONObject = this.f166c;
            }
            SharedPreferences.Editor editorEdit = sharedPreferencesB.edit();
            Iterator<String> itKeys = jSONObjectOptJSONObject.keys();
            while (itKeys.hasNext()) {
                String next = itKeys.next();
                a(editorEdit, next, next, jSONObjectOptJSONObject);
            }
            editorEdit.putString("cc_version", String.valueOf(i));
            editorEdit.putString("app_version", r0.i);
            try {
                long j = Long.parseLong(jSONObjectOptJSONObject.optString("cc_req_interval", this.d.e("cc_req_interval")));
                long j2 = 1800000;
                if (j < 1800000) {
                    j = j2;
                    editorEdit.putString("cc_req_interval", String.valueOf(j));
                } else {
                    j2 = 86400000;
                    if (j > 86400000) {
                        j = j2;
                    }
                    editorEdit.putString("cc_req_interval", String.valueOf(j));
                }
            } catch (Throwable unused2) {
            }
            editorEdit.apply();
        }

        @Override // c.t.m.g.r4
        public void c() {
            try {
                long jD = this.d.d("last_pull_time");
                u4.c("TxCC", "PullCcTimerTask->lastPullTime: " + jD);
                if (q0.i || Math.abs(System.currentTimeMillis() - jD) >= q0.this.h()) {
                    boolean unused = q0.i = false;
                    d();
                } else {
                    u4.a("TxCC", "skip pull");
                }
                if (q0.this.b()) {
                    q0.this.j();
                }
            } catch (Throwable th) {
                u4.a("TxCC", "timer task error.", th);
            }
        }

        public final void d() {
            boolean zB = q0.this.b();
            if (zB) {
                try {
                    this.e.c();
                } catch (Throwable th) {
                    try {
                        u4.a("TxCC", "pullSettings error.", th);
                        if (!zB) {
                            return;
                        }
                    } finally {
                        this.d.e();
                        if (zB) {
                            this.e.d();
                        }
                    }
                }
            }
            JSONObject jSONObjectE = e();
            u4.d("CC", "cc resp: " + jSONObjectE);
            if (jSONObjectE != this.f166c) {
                int i = Integer.parseInt(jSONObjectE.optString("status", "-5"));
                u4.a("TxCC", "status:" + i);
                if (i == 0 && jSONObjectE.has("version")) {
                    a(jSONObjectE);
                }
                f5.b(this.e.b(), "last_pull_time", (Object) String.valueOf(System.currentTimeMillis()));
                u4.c("TxCC", "last_pull_time is set to " + System.currentTimeMillis() + Operators.SPACE_STR);
                Thread.sleep(1000L);
                u4.a("TxCC", "---> finish update xml");
            }
            this.d.e();
            if (!zB) {
            }
        }

        public final JSONObject e() {
            if (q0.this.d == null) {
                return this.f166c;
            }
            String strReplace = d4.a + "?get_c3";
            r0.j = strReplace;
            if (!q0.this.f165c) {
                strReplace = strReplace.replace("https:", "http:");
            }
            u4.a("TxCC", "cc_url:" + strReplace);
            try {
                JSONObject jSONObject = new JSONObject();
                jSONObject.put("cc_version", this.d.e("cc_version"));
                jSONObject.put("m_module", r0.g);
                jSONObject.put("m_channel", r0.h);
                jSONObject.put("m_version", r0.i);
                String strB = q0.this.f;
                if (b5.a(strB) || BinTools.hex.equals(strB)) {
                    strB = g5.b();
                }
                if (b5.a(strB) || BinTools.hex.equals(strB)) {
                    strB = g5.k();
                }
                jSONObject.put("imei", strB);
                String string = jSONObject.toString();
                u4.d("CC", "cc request: " + string);
                String strA = f4.a("cc");
                String strB2 = f4.b(string, strA);
                u4.a("TxCC", "req string: " + string);
                u4.a("TxCC", "req string enc:" + strB2);
                Bundle bundleA = q0.this.d.a(strReplace, strB2.getBytes(), null);
                String string2 = bundleA.getString("msg_suc", "");
                if (TextUtils.isEmpty(string2)) {
                    u4.a("TxCC", "net work error! res = [" + bundleA.getString("msg_fail", "") + Operators.ARRAY_END_STR);
                    return this.f166c;
                }
                u4.a("TxCC", "res:" + string2);
                String string3 = this.f166c.toString();
                if (string3.equals(string2)) {
                    u4.a("TxCC", "network or server error,response empty json");
                } else {
                    u4.a("TxCC", "start dec");
                    string3 = f4.a(string2, strA);
                    u4.a("TxCC", "end dec, " + string3);
                }
                return TextUtils.isEmpty(string3) ? this.f166c : new JSONObject(string3);
            } catch (Throwable th) {
                u4.a("TxCC", "req cc error.", th);
                return this.f166c;
            }
        }

        public final void a(SharedPreferences.Editor editor, String str, String str2, JSONObject jSONObject) {
            try {
                String strE = this.d.e(str);
                if (strE == null) {
                    return;
                }
                editor.putString(str, jSONObject.optString(str2, strE));
            } catch (Exception e) {
                u4.a("TxCC", "update sp error.", e);
            }
        }
    }
}
