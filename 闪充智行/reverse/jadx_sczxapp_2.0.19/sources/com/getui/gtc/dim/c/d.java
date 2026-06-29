package com.getui.gtc.dim.c;

import android.content.ComponentName;
import android.content.ContentProviderClient;
import android.content.Context;
import android.content.Intent;
import android.content.ServiceConnection;
import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;
import android.content.pm.Signature;
import android.database.Cursor;
import android.net.Uri;
import android.os.Binder;
import android.os.Build;
import android.os.Bundle;
import android.os.IBinder;
import android.os.IInterface;
import android.os.Parcel;
import android.os.RemoteException;
import android.text.TextUtils;
import android.util.Base64;
import com.alipay.sdk.m.o0.a;
import com.alipay.sdk.m.u0.a;
import com.taobao.weex.performance.WXInstanceApm;
import io.dcloud.common.constant.AbsoluteConst;
import java.security.MessageDigest;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.TimeUnit;

/* JADX INFO: loaded from: classes2.dex */
public class d {
    static final a a;
    static Context b = null;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    static boolean f499c = false;
    public static final String d;
    private static volatile d e;

    interface a {
        boolean a(Context context);

        String b(Context context);

        boolean c(Context context);
    }

    static class b implements a {
        String a;
        e b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private boolean f500c = false;
        private boolean d = false;
        private final CountDownLatch e = new CountDownLatch(1);
        private final String f;
        private final String g;
        private final String h;
        private final String i;

        public b(String str, String str2, String str3, String str4) {
            this.f = str;
            this.g = str2;
            this.h = str3;
            this.i = str4;
        }

        protected String a() {
            return null;
        }

        @Override // com.getui.gtc.dim.c.d.a
        public boolean a(Context context) {
            if (this.d) {
                return this.f500c;
            }
            if (context == null || TextUtils.isEmpty(this.f)) {
                this.f500c = false;
            } else {
                try {
                    PackageInfo packageInfoA = com.getui.gtc.dim.e.d.a(this.f, 0);
                    if (Build.VERSION.SDK_INT >= 28) {
                        return packageInfoA.getLongVersionCode() >= 1;
                    }
                    this.f500c = packageInfoA.versionCode > 0;
                } catch (Throwable unused) {
                    return false;
                }
            }
            this.d = true;
            return this.f500c;
        }

        protected int b() {
            return 1;
        }

        @Override // com.getui.gtc.dim.c.d.a
        public String b(Context context) {
            e eVar;
            e eVar2;
            if (!TextUtils.isEmpty(this.a) || (eVar = this.b) == null || eVar.a == null) {
                return this.a;
            }
            try {
                String strA = this.b.a.a(d(context), e(context), a(), b());
                this.a = strA;
                if (!TextUtils.isEmpty(strA) && (eVar2 = this.b) != null) {
                    context.unbindService(eVar2);
                }
            } catch (Throwable unused) {
            }
            return this.a;
        }

        @Override // com.getui.gtc.dim.c.d.a
        public boolean c(Context context) {
            if (context == null || TextUtils.isEmpty(this.f)) {
                return false;
            }
            if (this.b == null) {
                this.b = new e(this.i, this.e);
            }
            Intent intent = new Intent();
            if (TextUtils.isEmpty(this.g)) {
                intent.setPackage(this.f);
            } else {
                intent.setComponent(new ComponentName(this.f, this.g));
            }
            if (!TextUtils.isEmpty(this.h)) {
                intent.setAction(this.h);
            }
            return this.b.a(context, intent);
        }

        protected String d(Context context) {
            return null;
        }

        protected String e(Context context) {
            return null;
        }
    }

    public static class c implements a {
        protected static boolean b = false;
        private static String d;
        String[] a;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        protected boolean f501c = false;
        private String e;
        private String f;

        public c(String str, String str2) {
            this.e = str;
            this.f = str2;
        }

