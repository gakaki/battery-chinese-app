package com.heytap.openid;

import android.os.Binder;
import android.os.IBinder;
import android.os.IInterface;

/* JADX INFO: renamed from: com.heytap.openid.a */
/* JADX INFO: loaded from: classes2.dex */
public interface InterfaceC1471a extends IInterface {

    /* JADX INFO: renamed from: com.heytap.openid.a$a */
    public static abstract class a extends Binder implements InterfaceC1471a {

        /* JADX INFO: renamed from: com.heytap.openid.a$a$a, reason: collision with other inner class name */
        private static class C3463a implements InterfaceC1471a {

            /* JADX INFO: renamed from: a */
            public IBinder f4612a;

            public C3463a(IBinder iBinder) {
                this.f4612a = iBinder;
            }

            /* JADX INFO: renamed from: a */
            public native String m4996a(String str, String str2, String str3);

            @Override // android.os.IInterface
            public native IBinder asBinder();
        }

        /* JADX INFO: renamed from: a */
        public static native InterfaceC1471a m4995a(IBinder iBinder);
    }
}
