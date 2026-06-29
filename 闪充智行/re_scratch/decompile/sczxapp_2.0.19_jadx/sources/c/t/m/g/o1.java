package c.t.m.g;

import android.content.Context;
import android.os.Build;
import android.os.IBinder;
import android.os.IInterface;
import android.os.Parcel;
import android.provider.Settings;
import android.text.TextUtils;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public final class o1 implements IInterface {
    public IBinder a;
    public Context b;

    public o1(IBinder iBinder, Context context) {
        this.a = iBinder;
        this.b = context;
    }

    @Override // android.os.IInterface
    public IBinder asBinder() {
        return this.a;
    }

    public boolean e() {
        Parcel parcelObtain = Parcel.obtain();
        Parcel parcelObtain2 = Parcel.obtain();
        boolean z = true;
        try {
            parcelObtain.writeInterfaceToken(com.alipay.sdk.m.d.b.a);
            this.a.transact(1, parcelObtain, parcelObtain2, 0);
            parcelObtain2.readException();
            if (parcelObtain2.readInt() == 0) {
                z = false;
            }
        } catch (Throwable unused) {
            parcelObtain.recycle();
            parcelObtain2.recycle();
        }
        parcelObtain.recycle();
        parcelObtain2.recycle();
        return z;
    }

    public String f() {
        String string;
        Parcel parcelObtain = Parcel.obtain();
        Parcel parcelObtain2 = Parcel.obtain();
        try {
            parcelObtain.writeInterfaceToken(com.alipay.sdk.m.d.b.a);
            this.a.transact(1, parcelObtain, parcelObtain2, 0);
            parcelObtain2.readException();
            string = parcelObtain2.readString();
        } catch (Throwable th) {
            parcelObtain.recycle();
            parcelObtain2.recycle();
            u4.a("HWIDInterface", "getID", th);
            string = null;
        }
        parcelObtain.recycle();
        parcelObtain2.recycle();
        return string;
    }

    public String g() {
        if (Build.VERSION.SDK_INT < 24) {
            return null;
        }
        try {
            String string = Settings.Global.getString(this.b.getContentResolver(), "pps_oaid");
            String string2 = Settings.Global.getString(this.b.getContentResolver(), "pps_track_limit");
            if (!TextUtils.isEmpty(string)) {
                if (!TextUtils.isEmpty(string2)) {
                    return "get oaid failed";
                }
            }
            return string;
        } catch (Throwable th) {
            th.printStackTrace();
            return "get oaid failed";
        }
    }
}
