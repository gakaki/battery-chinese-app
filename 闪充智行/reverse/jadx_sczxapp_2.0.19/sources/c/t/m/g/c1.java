package c.t.m.g;

import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.ServiceConnection;
import android.os.IBinder;
import c.t.m.g.d1;
import java.util.concurrent.LinkedBlockingQueue;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class c1 {
    public Context a;
    public final LinkedBlockingQueue<IBinder> b = new LinkedBlockingQueue<>(1);

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public ServiceConnection f88c = new a();

    /* JADX INFO: compiled from: TML */
    public class a implements ServiceConnection {
        public a() {
        }

        @Override // android.content.ServiceConnection
        public void onServiceConnected(ComponentName componentName, IBinder iBinder) {
            try {
                c1.this.b.put(iBinder);
            } catch (Exception e) {
                u4.a("ASUSDeviceIDHelper", "onServiceConnected", e);
            }
        }

        @Override // android.content.ServiceConnection
        public void onServiceDisconnected(ComponentName componentName) {
        }
    }

    public c1(Context context) {
        this.a = context;
    }

    public void a(d1.b bVar) {
        try {
            this.a.getPackageManager().getPackageInfo("com.asus.msa.SupplementaryDID", 0);
        } catch (Exception e) {
            u4.a("ASUSDeviceIDHelper", "getID", e);
        }
        Intent intent = new Intent();
        intent.setAction("com.asus.msa.action.ACCESS_DID");
        intent.setComponent(new ComponentName("com.asus.msa.SupplementaryDID", "com.asus.msa.SupplementaryDID.SupplementaryDIDService"));
        if (this.a.bindService(intent, this.f88c, 1)) {
            try {
                n1 n1Var = new n1(this.b.take());
                String strE = n1Var.e();
                boolean zF = n1Var.f();
                if (bVar != null) {
                    bVar.a(strE, zF);
                }
            } catch (Exception e2) {
                u4.a("ASUSDeviceIDHelper", "getID", e2);
            }
        }
    }
}
