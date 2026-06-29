package c.t.m.g;

import android.content.SharedPreferences;
import c.t.m.g.o4;
import io.dcloud.common.DHInterface.IApp;
import java.util.Timer;
import java.util.TimerTask;
import org.json.JSONObject;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class x0 {
    public c e;
    public String f;
    public String a = "loc_comm_rsa_pub_key_ver";
    public String b = "loc_comm_rsa_pub_key_64";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public String f204c = "loc_comm_rsa_key_update_time";
    public volatile boolean d = true;
    public boolean g = false;

    /* JADX INFO: compiled from: TML */
    public class a extends TimerTask {
        public final /* synthetic */ Timer a;

        public a(Timer timer) {
            this.a = timer;
        }

        @Override // java.util.TimerTask, java.lang.Runnable
        public void run() {
            l4.a("th_loc_task_t_consume", x0.this.new b());
            this.a.cancel();
        }
    }

    /* JADX INFO: compiled from: TML */
    public class b implements Runnable {

        /* JADX INFO: compiled from: TML */
        public class a implements o4.c {
            public a() {
            }

            @Override // c.t.m.g.o4.c
            public void a(String str) {
                u4.a("UpdateRsaPublicKey", "onFailed:" + str);
                c cVar = x0.this.e;
                if (cVar == null) {
                    return;
                }
                u4.a("UpdateRsaPublicKey", "public key update from server failed, beacause network error");
                cVar.a();
            }

            @Override // c.t.m.g.o4.c
            public void b(String str) {
                JSONObject jSONObject;
                int i;
                try {
                    jSONObject = new JSONObject(str);
                    i = jSONObject.getInt("status");
                } catch (Throwable th) {
                    u4.a("UpdateRsaPublicKey", "parse json error : " + str, th);
                }
                if (i != 0) {
                    u4.a("UpdateRsaPublicKey", "parse json status:" + i + ", json=" + str);
                    c cVar = x0.this.e;
                    if (cVar == null) {
                        return;
                    }
                    u4.a("UpdateRsaPublicKey", "public key update from server failed, because parse response failed");
                    cVar.a();
                    return;
                }
                String string = jSONObject.getString("version");
                String strA = g4.a(jSONObject.getString(IApp.ConfigProperty.CONFIG_KEY));
                c cVar2 = x0.this.e;
                if (cVar2 == null) {
                    return;
                }
                u4.a("UpdateRsaPublicKey", "isCachPubKey to local: " + x0.this.g);
                if (x0.this.g) {
                    SharedPreferences sharedPreferencesA = f5.a();
                    f5.b(sharedPreferencesA, x0.this.a, (Object) string);
                    f5.b(sharedPreferencesA, x0.this.b, (Object) strA);
                    f5.b(sharedPreferencesA, x0.this.f204c, Long.valueOf(System.currentTimeMillis()));
                }
                cVar2.a(s3.a(strA), string);
            }
        }

        public b() {
        }

        @Override // java.lang.Runnable
        public void run() {
            if (x0.this.d) {
                u4.a("UpdateRsaPublicKey", "rsa url: " + x0.this.f);
                o4.a(x0.this.f, new a());
            }
        }
    }

    /* JADX INFO: compiled from: TML */
    public interface c {
        void a();

        void a(byte[] bArr, String str);
    }

    public x0(String str, c cVar) {
        this.e = cVar;
        this.f = str;
    }

    public void a(String str, String str2, String str3) {
        this.g = true;
        this.a = str;
        this.b = str2;
        this.f204c = str3;
    }

    public void a(long j) {
        if (this.g) {
            SharedPreferences sharedPreferencesA = f5.a();
            long jLongValue = ((Long) f5.a(sharedPreferencesA, this.f204c, (Object) 0L)).longValue();
            if (jLongValue != 0) {
                String str = (String) f5.a(sharedPreferencesA, this.a, (Object) "");
                String str2 = (String) f5.a(sharedPreferencesA, this.b, (Object) "");
                c cVar = this.e;
                if (cVar != null) {
                    cVar.a(s3.a(str2), str);
                }
            }
            if (Math.abs(System.currentTimeMillis() - jLongValue) < 259200000) {
                return;
            }
        }
        Timer timer = new Timer();
        timer.schedule(new a(timer), j);
    }
}
