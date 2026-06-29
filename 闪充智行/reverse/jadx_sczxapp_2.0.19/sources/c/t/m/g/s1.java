package c.t.m.g;

import android.os.Binder;
import android.os.IBinder;
import android.os.IInterface;
import android.os.Parcel;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public interface s1 extends IInterface {

    /* JADX INFO: compiled from: TML */
    public static abstract class a extends Binder implements s1 {

        /* JADX INFO: renamed from: c.t.m.g.s1$a$a, reason: collision with other inner class name */
        /* JADX INFO: compiled from: TML */
        public static class C0010a implements s1 {
            public IBinder a;

            public C0010a(IBinder iBinder) {
                this.a = iBinder;
            }

            public String a(String str, String str2, String str3) {
                String string;
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    try {
                        parcelObtain.writeInterfaceToken("com.heytap.openid.IOpenID");
                        parcelObtain.writeString(str);
                        parcelObtain.writeString(str2);
                        parcelObtain.writeString(str3);
                        this.a.transact(1, parcelObtain, parcelObtain2, 0);
                        parcelObtain2.readException();
                        string = parcelObtain2.readString();
                    } catch (Exception e) {
                        u4.a("OppoIDInterface", "getID", e);
                        string = null;
                    }
                    return string;
                } finally {
                    parcelObtain.recycle();
                    parcelObtain2.recycle();
                }
            }

            @Override // android.os.IInterface
            public IBinder asBinder() {
                return this.a;
            }
        }

        public static s1 a(IBinder iBinder) {
            if (iBinder == null) {
                return null;
            }
            IInterface iInterfaceQueryLocalInterface = iBinder.queryLocalInterface("com.heytap.openid.IOpenID");
            return (iInterfaceQueryLocalInterface == null || !(iInterfaceQueryLocalInterface instanceof s1)) ? new C0010a(iBinder) : (s1) iInterfaceQueryLocalInterface;
        }
    }
}
