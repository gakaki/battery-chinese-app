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
public class e1 {
    public Context a;
    public final LinkedBlockingQueue<IBinder> b = new LinkedBlockingQueue<>(1);

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public ServiceConnection f101c = new a();

    /* JADX INFO: compiled from: TML */
    public class a implements ServiceConnection {
        public a() {
        }

        @Override // android.content.ServiceConnection
        public void onServiceConnected(ComponentName componentName, IBinder iBinder) {
            try {
                e1.this.b.put(iBinder);
            } catch (Exception e) {
                u4.a("HWDeviceIDHelper", "onServiceConnected", e);
            }
        }

        @Override // android.content.ServiceConnection
        public void onServiceDisconnected(ComponentName componentName) {
        }
    }

    public e1(Context context) {
        this.a = context;
    }

    public void a(d1.b bVar) {
        try {
            this.a.getPackageManager().getPackageInfo("com.huawei.hwid", 0);
        } catch (Exception e) {
            u4.a("HWDeviceIDHelper", "getID", e);
        }
        Intent intent = new Intent("com.uodis.opendevice.OPENIDS_SERVICE");
        intent.setPackage("com.huawei.hwid");
        try {
            if (this.a.bindService(intent, this.f101c, 1)) {
                o1 o1Var = new o1(this.b.take(), this.a);
                String strF = o1Var.f();
                o1Var.e();
                o1Var.g();
                boolean zA = a();
                if (bVar != null) {
                    bVar.a(strF, zA);
                }
            }
        } catch (Exception e2) {
            u4.a("HWDeviceIDHelper", "getID", e2);
        } finally {
            this.a.unbindService(this.f101c);
        }
    }

    public boolean a() {
        try {
            this.a.getPackageManager().getPackageInfo("com.huawei.hwid", 0);
            new Intent("com.uodis.opendevice.OPENIDS_SERVICE").setPackage("com.huawei.hwid");
            return !r2.queryIntentServices(r3, 0).isEmpty();
        } catch (Exception unused) {
            return false;
        }
    }
}