        @Override // com.getui.gtc.dim.c.d.a
        public boolean a(Context context) {
            if (this.f501c) {
                return b;
            }
            if (context == null) {
                return false;
            }
            try {
                PackageManager packageManager = context.getPackageManager();
                b = (packageManager == null || packageManager.resolveContentProvider(this.e, 0) == null) ? false : true;
            } catch (Throwable unused) {
                b = false;
            }
            this.f501c = true;
            return b;
        }

        @Override // com.getui.gtc.dim.c.d.a
        public String b(Context context) {
            Cursor cursorQuery;
            if (TextUtils.isEmpty(d)) {
                try {
                    cursorQuery = context.getContentResolver().query(Uri.parse("content://" + this.e + "/" + this.f), null, null, this.a, null);
                    if (cursorQuery != null) {
                        try {
                            cursorQuery.moveToFirst();
                            d = cursorQuery.getString(cursorQuery.getColumnIndex("value"));
                        } catch (Throwable unused) {
                            try {
                                d = null;
                                return d;
                            } finally {
                                if (cursorQuery != null) {
                                    cursorQuery.close();
                                }
                            }
                        }
                    }
                } catch (Throwable unused2) {
                    cursorQuery = null;
                }
                if (cursorQuery != null) {
                }
            }
            return d;
        }

        @Override // com.getui.gtc.dim.c.d.a
        public final boolean c(Context context) {
            return true;
        }
    }

    /* JADX INFO: renamed from: com.getui.gtc.dim.c.d$d, reason: collision with other inner class name */
    public static class C0066d implements IInterface {
        private IBinder a;
        private String b;

        private C0066d(IBinder iBinder, String str) {
            this.a = iBinder;
            this.b = str;
        }

        static C0066d a(IBinder iBinder, String str) {
            if (iBinder == null) {
                return null;
            }
            IInterface iInterfaceQueryLocalInterface = iBinder.queryLocalInterface(str);
            return iInterfaceQueryLocalInterface instanceof C0066d ? (C0066d) iInterfaceQueryLocalInterface : new C0066d(iBinder, str);
        }

        final String a(String str, String str2, String str3, int i) {
            Parcel parcelObtain = Parcel.obtain();
            Parcel parcelObtain2 = Parcel.obtain();
            try {
                try {
                    parcelObtain.writeInterfaceToken(this.b);
                    if (!TextUtils.isEmpty(str)) {
                        parcelObtain.writeString(str);
                    }
                    if (!TextUtils.isEmpty(str2)) {
                        parcelObtain.writeString(str2);
                    }
                    if (!TextUtils.isEmpty(str3)) {
                        parcelObtain.writeString(str3);
                    }
                    this.a.transact(i, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                    return parcelObtain2.readString();
                } catch (Exception unused) {
                    return "";
                }
            } catch (Throwable unused2) {
                parcelObtain.recycle();
                parcelObtain2.recycle();
                return "";
            }
        }

        @Override // android.os.IInterface
        public final IBinder asBinder() {
            return this.a;
        }
    }

    public static class e implements ServiceConnection {
        C0066d a;
        IBinder b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private String f502c;
        private CountDownLatch d;

        e(String str, CountDownLatch countDownLatch) {
            this.f502c = str;
            this.d = countDownLatch;
        }

        final boolean a(Context context, Intent intent) {
            if (context == null) {
                return false;
            }
            if (this.a != null) {
                return true;
            }
            try {
                boolean zBindService = context.bindService(intent, this, 1);
                this.d.await(1L, TimeUnit.SECONDS);
                this.a = C0066d.a(this.b, this.f502c);
                return zBindService;
            } catch (Throwable unused) {
                return false;
            }
        }

        @Override // android.content.ServiceConnection
        public final void onServiceConnected(ComponentName componentName, IBinder iBinder) {
            try {
                this.b = iBinder;
                this.d.countDown();
            } catch (Throwable unused) {
            }
        }

        @Override // android.content.ServiceConnection
        public final void onServiceDisconnected(ComponentName componentName) {
            this.a = null;
            this.b = null;
        }
    }

