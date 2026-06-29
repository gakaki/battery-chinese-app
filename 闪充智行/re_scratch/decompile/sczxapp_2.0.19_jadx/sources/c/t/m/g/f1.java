package c.t.m.g;

import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.ServiceConnection;
import android.os.IBinder;
import c.t.m.g.d1;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class f1 {
    public Context a;
    public q1 b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public ServiceConnection f107c = new a();

    /* JADX INFO: compiled from: TML */
    public class a implements ServiceConnection {
        public a() {
        }

        @Override // android.content.ServiceConnection
        public void onServiceConnected(ComponentName componentName, IBinder iBinder) {
            f1.this.b = new p1(iBinder);
        }

        @Override // android.content.ServiceConnection
        public void onServiceDisconnected(ComponentName componentName) {
        }
    }

    public f1(Context context) {
        this.a = context;
    }

    public void a(d1.b bVar) {
        q1 q1Var;
        Intent intent = new Intent();
        intent.setClassName("com.zui.deviceidservice", "com.zui.deviceidservice.DeviceidService");
        if (!this.a.bindService(intent, this.f107c, 1) || (q1Var = this.b) == null) {
            return;
        }
        String strC = q1Var.c();
        boolean zA = this.b.a();
        if (bVar != null) {
            bVar.a(strC, zA);
        }
    }
}
