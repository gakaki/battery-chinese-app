package com.asus.msa.sdid;

import android.os.Binder;
import android.os.IBinder;
import android.os.IInterface;
import android.os.Parcel;
import com.asus.msa.SupplementaryDID.IDidAidlInterface;

/* JADX INFO: loaded from: classes.dex */
public interface IDIDBinderStatusListener extends IInterface {

    public static abstract class Stub extends Binder implements IDIDBinderStatusListener {

        public static class Proxy implements IDIDBinderStatusListener {

            /* JADX INFO: renamed from: a */
            public IBinder f3972a;

            @Override // com.asus.msa.sdid.IDIDBinderStatusListener
            /* JADX INFO: renamed from: a */
            public native void mo4184a(IDidAidlInterface iDidAidlInterface);

            @Override // android.os.IInterface
            public native IBinder asBinder();

            @Override // com.asus.msa.sdid.IDIDBinderStatusListener
            /* JADX INFO: renamed from: b */
            public native void mo4185b();
        }

        public Stub() {
            attachInterface(this, "com.asus.msa.sdid.IDIDBinderStatusListener");
        }

        @Override // android.os.IInterface
        public native IBinder asBinder();

        @Override // android.os.Binder
        public native boolean onTransact(int i, Parcel parcel, Parcel parcel2, int i2);
    }

    /* JADX INFO: renamed from: a */
    void mo4184a(IDidAidlInterface iDidAidlInterface);

    /* JADX INFO: renamed from: b */
    void mo4185b();
}