    public static class f extends b {
        public f() {
            super(a("Y29tLmFzdXMubXNhLlN1cHBsZW1lbnRhcnlESUQ="), a("Y29tLmFzdXMubXNhLlN1cHBsZW1lbnRhcnlESUQuU3VwcGxlbWVudGFyeURJRFNlcnZpY2U="), a("Y29tLmFzdXMubXNhLmFjdGlvbi5BQ0NFU1NfRElE"), a("Y29tLmFzdXMubXNhLlN1cHBsZW1lbnRhcnlESUQuSURpZEFpZGxJbnRlcmZhY2U="));
        }

        private static String a(String str) {
            return new String(Base64.decode(str, 0));
        }

        @Override // com.getui.gtc.dim.c.d.b, com.getui.gtc.dim.c.d.a
        public final /* bridge */ /* synthetic */ boolean a(Context context) {
            return super.a(context);
        }

        @Override // com.getui.gtc.dim.c.d.b
        protected final int b() {
            return 2;
        }

        @Override // com.getui.gtc.dim.c.d.b, com.getui.gtc.dim.c.d.a
        public final /* bridge */ /* synthetic */ String b(Context context) {
            return super.b(context);
        }

        @Override // com.getui.gtc.dim.c.d.b, com.getui.gtc.dim.c.d.a
        public final /* bridge */ /* synthetic */ boolean c(Context context) {
            return super.c(context);
        }
    }

    public static class g extends b {
        public g() {
            super("com.coolpad.deviceidsupport", "com.coolpad.deviceidsupport.DeviceIdService", null, "com.coolpad.deviceidsupport.IDeviceIdManager");
        }

        @Override // com.getui.gtc.dim.c.d.b, com.getui.gtc.dim.c.d.a
        public final /* bridge */ /* synthetic */ boolean a(Context context) {
            return super.a(context);
        }

        @Override // com.getui.gtc.dim.c.d.b
        protected final int b() {
            return 2;
        }

        @Override // com.getui.gtc.dim.c.d.b, com.getui.gtc.dim.c.d.a
        public final /* bridge */ /* synthetic */ String b(Context context) {
            return super.b(context);
        }

        @Override // com.getui.gtc.dim.c.d.b, com.getui.gtc.dim.c.d.a
        public final /* bridge */ /* synthetic */ boolean c(Context context) {
            return super.c(context);
        }
    }

    public static class h extends b {
        public h() {
            super("com.huawei.hwid", null, "com.uodis.opendevice.OPENIDS_SERVICE", com.alipay.sdk.m.d.b.a);
        }

        @Override // com.getui.gtc.dim.c.d.b, com.getui.gtc.dim.c.d.a
        public final /* bridge */ /* synthetic */ boolean a(Context context) {
            return super.a(context);
        }

        @Override // com.getui.gtc.dim.c.d.b, com.getui.gtc.dim.c.d.a
        public final /* bridge */ /* synthetic */ String b(Context context) {
            return super.b(context);
        }

        @Override // com.getui.gtc.dim.c.d.b, com.getui.gtc.dim.c.d.a
        public final /* bridge */ /* synthetic */ boolean c(Context context) {
            return super.c(context);
        }
    }

    public static class i extends b {

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        final CountDownLatch f503c;

        static abstract class a extends Binder implements IInterface {
            public a() {
                attachInterface(this, "com.hihonor.cloudservice.oaid.IOAIDCallBack");
            }

            public abstract void a(int i, Bundle bundle);

            @Override // android.os.IInterface
            public IBinder asBinder() {
                return this;
            }

            @Override // android.os.Binder
            public boolean onTransact(int i, Parcel parcel, Parcel parcel2, int i2) throws RemoteException {
                if (i != 2) {
                    if (i != 1598968902) {
                        return super.onTransact(i, parcel, parcel2, i2);
                    }
                    parcel2.writeString("com.hihonor.cloudservice.oaid.IOAIDCallBack");
                    return true;
                }
                parcel.enforceInterface("com.hihonor.cloudservice.oaid.IOAIDCallBack");
                a(parcel.readInt(), parcel.readInt() != 0 ? (Bundle) Bundle.CREATOR.createFromParcel(parcel) : null);
                parcel2.writeNoException();
                return true;
            }
        }

