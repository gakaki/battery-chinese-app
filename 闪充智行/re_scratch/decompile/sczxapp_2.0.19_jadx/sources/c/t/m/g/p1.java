package c.t.m.g;

import android.os.IBinder;
import android.os.Parcel;
import com.alipay.sdk.m.u0.a;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class p1 implements q1 {
    public IBinder a;

    public p1(IBinder iBinder) {
        this.a = iBinder;
    }

    @Override // c.t.m.g.q1
    public boolean a() {
        Parcel parcelObtain = Parcel.obtain();
        Parcel parcelObtain2 = Parcel.obtain();
        try {
            parcelObtain.writeInterfaceToken(a.AbstractBinderC0034a.a);
            this.a.transact(3, parcelObtain, parcelObtain2, 0);
            parcelObtain2.readException();
            z = parcelObtain2.readInt() != 0;
            parcelObtain2.recycle();
            parcelObtain.recycle();
            return z;
        } catch (Throwable unused) {
            parcelObtain2.recycle();
            parcelObtain.recycle();
            return z;
        }
    }

    @Override // android.os.IInterface
    public IBinder asBinder() {
        return null;
    }

    @Override // c.t.m.g.q1
    public String c() {
        Parcel parcelObtain = Parcel.obtain();
        Parcel parcelObtain2 = Parcel.obtain();
        try {
            try {
                parcelObtain.writeInterfaceToken(a.AbstractBinderC0034a.a);
                this.a.transact(1, parcelObtain, parcelObtain2, 0);
                parcelObtain2.readException();
                return parcelObtain2.readString();
            } catch (Exception e) {
                u4.a("LenovoIDInterface", "a", e);
                parcelObtain2.recycle();
                parcelObtain.recycle();
                return null;
            }
        } finally {
            parcelObtain2.recycle();
            parcelObtain.recycle();
        }
    }
}
