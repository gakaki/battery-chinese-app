package com.amap.api.col.p1093sl;

import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.ServiceConnection;
import android.os.IBinder;
import android.os.IInterface;
import android.os.Looper;
import android.os.Parcel;
import android.os.RemoteException;
import java.io.IOException;
import java.util.concurrent.LinkedBlockingQueue;

/* JADX INFO: renamed from: com.amap.api.col.3sl.jb */
/* JADX INFO: compiled from: AdvertisingId.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0737jb {

    /* JADX INFO: renamed from: com.amap.api.col.3sl.jb$a */
    /* JADX INFO: compiled from: AdvertisingId.java */
    private static final class a {

        /* JADX INFO: renamed from: a */
        private final String f1759a;

        /* JADX INFO: renamed from: b */
        private final boolean f1760b;

        /* JADX INFO: renamed from: a */
        public final boolean m2741a() {
            return this.f1760b;
        }

        a(String str, boolean z) {
            this.f1759a = str;
            this.f1760b = z;
        }
    }

    /* JADX INFO: renamed from: a */
    public static String m2738a(Context context) {
        try {
            a aVarM2739b = m2739b(context);
            if (aVarM2739b != null && !aVarM2739b.m2741a()) {
                return aVarM2739b.f1759a;
            }
        } catch (Throwable unused) {
        }
        return null;
    }

    /* JADX INFO: renamed from: b */
    private static a m2739b(Context context) throws Exception {
        if (Looper.myLooper() == Looper.getMainLooper()) {
            return null;
        }
        context.getPackageManager().getPackageInfo("com.android.vending", 0);
        b bVar = new b((byte) 0);
        Intent intent = new Intent("com.google.android.gms.ads.identifier.service.START");
        intent.setPackage("com.google.android.gms");
        if (context.bindService(intent, bVar, 1)) {
            try {
                try {
                    c cVar = new c(bVar.m2742a());
                    boolean zM2744b = cVar.m2744b();
                    return new a(zM2744b ? "" : cVar.m2743a(), zM2744b);
                } catch (Exception e) {
                    throw e;
                }
            } finally {
                context.unbindService(bVar);
            }
        }
        throw new IOException("Google Play connection failed");
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.jb$b */
    /* JADX INFO: compiled from: AdvertisingId.java */
    private static final class b implements ServiceConnection {

        /* JADX INFO: renamed from: a */
        boolean f1761a;

        /* JADX INFO: renamed from: b */
        private final LinkedBlockingQueue<IBinder> f1762b;

        @Override // android.content.ServiceConnection
        public final void onServiceDisconnected(ComponentName componentName) {
        }

        private b() {
            this.f1761a = false;
            this.f1762b = new LinkedBlockingQueue<>(1);
        }

        /* synthetic */ b(byte b) {
            this();
        }

        @Override // android.content.ServiceConnection
        public final void onServiceConnected(ComponentName componentName, IBinder iBinder) {
            try {
                this.f1762b.put(iBinder);
            } catch (InterruptedException unused) {
            }
        }

        /* JADX INFO: renamed from: a */
        public final IBinder m2742a() throws InterruptedException {
            if (this.f1761a) {
                throw new IllegalStateException();
            }
            this.f1761a = true;
            return this.f1762b.take();
        }
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.jb$c */
    /* JADX INFO: compiled from: AdvertisingId.java */
    private static final class c implements IInterface {

        /* JADX INFO: renamed from: a */
        private IBinder f1763a;

        @Override // android.os.IInterface
        public final IBinder asBinder() {
            return this.f1763a;
        }

        public c(IBinder iBinder) {
            this.f1763a = iBinder;
        }

        /* JADX INFO: renamed from: a */
        public final String m2743a() throws RemoteException {
            Parcel parcelObtain = Parcel.obtain();
            Parcel parcelObtain2 = Parcel.obtain();
            try {
                parcelObtain.writeInterfaceToken("com.google.android.gms.ads.identifier.internal.IAdvertisingIdService");
                this.f1763a.transact(1, parcelObtain, parcelObtain2, 0);
                parcelObtain2.readException();
                return parcelObtain2.readString();
            } finally {
                parcelObtain2.recycle();
                parcelObtain.recycle();
            }
        }

        /* JADX INFO: renamed from: b */
        public final boolean m2744b() throws RemoteException {
            Parcel parcelObtain = Parcel.obtain();
            Parcel parcelObtain2 = Parcel.obtain();
            try {
                parcelObtain.writeInterfaceToken("com.google.android.gms.ads.identifier.internal.IAdvertisingIdService");
                parcelObtain.writeInt(1);
                this.f1763a.transact(2, parcelObtain, parcelObtain2, 0);
                parcelObtain2.readException();
                return parcelObtain2.readInt() != 0;
            } finally {
                parcelObtain2.recycle();
                parcelObtain.recycle();
            }
        }
    }
}
