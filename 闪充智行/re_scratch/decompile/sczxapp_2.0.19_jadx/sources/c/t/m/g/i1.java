package c.t.m.g;

import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.ServiceConnection;
import android.content.pm.PackageInfo;
import android.content.pm.Signature;
import android.os.Build;
import android.os.IBinder;
import android.os.Looper;
import android.os.SystemClock;
import c.t.m.g.d1;
import c.t.m.g.r1;
import java.security.MessageDigest;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class i1 {
    public Context a;
    public String b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public r1 f125c;
    public ServiceConnection d = new a();

    /* JADX INFO: compiled from: TML */
    public class a implements ServiceConnection {
        public a() {
        }

        @Override // android.content.ServiceConnection
        public void onServiceConnected(ComponentName componentName, IBinder iBinder) {
            i1.this.f125c = r1.a.a(iBinder);
        }

        @Override // android.content.ServiceConnection
        public void onServiceDisconnected(ComponentName componentName) {
            i1.this.f125c = null;
        }
    }

    public i1(Context context) {
        this.a = context;
    }

    public String a(d1.b bVar) {
        if (Looper.myLooper() == Looper.getMainLooper()) {
            throw new IllegalStateException("Cannot run on MainThread");
        }
        Intent intent = new Intent();
        intent.setComponent(new ComponentName("com.heytap.openid", "com.heytap.openid.IdentifyService"));
        intent.setAction("action.com.heytap.openid.OPEN_ID_SERVICE");
        if (this.a.bindService(intent, this.d, 1)) {
            try {
                SystemClock.sleep(com.alipay.sdk.m.y.b.a);
            } catch (Exception e) {
                u4.a("OnePlusDeviceIDHelper", "getID", e);
            }
            if (this.f125c != null) {
                String strA = a("OUID");
                boolean zA = a();
                if (bVar == null) {
                    return strA;
                }
                bVar.a(strA, zA);
                return strA;
            }
        }
        return null;
    }

    public final String a(String str) {
        Signature[] signatureArr;
        String packageName = this.a.getPackageName();
        if (this.b == null) {
            String string = null;
            try {
                signatureArr = this.a.getPackageManager().getPackageInfo(packageName, 64).signatures;
            } catch (Exception e) {
                u4.a("OnePlusDeviceIDHelper", "getID", e);
                signatureArr = null;
            }
            if (signatureArr != null && signatureArr.length > 0) {
                byte[] byteArray = signatureArr[0].toByteArray();
                try {
                    MessageDigest messageDigest = MessageDigest.getInstance("SHA1");
                    if (messageDigest != null) {
                        byte[] bArrDigest = messageDigest.digest(byteArray);
                        StringBuilder sb = new StringBuilder();
                        for (byte b : bArrDigest) {
                            sb.append(Integer.toHexString((b & 255) | 256).substring(1, 3));
                        }
                        string = sb.toString();
                    }
                } catch (Exception e2) {
                    u4.a("OnePlusDeviceIDHelper", "getID", e2);
                }
            }
            this.b = string;
        }
        return ((r1.a.C0009a) this.f125c).a(packageName, this.b, str);
    }

    public final boolean a() {
        PackageInfo packageInfo;
        long longVersionCode;
        try {
            packageInfo = this.a.getPackageManager().getPackageInfo("com.heytap.openid", 0);
            if (Build.VERSION.SDK_INT >= 28) {
                longVersionCode = packageInfo.getLongVersionCode();
            } else {
                longVersionCode = packageInfo.versionCode;
            }
        } catch (Exception e) {
            u4.a("OnePlusDeviceIDHelper", "isSupport 1+", e);
        }
        return packageInfo != null && longVersionCode >= 1;
    }
}
