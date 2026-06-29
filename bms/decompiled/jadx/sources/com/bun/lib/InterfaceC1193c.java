package com.bun.lib;

import android.os.Binder;
import android.os.IBinder;
import android.os.IInterface;

/* JADX INFO: renamed from: com.bun.lib.c */
/* JADX INFO: loaded from: classes.dex */
public interface InterfaceC1193c extends IInterface {

    /* JADX INFO: renamed from: com.bun.lib.c$a */
    public static abstract class a extends Binder implements InterfaceC1193c {

        /* JADX INFO: renamed from: com.bun.lib.c$a$a, reason: collision with other inner class name */
        private static class C3462a implements InterfaceC1193c {

            /* JADX INFO: renamed from: a */
            private IBinder f4453a;

            C3462a(IBinder iBinder) {
                this.f4453a = iBinder;
            }

            @Override // android.os.IInterface
            public native IBinder asBinder();

            @Override // com.bun.lib.InterfaceC1193c
            /* JADX INFO: renamed from: c */
            public native boolean mo4789c();

            @Override // com.bun.lib.InterfaceC1193c
            public native String getAAID();

            @Override // com.bun.lib.InterfaceC1193c
            public native String getOAID();

            @Override // com.bun.lib.InterfaceC1193c
            public native String getVAID();

            @Override // com.bun.lib.InterfaceC1193c
            public native boolean isSupported();

            @Override // com.bun.lib.InterfaceC1193c
            public native void shutDown();
        }

        /* JADX INFO: renamed from: a */
        public static native InterfaceC1193c m4790a(IBinder iBinder);
    }

    /* JADX INFO: renamed from: c */
    boolean mo4789c();

    String getAAID();

    String getOAID();

    String getVAID();

    boolean isSupported();

    void shutDown();
}
