package com.getui.gtc.dim.e;

import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;
import android.os.Build;
import android.os.IBinder;
import android.os.IInterface;
import android.os.Parcel;
import android.os.Process;
import android.util.Base64;
import java.lang.reflect.Method;

/* JADX INFO: loaded from: classes2.dex */
public final class d {
    private static int a = Integer.MIN_VALUE;
    private static Object b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static Method f506c;
    private static Method d;

    private static int a() {
        int i = a;
        if (i != Integer.MIN_VALUE) {
            return i;
        }
        try {
            Class<?> cls = Class.forName(new String(Base64.decode("YW5kcm9pZC5vcy5Vc2VySGFuZGxl", 0)));
            Method declaredMethod = cls.getDeclaredMethod(new String(Base64.decode("Z2V0VXNlcklk", 0)), Integer.TYPE);
            declaredMethod.setAccessible(true);
            int iIntValue = ((Integer) declaredMethod.invoke(cls, Integer.valueOf(Process.myUid()))).intValue();
            a = iIntValue;
            return iIntValue;
        } catch (Throwable th) {
            b.a(th);
            return 0;
        }
    }

    public static PackageInfo a(int i) {
        try {
            if (b == null) {
                b = Class.forName(new String(Base64.decode("YW5kcm9pZC5hcHAuQWN0aXZpdHlUaHJlYWQ=", 0))).getMethod(new String(Base64.decode("Z2V0UGFja2FnZU1hbmFnZXI=", 0)), null).invoke(null, null);
            }
            if (d == null) {
                d = b.getClass().getMethod(new String(Base64.decode("Z2V0UGFja2FnZXNGb3JVaWQ=", 0)), Integer.TYPE);
            }
            String[] strArr = (String[]) d.invoke(b, Integer.valueOf(i));
            if (strArr == null || strArr.length != 1) {
                return null;
            }
            return a(strArr[0], 0);
        } catch (Throwable th) {
            b.a(th);
            return null;
        }
    }

    public static PackageInfo a(String str, int i) throws PackageManager.NameNotFoundException {
        PackageInfo packageInfoA = a(str, i, a());
        if (packageInfoA != null) {
            return packageInfoA;
        }
        throw new PackageManager.NameNotFoundException(str);
    }

    private static PackageInfo a(String str, int i, int i2) {
        try {
            if (b == null) {
                b = Class.forName(new String(Base64.decode("YW5kcm9pZC5hcHAuQWN0aXZpdHlUaHJlYWQ=", 0))).getMethod(new String(Base64.decode("Z2V0UGFja2FnZU1hbmFnZXI=", 0)), null).invoke(null, null);
            }
            if (Build.VERSION.SDK_INT >= 33) {
                return b(str, i);
            }
            if (f506c == null) {
                String str2 = new String(Base64.decode("Z2V0UGFja2FnZUluZm8=", 0));
                Class<?> cls = b.getClass();
                Class<?> cls2 = Integer.TYPE;
                f506c = cls.getMethod(str2, String.class, cls2, cls2);
            }
            return (PackageInfo) f506c.invoke(b, str, Integer.valueOf(i), Integer.valueOf(i2));
        } catch (Throwable th) {
            b.a(th);
            return null;
        }
    }

    private static PackageInfo b(String str, int i) {
        try {
            IBinder iBinderAsBinder = ((IInterface) b).asBinder();
            Parcel parcelObtain = Parcel.obtain();
            Parcel parcelObtain2 = Parcel.obtain();
            try {
                parcelObtain.writeInterfaceToken(iBinderAsBinder.getInterfaceDescriptor());
                parcelObtain.writeString(str);
                parcelObtain.writeLong(i);
                parcelObtain.writeInt(a());
                iBinderAsBinder.transact(3, parcelObtain, parcelObtain2, 0);
                parcelObtain2.readException();
                return parcelObtain2.readInt() != 0 ? (PackageInfo) PackageInfo.CREATOR.createFromParcel(parcelObtain2) : null;
            } finally {
                parcelObtain2.recycle();
                parcelObtain.recycle();
            }
        } catch (Throwable th) {
            b.a(th);
            return null;
        }
    }
}