        public i() {
            super("com.hihonor.id", null, "com.hihonor.id.HnOaIdService", "com.hihonor.cloudservice.oaid.IOAIDService");
            this.f503c = new CountDownLatch(1);
        }

        public static boolean c() {
            PackageInfo packageInfoA;
            try {
                packageInfoA = com.getui.gtc.dim.e.d.a("com.hihonor.id", 0);
            } catch (Throwable unused) {
            }
            return Build.VERSION.SDK_INT >= 28 ? packageInfoA.getLongVersionCode() >= 1 : packageInfoA.versionCode > 0;
        }

        @Override // com.getui.gtc.dim.c.d.b, com.getui.gtc.dim.c.d.a
        public final /* bridge */ /* synthetic */ boolean a(Context context) {
            return super.a(context);
        }

        @Override // com.getui.gtc.dim.c.d.b, com.getui.gtc.dim.c.d.a
        public final String b(Context context) {
            if (!TextUtils.isEmpty(this.a) || this.b == null || this.b.a == null) {
                return this.a;
            }
            try {
                IBinder iBinder = this.b.b;
                a aVar = new a() { // from class: com.getui.gtc.dim.c.d.i.1
                    @Override // com.getui.gtc.dim.c.d.i.a
                    public final void a(int i, Bundle bundle) {
                        if (i == 0 && bundle != null) {
                            i.this.a = bundle.getString("oa_id_flag");
                        }
                        i.this.f503c.countDown();
                    }
                };
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken("com.hihonor.cloudservice.oaid.IOAIDService");
                    parcelObtain.writeStrongBinder(aVar.asBinder());
                    iBinder.transact(2, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                    this.f503c.await(1L, TimeUnit.SECONDS);
                    if (!TextUtils.isEmpty(this.a) && this.b != null) {
                        context.unbindService(this.b);
                    }
                } catch (Throwable th) {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                    throw th;
                }
            } catch (Throwable unused) {
            }
            return this.a;
        }

        @Override // com.getui.gtc.dim.c.d.b, com.getui.gtc.dim.c.d.a
        public final /* bridge */ /* synthetic */ boolean c(Context context) {
            return super.c(context);
        }
    }

    public static class j extends c {
        public j() {
            super("com.meizu.flyme.openidsdk", "");
        }

        @Override // com.getui.gtc.dim.c.d.c, com.getui.gtc.dim.c.d.a
        public final boolean a(Context context) {
            if (super.a(context)) {
                b = true;
            } else {
                try {
                    Cursor cursorQuery = context.getContentResolver().query(Uri.parse("content://com.meizu.flyme.openidsdk/"), null, null, new String[]{AbsoluteConst.PULL_REFRESH_SUPPORT}, null);
                    if (cursorQuery == null) {
                        return false;
                    }
                    cursorQuery.moveToFirst();
                    int columnIndex = cursorQuery.getColumnIndex("value");
                    if (columnIndex >= 0) {
                        String string = cursorQuery.getString(columnIndex);
                        if (TextUtils.isEmpty(string)) {
                            return false;
                        }
                        b = WXInstanceApm.VALUE_ERROR_CODE_DEFAULT.equals(string);
                    } else {
                        b = false;
                    }
                } catch (Throwable unused) {
                    b = false;
                    return false;
                }
            }
            this.f501c = true;
            return b;
        }

        @Override // com.getui.gtc.dim.c.d.c, com.getui.gtc.dim.c.d.a
        public final String b(Context context) {
            this.a = new String[]{"oaid"};
            return super.b(context);
        }
    }

    static class k implements a {
        private boolean a;
        private boolean b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private String f504c;

        private k() {
            this.a = false;
            this.b = false;
            this.f504c = null;
        }

        /* synthetic */ k(byte b) {
            this();
        }

