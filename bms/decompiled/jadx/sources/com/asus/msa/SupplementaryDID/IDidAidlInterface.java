package com.asus.msa.SupplementaryDID;

import android.os.Binder;
import android.os.IBinder;
import android.os.IInterface;
import android.os.Parcel;

/* JADX INFO: loaded from: classes.dex */
public interface IDidAidlInterface extends IInterface {

    public static abstract class Stub extends Binder implements IDidAidlInterface {

        public static class Proxy implements IDidAidlInterface {

            /* JADX INFO: renamed from: a */
            public IBinder f3971a;

            public Proxy(IBinder iBinder) {
                this.f3971a = iBinder;
            }

            @Override // com.asus.msa.SupplementaryDID.IDidAidlInterface
            /* JADX INFO: renamed from: a */
            public native boolean mo4182a();

            @Override // android.os.IInterface
            public native IBinder asBinder();

            @Override // com.asus.msa.SupplementaryDID.IDidAidlInterface
            public native String getAAID();

            @Override // com.asus.msa.SupplementaryDID.IDidAidlInterface
            public native String getOAID();

            @Override // com.asus.msa.SupplementaryDID.IDidAidlInterface
            public native String getUDID();

            @Override // com.asus.msa.SupplementaryDID.IDidAidlInterface
            public native String getVAID();
        }

        public Stub() {
            attachInterface(this, "com.asus.msa.SupplementaryDID.IDidAidlInterface");
        }

        /* JADX INFO: renamed from: a */
        public static native IDidAidlInterface m4183a(IBinder iBinder);

        @Override // android.os.IInterface
        public native IBinder asBinder();

        @Override // android.os.Binder
        public native boolean onTransact(int i, Parcel parcel, Parcel parcel2, int i2);
    }

    /* JADX INFO: renamed from: a */
    boolean mo4182a();

    String getAAID();

    String getOAID();

    String getUDID();

    String getVAID();
}
