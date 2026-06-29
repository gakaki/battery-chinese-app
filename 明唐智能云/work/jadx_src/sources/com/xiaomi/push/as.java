package com.xiaomi.push;

import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.ServiceConnection;
import android.content.pm.PackageInfo;
import android.os.IBinder;
import android.os.Looper;
import android.os.Parcel;

/* JADX INFO: loaded from: classes2.dex */
class as implements au {
    private static boolean a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private Context f569a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private ServiceConnection f570a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private volatile int f568a = 0;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private volatile String f572a = null;

    /* JADX INFO: renamed from: b, reason: collision with other field name */
    private volatile boolean f573b = false;
    private volatile String b = null;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private final Object f571a = new Object();

    private class a implements ServiceConnection {
        private a() {
        }

        @Override // android.content.ServiceConnection
        public void onServiceConnected(ComponentName componentName, IBinder iBinder) {
            try {
                as.this.f572a = b.a(iBinder);
                as.this.f573b = b.m321a(iBinder);
                as.this.b();
                as.this.f568a = 2;
                synchronized (as.this.f571a) {
                    try {
                        as.this.f571a.notifyAll();
                    } catch (Exception unused) {
                    }
                }
            } catch (Exception unused2) {
                as.this.b();
                as.this.f568a = 2;
                synchronized (as.this.f571a) {
                    try {
                        as.this.f571a.notifyAll();
                    } catch (Exception unused3) {
                    }
                }
            } catch (Throwable th) {
                as.this.b();
                as.this.f568a = 2;
                synchronized (as.this.f571a) {
                    try {
                        as.this.f571a.notifyAll();
                    } catch (Exception unused4) {
                    }
                    throw th;
                }
            }
        }

        @Override // android.content.ServiceConnection
        public void onServiceDisconnected(ComponentName componentName) {
        }
    }

    private static class b {
        static String a(IBinder iBinder) {
            Parcel parcelObtain = Parcel.obtain();
            Parcel parcelObtain2 = Parcel.obtain();
            try {
                parcelObtain.writeInterfaceToken("com.uodis.opendevice.aidl.OpenDeviceIdentifierService");
                iBinder.transact(1, parcelObtain, parcelObtain2, 0);
                parcelObtain2.readException();
                return parcelObtain2.readString();
            } finally {
                parcelObtain2.recycle();
                parcelObtain.recycle();
            }
        }

        /* JADX INFO: renamed from: a, reason: collision with other method in class */
        static boolean m321a(IBinder iBinder) {
            Parcel parcelObtain = Parcel.obtain();
            Parcel parcelObtain2 = Parcel.obtain();
            try {
                parcelObtain.writeInterfaceToken("com.uodis.opendevice.aidl.OpenDeviceIdentifierService");
                iBinder.transact(2, parcelObtain, parcelObtain2, 0);
                parcelObtain2.readException();
                return parcelObtain2.readInt() != 0;
            } finally {
                parcelObtain2.recycle();
                parcelObtain.recycle();
            }
        }
    }

    public as(Context context) {
        this.f569a = context;
        a();
    }

    private void a() {
        boolean zBindService;
        this.f570a = new a();
        Intent intent = new Intent("com.uodis.opendevice.OPENIDS_SERVICE");
        intent.setPackage("com.huawei.hwid");
        try {
            zBindService = this.f569a.bindService(intent, this.f570a, 1);
        } catch (Exception unused) {
            zBindService = false;
        }
        this.f568a = zBindService ? 1 : 2;
    }

    private void a(String str) {
        if (this.f568a != 1 || Looper.myLooper() == Looper.getMainLooper()) {
            return;
        }
        synchronized (this.f571a) {
            try {
                com.xiaomi.channel.commonutils.logger.b.m235a("huawei's " + str + " wait...");
                this.f571a.wait(3000L);
            } catch (Exception unused) {
            }
        }
    }

    public static boolean a(Context context) {
        boolean z;
        try {
            PackageInfo packageInfo = context.getPackageManager().getPackageInfo("com.huawei.hwid", 128);
            z = (packageInfo.applicationInfo.flags & 1) != 0;
            a = packageInfo.versionCode >= 20602000;
        } catch (Exception unused) {
        }
        return z;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void b() {
        ServiceConnection serviceConnection = this.f570a;
        if (serviceConnection != null) {
            try {
                this.f569a.unbindService(serviceConnection);
            } catch (Exception unused) {
            }
        }
    }

    @Override // com.xiaomi.push.au
    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public String mo319a() {
        a("getOAID");
        return this.f572a;
    }

    @Override // com.xiaomi.push.au
    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    public boolean mo320a() {
        return a;
    }
}