        @Override // com.getui.gtc.dim.c.d.a
        public final boolean a(Context context) {
            if (this.b) {
                return this.a;
            }
            if (context == null) {
                return false;
            }
            try {
                PackageManager packageManager = context.getPackageManager();
                this.a = (packageManager == null || packageManager.resolveContentProvider("cn.nubia.identity", 0) == null) ? false : true;
            } catch (Throwable unused) {
                this.a = false;
            }
            this.b = true;
            return this.a;
        }

        @Override // com.getui.gtc.dim.c.d.a
        public final String b(Context context) {
            Bundle bundleCall;
            try {
                if (TextUtils.isEmpty(this.f504c)) {
                    ContentProviderClient contentProviderClientAcquireContentProviderClient = context.getContentResolver().acquireContentProviderClient(Uri.parse("content://cn.nubia.identity/identity"));
                    if (contentProviderClientAcquireContentProviderClient != null) {
                        bundleCall = contentProviderClientAcquireContentProviderClient.call("getOAID", null, null);
                        try {
                            if (Build.VERSION.SDK_INT >= 24) {
                                Class.forName("android.content.ContentProviderClient").getMethod(AbsoluteConst.EVENTS_CLOSE, null).invoke(contentProviderClientAcquireContentProviderClient, null);
                            } else {
                                contentProviderClientAcquireContentProviderClient.release();
                            }
                        } catch (Throwable unused) {
                        }
                    } else {
                        bundleCall = null;
                    }
                    if (bundleCall == null) {
                        return this.f504c;
                    }
                    if (bundleCall.getInt("code", -1) == 0) {
                        this.f504c = bundleCall.getString("id");
                    }
                }
            } catch (Throwable unused2) {
                this.f504c = null;
            }
            return this.f504c;
        }

        @Override // com.getui.gtc.dim.c.d.a
        public final boolean c(Context context) {
            return true;
        }
    }

    public static class l extends b {

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private String f505c;
        private String d;

        public l() {
            super("com.heytap.openid", "com.heytap.openid.IdentifyService", "action.com.heytap.openid.OPEN_ID_SERVICE", "com.heytap.openid.IOpenID");
        }

        @Override // com.getui.gtc.dim.c.d.b
        protected final String a() {
            return "OUID";
        }

        @Override // com.getui.gtc.dim.c.d.b, com.getui.gtc.dim.c.d.a
        public final /* bridge */ /* synthetic */ boolean a(Context context) {
            return super.a(context);
        }

        @Override // com.getui.gtc.dim.c.d.b, com.getui.gtc.dim.c.d.a
        public final /* bridge */ /* synthetic */ String b(Context context) {
            return super.b(context);
        }

        @Override // com.getui.gtc.dim.c.d.b, com.getui.gtc.dim.c.d.a
        public final /* bridge */ /* synthetic */ boolean c(Context context) {
            return super.c(context);
        }

        @Override // com.getui.gtc.dim.c.d.b
        protected final String d(Context context) {
            if (TextUtils.isEmpty(this.d)) {
                this.d = context.getPackageName();
            }
            return this.d;
        }

        @Override // com.getui.gtc.dim.c.d.b
        protected final String e(Context context) {
            if (TextUtils.isEmpty(this.f505c)) {
                try {
                    String strD = d(context);
                    this.d = strD;
                    Signature[] signatureArr = com.getui.gtc.dim.e.d.a(strD, 64).signatures;
                    if (signatureArr != null && signatureArr.length > 0) {
                        byte[] bArrDigest = MessageDigest.getInstance("SHA1").digest(signatureArr[0].toByteArray());
                        StringBuilder sb = new StringBuilder();
                        for (byte b : bArrDigest) {
                            sb.append(Integer.toHexString((b & 255) | 256).substring(1, 3));
                        }
                        this.f505c = sb.toString();
                    }
                } catch (Throwable unused) {
                }
            }
            return this.f505c;
        }
    }

    public static class m extends b {
        public m() {
            super("com.samsung.android.deviceidservice", "com.samsung.android.deviceidservice.DeviceIdService", null, a.AbstractBinderC0026a.a);
        }

        @Override // com.getui.gtc.dim.c.d.b, com.getui.gtc.dim.c.d.a
        public final /* bridge */ /* synthetic */ boolean a(Context context) {
            return super.a(context);
        }

