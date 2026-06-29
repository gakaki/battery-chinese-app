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
public class m1 {
    public Context a;
    public String b = "com.mdid.msa";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final LinkedBlockingQueue<IBinder> f144c = new LinkedBlockingQueue<>(1);
    public ServiceConnection d = new a();

    /* JADX INFO: compiled from: TML */
    public class a implements ServiceConnection {
        public a() {
        }

        @Override // android.content.ServiceConnection
        public void onServiceConnected(ComponentName componentName, IBinder iBinder) {
            try {
                m1.this.f144c.put(iBinder);
            } catch (Exception e) {
                u4.a("ZTEDeviceIDHelper", "onServiceConnected", e);
            }
        }

        @Override // android.content.ServiceConnection
        public void onServiceDisconnected(ComponentName componentName) {
        }
    }

    public m1(Context context) {
        this.a = context;
    }

    public final int a() {
        try {
            this.a.getPackageManager().getPackageInfo(this.b, 0);
            return 1;
        } catch (Exception e) {
            u4.a("ZTEDeviceIDHelper", "checkService", e);
            return 0;
        }
    }

    public final void a(String str) {
        a();
        Intent intent = new Intent();
        intent.setClassName(this.b, "com.mdid.msa.service.MsaKlService");
        intent.setAction("com.bun.msa.action.start.service");
        intent.putExtra("com.bun.msa.param.pkgname", str);
        try {
            intent.putExtra("com.bun.msa.param.runinset", true);
            this.a.startService(intent);
        } catch (Exception e) {
            u4.a("ZTEDeviceIDHelper", "startMsaklServer", e);
        }
    }

    public void a(d1.b bVar) {
        try {
            this.a.getPackageManager().getPackageInfo(this.b, 0);
        } catch (Exception e) {
            u4.a("ZTEDeviceIDHelper", "getID", e);
        }
        String packageName = this.a.getPackageName();
        a(packageName);
        Intent intent = new Intent();
        intent.setClassName("com.mdid.msa", "com.mdid.msa.service.MsaIdService");
        intent.setAction("com.bun.msa.action.bindto.service");
        intent.putExtra("com.bun.msa.param.pkgname", packageName);
        try {
            if (this.a.bindService(intent, this.d, 1)) {
                try {
                    t1 t1Var = new t1(this.f144c.take());
                    String strD = t1Var.d();
                    boolean zB = t1Var.b();
                    if (bVar != null) {
                        bVar.a(strD, zB);
                    }
                    this.a.unbindService(this.d);
                } catch (Exception e2) {
                    u4.a("ZTEDeviceIDHelper", "getID", e2);
                }
            }
        } finally {
            this.a.unbindService(this.d);
        }
    }
}