        @Override // com.getui.gtc.dim.c.d.b, com.getui.gtc.dim.c.d.a
        public final /* bridge */ /* synthetic */ String b(Context context) {
            return super.b(context);
        }

        @Override // com.getui.gtc.dim.c.d.b, com.getui.gtc.dim.c.d.a
        public final /* bridge */ /* synthetic */ boolean c(Context context) {
            return super.c(context);
        }
    }

    public static class n extends c {
        public n() {
            super("com.vivo.vms.IdProvider", "IdentifierId/OAID");
        }
    }

    public static class o implements a {
        private static String b;
        private Class<?> a = null;

        @Override // com.getui.gtc.dim.c.d.a
        public final boolean a(Context context) {
            try {
                this.a = Class.forName("com.android.id.impl.IdProviderImpl");
                return true;
            } catch (Throwable unused) {
                return false;
            }
        }

        @Override // com.getui.gtc.dim.c.d.a
        public final String b(Context context) {
            if (TextUtils.isEmpty(b)) {
                try {
                    b = String.valueOf(this.a.getMethod("getOAID", Context.class).invoke(this.a.newInstance(), context));
                } catch (Throwable unused) {
                    b = null;
                }
            }
            return b;
        }

        @Override // com.getui.gtc.dim.c.d.a
        public final boolean c(Context context) {
            return true;
        }
    }

    public static class p extends b {
        public p() {
            super("com.zui.deviceidservice", "com.zui.deviceidservice.DeviceidService", null, a.AbstractBinderC0034a.a);
        }

        @Override // com.getui.gtc.dim.c.d.b, com.getui.gtc.dim.c.d.a
        public final /* bridge */ /* synthetic */ boolean a(Context context) {
            return super.a(context);
        }

        @Override // com.getui.gtc.dim.c.d.b, com.getui.gtc.dim.c.d.a
        public final /* bridge */ /* synthetic */ String b(Context context) {
            return super.b(context);
        }

        @Override // com.getui.gtc.dim.c.d.b, com.getui.gtc.dim.c.d.a
        public final /* bridge */ /* synthetic */ boolean c(Context context) {
            return super.c(context);
        }
    }

    static {
        byte b2;
        a pVar;
        String upperCase = Build.MANUFACTURER.toUpperCase();
        d = upperCase;
        upperCase.hashCode();
        b2 = 0;
        switch (upperCase) {
            case "LENOVO":
            case "ZUI":
            case "ZUK":
            case "MOTOLORA":
                pVar = new p();
                break;
            case "REALME":
            case "ONEPLUS":
            case "OPPO":
                pVar = new l();
                break;
            case "SAMSUNG":
                pVar = new m();
                break;
            case "XIAOMI":
            case "BLACKSHARK":
            case "REDMI":
                pVar = new o();
                break;
            case "ASUS":
                pVar = new f();
                break;
            case "IQOO":
            case "VIVO":
                pVar = new n();
                break;
            case "HONOR":
                pVar = new i();
                break;
            case "MEIZU":
                pVar = new j();
                break;
            case "NUBIA":
                pVar = new k(b2);
                break;
            case "COOLPAD":
                pVar = new g();
                break;
            case "HUA_WEI":
            case "HUAWEI":
                pVar = new h();
                break;
            default:
                pVar = null;
                break;
        }
        a = pVar;
    }

    public static d a() {
        if (e == null) {
            synchronized (d.class) {
                if (e == null) {
                    e = new d();
                }
            }
        }
        return e;
    }

    static boolean b() {
        a aVar;
        try {
            Context context = b;
            if (context == null || (aVar = a) == null) {
                return false;
            }
            return aVar.a(context);
        } catch (Throwable unused) {
            return false;
        }
    }

    static String c() {
        a aVar;
        try {
            Context context = b;
            if (context != null && (aVar = a) != null && f499c) {
                return aVar.b(context);
            }
            return null;
        } catch (Throwable unused) {
            return null;
        }
    }
}
