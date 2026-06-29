package com.getui.gtc.dim.c;

import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.ServiceConnection;
import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;
import android.content.pm.ResolveInfo;
import android.location.Location;
import android.location.LocationManager;
import android.net.ConnectivityManager;
import android.net.NetworkInfo;
import android.net.wifi.ScanResult;
import android.net.wifi.WifiInfo;
import android.net.wifi.WifiManager;
import android.os.Build;
import android.os.IBinder;
import android.os.IInterface;
import android.os.Looper;
import android.os.Parcel;
import android.os.RemoteException;
import android.provider.Settings;
import android.telephony.CellLocation;
import android.telephony.NeighboringCellInfo;
import android.telephony.TelephonyManager;
import android.telephony.cdma.CdmaCellLocation;
import android.telephony.gsm.GsmCellLocation;
import android.text.TextUtils;
import android.util.Base64;
import com.getui.gtc.base.util.CommonUtil;
import com.hjq.permissions.Permission;
import com.taobao.weex.el.parse.Operators;
import com.tencent.map.geolocation.TencentLocation;
import java.io.BufferedReader;
import java.io.File;
import java.io.FilenameFilter;
import java.io.IOException;
import java.io.InputStreamReader;
import java.lang.reflect.Field;
import java.net.Inet4Address;
import java.net.Inet6Address;
import java.net.InetAddress;
import java.net.InterfaceAddress;
import java.net.NetworkInterface;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Enumeration;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.concurrent.LinkedBlockingQueue;
import java.util.concurrent.TimeUnit;
import java.util.regex.Pattern;

/* JADX INFO: loaded from: classes2.dex */
public final class a {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final Map<String, String> f498c = new HashMap<String, String>() { // from class: com.getui.gtc.dim.c.a.1
        {
            put("huawei", com.alipay.sdk.m.d.a.a);
            put("honor", "ro.build.version.magic#ro.build.version.emui");
            put("xiaomi", "ro.build.version.incremental");
            put("redmi", "ro.build.version.incremental");
            put("blackshark", "ro.build.version.incremental");
            put("samsang", "ro.build.version.incremental");
            put("vivo", "ro.vivo.os.version");
            put("oppo", "ro.build.version.opporom#ro.build.version.oplusrom");
            put("meizu", "ro.build.display.id");
            put("lenovo", "ro.build.version.incremental");
            put("smartisan", "ro.modversion");
            put("htc", "ro.build.sense.version");
            put("oneplus", "ro.rom.version");
            put("yunos", "ro.cta.yunos.version");
            put("360", "ro.build.uiversion");
            put("nubia", "ro.build.rom.internal.id");
        }
    };
    public static final Map<String, String> a = new HashMap();
    private static final Map<String, String> d = new HashMap<String, String>() { // from class: com.getui.gtc.dim.c.a.2
        {
            put("huawei", "com.android.permission.GET_INSTALLED_APP");
            put("honor", Permission.GET_INSTALLED_APPS);
        }
    };
    public static final Map<String, String> b = new HashMap();

    /* JADX INFO: renamed from: com.getui.gtc.dim.c.a$a, reason: collision with other inner class name */
    class ServiceConnectionC0065a implements ServiceConnection {
        boolean a = false;
        final LinkedBlockingQueue<IBinder> b = new LinkedBlockingQueue<>(1);

        ServiceConnectionC0065a() {
        }

        @Override // android.content.ServiceConnection
        public final void onServiceConnected(ComponentName componentName, IBinder iBinder) {
            try {
                this.b.put(iBinder);
            } catch (Throwable th) {
                com.getui.gtc.dim.e.b.a(th);
            }
        }

        @Override // android.content.ServiceConnection
        public final void onServiceDisconnected(ComponentName componentName) {
        }
    }

    class b implements IInterface {
        private final IBinder a;

        public b(IBinder iBinder) {
            this.a = iBinder;
        }

        public final String a() throws RemoteException {
            Parcel parcelObtain = Parcel.obtain();
            Parcel parcelObtain2 = Parcel.obtain();
            try {
                try {
                    parcelObtain.writeInterfaceToken("com.google.android.gms.ads.identifier.internal.IAdvertisingIdService");
                    this.a.transact(1, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                    return parcelObtain2.readString();
                } catch (Exception e) {
                    com.getui.gtc.dim.e.b.a(e);
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                    return null;
                }
            } finally {
                parcelObtain2.recycle();
                parcelObtain.recycle();
            }
        }

        @Override // android.os.IInterface
        public final IBinder asBinder() {
            return this.a;
        }
    }

    public static Location a(Context context, String str) {
        try {
            com.getui.gtc.dim.e.c.a(context, TencentLocation.NETWORK_PROVIDER.equals(str) ? Permission.ACCESS_COARSE_LOCATION : Permission.ACCESS_FINE_LOCATION, true);
            return ((LocationManager) context.getSystemService("location")).getLastKnownLocation(str);
        } catch (Throwable th) {
            com.getui.gtc.dim.e.b.a(th);
            return null;
        }
    }

    public static String a() {
        Process processA;
        BufferedReader bufferedReader = null;
        try {
            StringBuilder sb = new StringBuilder();
            processA = com.getui.gtc.dim.e.c.a(new String(Base64.decode("aXAgYWRkcg==", 0)));
            try {
                BufferedReader bufferedReader2 = new BufferedReader(new InputStreamReader(processA.getInputStream()));
                while (true) {
                    try {
                        String line = bufferedReader2.readLine();
                        if (line == null) {
                            break;
                        }
                        if (Pattern.matches("^\\d+: ((wlan\\d+)|(eth\\d+)): .*", line)) {
                            String strSubstring = line.substring(line.indexOf(": ") + 2);
                            sb.append(sb.length() == 0 ? "" : ",");
                            sb.append(strSubstring.substring(0, strSubstring.indexOf(": ")));
                            sb.append("#");
                            String line2 = bufferedReader2.readLine();
                            if (line2 != null) {
                                sb.append(line2.substring(line2.indexOf("link/ether ") + 11, line2.indexOf(" brd")));
                            }
                        }
                    } catch (Throwable th) {
                        th = th;
                        bufferedReader = bufferedReader2;
                        try {
                            com.getui.gtc.dim.e.b.a(th);
                            if (bufferedReader != null) {
                                try {
                                    bufferedReader.close();
                                } catch (Throwable unused) {
                                }
                            }
                            if (processA != null) {
                                try {
                                    processA.destroy();
                                } catch (Throwable unused2) {
                                }
                            }
                            return "";
                        } finally {
                        }
                    }
                }
                String string = sb.toString();
                try {
                    bufferedReader2.close();
                } catch (Throwable unused3) {
                }
                if (processA != null) {
                    try {
                        processA.destroy();
                    } catch (Throwable unused4) {
                    }
                }
                return string;
            } catch (Throwable th2) {
                th = th2;
            }
        } catch (Throwable th3) {
            th = th3;
            processA = null;
        }
    }

    public static String a(int i, Context context) {
        String deviceId;
        try {
            if (Build.VERSION.SDK_INT >= 29) {
                throw new RuntimeException("can not get imei above 29");
            }
            if ("vivo".equalsIgnoreCase(b()) && Build.VERSION.SDK_INT < 26) {
                throw new RuntimeException("do not get imei from vivo below 29");
            }
            if (Build.VERSION.SDK_INT < 23) {
                return "";
            }
            com.getui.gtc.dim.e.c.a(context, Permission.READ_PHONE_STATE, true);
            TelephonyManager telephonyManager = (TelephonyManager) context.getSystemService("phone");
            return (telephonyManager == null || i < 0 || (deviceId = telephonyManager.getDeviceId(i)) == null) ? "" : deviceId;
        } catch (Throwable th) {
            com.getui.gtc.dim.e.b.a(th);
            return "";
        }
    }

    public static String a(Context context) {
        try {
            if (Build.VERSION.SDK_INT >= 29) {
                throw new RuntimeException("can not get imei above 29");
            }
            com.getui.gtc.dim.e.c.a(context, Permission.READ_PHONE_STATE, true);
            String deviceId = ((TelephonyManager) context.getSystemService("phone")).getDeviceId();
            return !TextUtils.isEmpty(deviceId) ? deviceId : "";
        } catch (Throwable th) {
            com.getui.gtc.dim.e.b.a(th);
            return "";
        }
    }

    public static String a(Context context, boolean z) {
        try {
            if (Looper.myLooper() == Looper.getMainLooper()) {
                throw new RuntimeException("can not get oaid at main thread");
            }
            d.a();
            if (d.a != null && context != null) {
                d.b = context.getApplicationContext();
                if (d.b()) {
                    d.f499c = d.a.c(d.b);
                }
            }
            String strC = d.f499c ? d.c() : null;
            if (!"HONOR".equals(d.d)) {
                return strC;
            }
            String strB = b(context, z);
            if (strB == null) {
                strB = "";
            }
            return strB + '#' + strC;
        } catch (Throwable th) {
            com.getui.gtc.dim.e.b.a(th);
            return "";
        }
    }

    public static String b() {
        try {
            return Build.BRAND;
        } catch (Throwable th) {
            com.getui.gtc.dim.e.b.a(th);
            return "";
        }
    }

    public static String b(int i, Context context) {
        try {
            if (Build.VERSION.SDK_INT >= 29) {
                throw new RuntimeException("can not get imsi above 29");
            }
            com.getui.gtc.dim.e.c.a(context, Permission.READ_PHONE_STATE, true);
            Object objA = com.getui.gtc.dim.e.c.a(i, "getSubscriberId", context);
            return objA != null ? (String) objA : "";
        } catch (Throwable th) {
            com.getui.gtc.dim.e.b.a(th);
            return "";
        }
    }

    public static String b(Context context) {
        try {
            if (Build.VERSION.SDK_INT >= 29) {
                throw new RuntimeException("can not get imsi above 29");
            }
            com.getui.gtc.dim.e.c.a(context, Permission.READ_PHONE_STATE, true);
            String subscriberId = ((TelephonyManager) context.getSystemService("phone")).getSubscriberId();
            return !TextUtils.isEmpty(subscriberId) ? subscriberId : "";
        } catch (Throwable th) {
            com.getui.gtc.dim.e.b.a(th);
            return "";
        }
    }

    public static String b(Context context, String str) {
        try {
            com.getui.gtc.dim.e.c.a(context, "android.permission.ACCESS_WIFI_STATE", true);
            if (!com.getui.gtc.dim.e.c.c(context)) {
                return "2##";
            }
            int i = ((WifiManager) context.getApplicationContext().getSystemService("wifi")).getDhcpInfo().gateway;
            String strB = com.getui.gtc.dim.e.c.b((i & 255) + Operators.DOT_STR + ((i >> 8) & 255) + Operators.DOT_STR + ((i >> 16) & 255) + Operators.DOT_STR + ((i >> 24) & 255));
            return "1#" + str.replace("\"", "") + "#" + strB;
        } catch (Throwable th) {
            com.getui.gtc.dim.e.b.a(th);
            return "";
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:10:0x001a A[Catch: all -> 0x0035, TryCatch #0 {all -> 0x0035, blocks: (B:4:0x0004, B:6:0x000a, B:8:0x0010, B:10:0x001a, B:12:0x0025, B:14:0x002d, B:15:0x0034), top: B:19:0x0004 }] */
    /* JADX WARN: Removed duplicated region for block: B:14:0x002d A[Catch: all -> 0x0035, TryCatch #0 {all -> 0x0035, blocks: (B:4:0x0004, B:6:0x000a, B:8:0x0010, B:10:0x001a, B:12:0x0025, B:14:0x002d, B:15:0x0034), top: B:19:0x0004 }] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private static java.lang.String b(android.content.Context r2, boolean r3) {
        /*
            java.lang.String r0 = ""
            if (r3 != 0) goto L10
            boolean r3 = com.getui.gtc.dim.c.d.i.c()     // Catch: java.lang.Throwable -> L35
            if (r3 == 0) goto L10
            java.lang.String r2 = "support honor oaid"
            com.getui.gtc.dim.e.b.a(r2)     // Catch: java.lang.Throwable -> L35
            return r0
        L10:
            android.os.Looper r3 = android.os.Looper.myLooper()     // Catch: java.lang.Throwable -> L35
            android.os.Looper r1 = android.os.Looper.getMainLooper()     // Catch: java.lang.Throwable -> L35
            if (r3 == r1) goto L2d
            com.getui.gtc.dim.c.d$h r3 = new com.getui.gtc.dim.c.d$h     // Catch: java.lang.Throwable -> L35
            r3.<init>()     // Catch: java.lang.Throwable -> L35
            boolean r1 = r3.a(r2)     // Catch: java.lang.Throwable -> L35
            if (r1 == 0) goto L39
            r3.c(r2)     // Catch: java.lang.Throwable -> L35
            java.lang.String r2 = r3.b(r2)     // Catch: java.lang.Throwable -> L35
            return r2
        L2d:
            java.lang.RuntimeException r2 = new java.lang.RuntimeException     // Catch: java.lang.Throwable -> L35
            java.lang.String r3 = "can not get oaid at main thread"
            r2.<init>(r3)     // Catch: java.lang.Throwable -> L35
            throw r2     // Catch: java.lang.Throwable -> L35
        L35:
            r2 = move-exception
            com.getui.gtc.dim.e.b.a(r2)
        L39:
            return r0
        */
        throw new UnsupportedOperationException("Method not decompiled: com.getui.gtc.dim.c.a.b(android.content.Context, boolean):java.lang.String");
    }

    /* JADX WARN: Removed duplicated region for block: B:22:0x005d  */
    /* JADX WARN: Removed duplicated region for block: B:44:? A[RETURN, SYNTHETIC] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static int c(int r9, android.content.Context r10) {
        /*
            java.lang.String r0 = "_id"
            r1 = 0
            r2 = -1
            java.lang.String r3 = "android.permission.READ_PHONE_STATE"
            r4 = 1
            com.getui.gtc.dim.e.c.a(r10, r3, r4)     // Catch: java.lang.Throwable -> L61
            int r3 = android.os.Build.VERSION.SDK_INT     // Catch: java.lang.Throwable -> L2a
            r4 = 22
            if (r3 < r4) goto L1d
            android.telephony.SubscriptionManager r3 = com.g.gysdk.a.z$$ExternalSyntheticApiModelOutline0.m(r10)     // Catch: java.lang.Throwable -> L2a
            android.telephony.SubscriptionInfo r3 = com.g.gysdk.a.z$$ExternalSyntheticApiModelOutline0.m(r3, r9)     // Catch: java.lang.Throwable -> L2a
            int r3 = com.g.gysdk.a.z$$ExternalSyntheticApiModelOutline0.m(r3)     // Catch: java.lang.Throwable -> L2a
            goto L1e
        L1d:
            r3 = -1
        L1e:
            if (r3 == r2) goto L21
            goto L5b
        L21:
            java.lang.RuntimeException r2 = new java.lang.RuntimeException     // Catch: java.lang.Throwable -> L29
            java.lang.String r4 = "invalid subId"
            r2.<init>(r4)     // Catch: java.lang.Throwable -> L29
            throw r2     // Catch: java.lang.Throwable -> L29
        L29:
            r2 = r3
        L2a:
            android.content.ContentResolver r3 = r10.getContentResolver()     // Catch: java.lang.Throwable -> L61
            java.lang.String r10 = "content://telephony/siminfo"
            android.net.Uri r4 = android.net.Uri.parse(r10)     // Catch: java.lang.Throwable -> L61
            java.lang.String r10 = "sim_id"
            java.lang.String[] r5 = new java.lang.String[]{r0, r10}     // Catch: java.lang.Throwable -> L61
            java.lang.String r6 = "sim_id = ?"
            java.lang.String r9 = java.lang.String.valueOf(r9)     // Catch: java.lang.Throwable -> L61
            java.lang.String[] r7 = new java.lang.String[]{r9}     // Catch: java.lang.Throwable -> L61
            r8 = 0
            android.database.Cursor r1 = r3.query(r4, r5, r6, r7, r8)     // Catch: java.lang.Throwable -> L61
            if (r1 == 0) goto L5a
            boolean r9 = r1.moveToFirst()     // Catch: java.lang.Throwable -> L61
            if (r9 == 0) goto L5a
            int r9 = r1.getColumnIndex(r0)     // Catch: java.lang.Throwable -> L61
            int r3 = r1.getInt(r9)     // Catch: java.lang.Throwable -> L61
            goto L5b
        L5a:
            r3 = r2
        L5b:
            if (r1 == 0) goto L6c
            r1.close()
            goto L6c
        L61:
            r0 = move-exception
            r9 = r0
            com.getui.gtc.dim.e.b.a(r9)     // Catch: java.lang.Throwable -> L6d
            if (r1 == 0) goto L6b
            r1.close()
        L6b:
            r3 = r2
        L6c:
            return r3
        L6d:
            r0 = move-exception
            r9 = r0
            if (r1 == 0) goto L74
            r1.close()
        L74:
            throw r9
        */
        throw new UnsupportedOperationException("Method not decompiled: com.getui.gtc.dim.c.a.c(int, android.content.Context):int");
    }

    public static String c() {
        try {
            return Build.MODEL;
        } catch (Throwable th) {
            com.getui.gtc.dim.e.b.a(th);
            return "";
        }
    }

    public static String c(Context context) {
        Throwable th;
        String simSerialNumber;
        try {
            com.getui.gtc.dim.e.c.a(context, Permission.READ_PHONE_STATE, true);
            simSerialNumber = ((TelephonyManager) context.getSystemService("phone")).getSimSerialNumber();
            if (TextUtils.isEmpty(simSerialNumber)) {
                simSerialNumber = "";
            }
            try {
                if (!TextUtils.isEmpty(simSerialNumber)) {
                    if (simSerialNumber.length() < 20) {
                        return "";
                    }
                }
                return simSerialNumber;
            } catch (Throwable th2) {
                th = th2;
                com.getui.gtc.dim.e.b.a(th);
                return simSerialNumber;
            }
        } catch (Throwable th3) {
            th = th3;
            simSerialNumber = "";
        }
    }

    public static String d() {
        String str;
        String strA = "";
        try {
            String strB = b();
            if (!TextUtils.isEmpty(strB)) {
                String lowerCase = strB.toLowerCase();
                Map<String, String> map = a;
                if (map.containsKey(lowerCase)) {
                    str = map.get(lowerCase);
                } else {
                    Map<String, String> map2 = f498c;
                    if (map2.containsKey(lowerCase)) {
                        str = map2.get(lowerCase);
                    }
                }
                strA = com.getui.gtc.dim.e.c.a(str, "");
                return strA;
            }
            String strE = e();
            if (!TextUtils.isEmpty(strE)) {
                String lowerCase2 = strE.toLowerCase();
                Map<String, String> map3 = a;
                if (map3.containsKey(lowerCase2)) {
                    str = map3.get(lowerCase2);
                } else {
                    Map<String, String> map4 = f498c;
                    if (map4.containsKey(lowerCase2)) {
                        str = map4.get(lowerCase2);
                    }
                }
                strA = com.getui.gtc.dim.e.c.a(str, "");
                return strA;
            }
        } catch (Throwable th) {
            com.getui.gtc.dim.e.b.a(th);
        }
        return strA;
    }

    public static String d(int i, Context context) {
        String str = "";
        try {
            com.getui.gtc.dim.e.c.a(context, Permission.READ_PHONE_STATE, true);
            Object objA = com.getui.gtc.dim.e.c.a(i, "getSimSerialNumber", context);
            String str2 = objA != null ? (String) objA : "";
            try {
                if (!TextUtils.isEmpty(str2)) {
                    if (str2.length() < 20) {
                        return "";
                    }
                }
                return str2;
            } catch (Throwable th) {
                str = str2;
                th = th;
                com.getui.gtc.dim.e.b.a(th);
                return str;
            }
        } catch (Throwable th2) {
            th = th2;
        }
    }

    public static String d(Context context) {
        try {
            return Settings.Secure.getString(context.getContentResolver(), "android_id");
        } catch (Throwable th) {
            com.getui.gtc.dim.e.b.a(th);
            return "";
        }
    }

    public static String e() {
        try {
            return Build.MANUFACTURER;
        } catch (Throwable th) {
            com.getui.gtc.dim.e.b.a(th);
            return "";
        }
    }

    public static String e(Context context) {
        try {
            if (CommonUtil.isMainThread()) {
                throw new RuntimeException("cannot get advertisingId from main thread");
            }
            Intent intent = new Intent("com.google.android.gms.ads.identifier.service.START");
            intent.setPackage("com.google.android.gms");
            ServiceConnectionC0065a serviceConnectionC0065a = new ServiceConnectionC0065a();
            if (!context.bindService(intent, serviceConnectionC0065a, 1)) {
                throw new IOException("Google Play connection failed");
            }
            try {
                if (serviceConnectionC0065a.a) {
                    throw new IllegalStateException();
                }
                serviceConnectionC0065a.a = true;
                return new b(serviceConnectionC0065a.b.poll(com.alipay.sdk.m.y.b.a, TimeUnit.MILLISECONDS)).a();
            } finally {
                context.unbindService(serviceConnectionC0065a);
            }
        } catch (Throwable th) {
            com.getui.gtc.dim.e.b.a(th);
            return "";
        }
    }

    public static String f() {
        try {
            return Build.VERSION.RELEASE;
        } catch (Throwable th) {
            com.getui.gtc.dim.e.b.a(th);
            return "";
        }
    }

    public static String f(Context context) {
        Object objInvoke;
        try {
            com.getui.gtc.dim.e.c.a(context, Permission.READ_PHONE_STATE, true);
            if (Build.VERSION.SDK_INT < 26) {
                Class<?> cls = Class.forName("android.os.SystemProperties");
                objInvoke = cls.getMethod("get", String.class).invoke(cls, "ro.serialno");
            } else {
                if (Build.VERSION.SDK_INT >= 29) {
                    throw new RuntimeException("can not get serialnumber above 29");
                }
                Class<?> cls2 = Class.forName("android.os.Build");
                objInvoke = cls2.getMethod("getSerial", null).invoke(cls2, null);
            }
            return (String) objInvoke;
        } catch (Throwable th) {
            com.getui.gtc.dim.e.b.a(th);
            return null;
        }
    }

    public static String g(Context context) {
        byte[] hardwareAddress;
        String string = "";
        try {
            if (Build.VERSION.SDK_INT < 23) {
                com.getui.gtc.dim.e.c.a(context, "android.permission.ACCESS_WIFI_STATE", true);
                return ((WifiManager) context.getApplicationContext().getSystemService("wifi")).getConnectionInfo().getMacAddress();
            }
            Enumeration<NetworkInterface> networkInterfaces = NetworkInterface.getNetworkInterfaces();
            while (networkInterfaces.hasMoreElements()) {
                NetworkInterface networkInterfaceNextElement = networkInterfaces.nextElement();
                if ("wlan0".equalsIgnoreCase(networkInterfaceNextElement.getName()) && (hardwareAddress = networkInterfaceNextElement.getHardwareAddress()) != null && hardwareAddress.length != 0) {
                    StringBuilder sb = new StringBuilder();
                    for (byte b2 : hardwareAddress) {
                        sb.append(String.format("%02X:", Byte.valueOf(b2)));
                    }
                    if (sb.length() > 0) {
                        sb.deleteCharAt(sb.length() - 1);
                    }
                    string = sb.toString();
                }
            }
            return string;
        } catch (Throwable th) {
            com.getui.gtc.dim.e.b.a(th);
            return "";
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:51:0x0062 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:60:0x0069 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static java.util.List<android.content.pm.PackageInfo> g() {
        /*
            r0 = 0
            int r1 = android.os.Build.VERSION.SDK_INT     // Catch: java.lang.Throwable -> L59
            r2 = 33
            if (r1 >= r2) goto L51
            java.util.ArrayList r1 = new java.util.ArrayList     // Catch: java.lang.Throwable -> L59
            r1.<init>()     // Catch: java.lang.Throwable -> L59
            java.lang.String r2 = new java.lang.String     // Catch: java.lang.Throwable -> L59
            java.lang.String r3 = "cG0gbGlzdCBwYWNrYWdlcw=="
            r4 = 0
            byte[] r3 = android.util.Base64.decode(r3, r4)     // Catch: java.lang.Throwable -> L59
            r2.<init>(r3)     // Catch: java.lang.Throwable -> L59
            java.lang.Process r2 = com.getui.gtc.dim.e.c.a(r2)     // Catch: java.lang.Throwable -> L59
            java.io.BufferedReader r3 = new java.io.BufferedReader     // Catch: java.lang.Throwable -> L4e
            java.io.InputStreamReader r5 = new java.io.InputStreamReader     // Catch: java.lang.Throwable -> L4e
            java.io.InputStream r6 = r2.getInputStream()     // Catch: java.lang.Throwable -> L4e
            r5.<init>(r6)     // Catch: java.lang.Throwable -> L4e
            r3.<init>(r5)     // Catch: java.lang.Throwable -> L4e
        L2a:
            java.lang.String r0 = r3.readLine()     // Catch: java.lang.Throwable -> L4c
            if (r0 == 0) goto L41
            java.lang.String r5 = ":"
            java.lang.String[] r0 = r0.split(r5)     // Catch: java.lang.Throwable -> L2a
            r5 = 1
            r0 = r0[r5]     // Catch: java.lang.Throwable -> L2a
            android.content.pm.PackageInfo r0 = com.getui.gtc.dim.e.d.a(r0, r4)     // Catch: java.lang.Throwable -> L2a
            r1.add(r0)     // Catch: java.lang.Throwable -> L2a
            goto L2a
        L41:
            r3.close()     // Catch: java.lang.Throwable -> L45
            goto L46
        L45:
        L46:
            if (r2 == 0) goto L4b
            r2.destroy()     // Catch: java.lang.Throwable -> L4b
        L4b:
            return r1
        L4c:
            r0 = move-exception
            goto L5d
        L4e:
            r1 = move-exception
            r3 = r0
            goto L5c
        L51:
            java.lang.RuntimeException r1 = new java.lang.RuntimeException     // Catch: java.lang.Throwable -> L59
            java.lang.String r2 = "can not get al by pm above 33"
            r1.<init>(r2)     // Catch: java.lang.Throwable -> L59
            throw r1     // Catch: java.lang.Throwable -> L59
        L59:
            r1 = move-exception
            r2 = r0
            r3 = r2
        L5c:
            r0 = r1
        L5d:
            com.getui.gtc.dim.e.b.a(r0)     // Catch: java.lang.Throwable -> L6f
            if (r3 == 0) goto L67
            r3.close()     // Catch: java.lang.Throwable -> L66
            goto L67
        L66:
        L67:
            if (r2 == 0) goto L6c
            r2.destroy()     // Catch: java.lang.Throwable -> L6c
        L6c:
            java.util.List r0 = java.util.Collections.EMPTY_LIST
            return r0
        L6f:
            r0 = move-exception
            if (r3 == 0) goto L77
            r3.close()     // Catch: java.lang.Throwable -> L76
            goto L77
        L76:
        L77:
            if (r2 == 0) goto L7c
            r2.destroy()     // Catch: java.lang.Throwable -> L7c
        L7c:
            throw r0
        */
        throw new UnsupportedOperationException("Method not decompiled: com.getui.gtc.dim.c.a.g():java.util.List");
    }

    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    public static String h(Context context) {
        try {
            String simOperator = ((TelephonyManager) context.getSystemService("phone")).getSimOperator();
            if (TextUtils.isEmpty(simOperator)) {
                return "";
            }
            int iHashCode = simOperator.hashCode();
            if (iHashCode != 49679479) {
                if (iHashCode == 49679502) {
                    return simOperator.equals("46011") ? "中国电信" : simOperator;
                }
                switch (iHashCode) {
                    case 49679470:
                        return simOperator.equals("46000") ? "中国移动" : simOperator;
                    case 49679471:
                        if (!simOperator.equals("46001")) {
                            return simOperator;
                        }
                        break;
                        break;
                    case 49679472:
                        return simOperator.equals("46002") ? "中国移动" : simOperator;
                    case 49679473:
                        return simOperator.equals("46003") ? "中国电信" : simOperator;
                    case 49679474:
                        return simOperator.equals("46004") ? "中国移动" : simOperator;
                    case 49679475:
                        return simOperator.equals("46005") ? "中国电信" : simOperator;
                    case 49679476:
                        if (!simOperator.equals("46006")) {
                            return simOperator;
                        }
                        break;
                        break;
                    case 49679477:
                        return simOperator.equals("46007") ? "中国移动" : simOperator;
                    default:
                        return simOperator;
                }
            } else if (!simOperator.equals("46009")) {
                return simOperator;
            }
            return "中国联通";
        } catch (Throwable th) {
            com.getui.gtc.dim.e.b.a(th);
            return "";
        }
    }

    public static List<PackageInfo> h() {
        try {
            if (Looper.myLooper() == Looper.getMainLooper()) {
                throw new RuntimeException("can not get al by us at main thread");
            }
            ArrayList arrayList = new ArrayList();
            for (int i = 10000; i <= 19999; i++) {
                PackageInfo packageInfoA = com.getui.gtc.dim.e.d.a(i);
                if (packageInfoA != null) {
                    arrayList.add(packageInfoA);
                }
            }
            return arrayList;
        } catch (Throwable th) {
            com.getui.gtc.dim.e.b.a(th);
            return Collections.EMPTY_LIST;
        }
    }

    @Deprecated
    public static String i() {
        return "";
    }

    public static String i(Context context) {
        try {
            com.getui.gtc.dim.e.c.a(context, "android.permission.ACCESS_NETWORK_STATE", true);
            ConnectivityManager connectivityManager = (ConnectivityManager) context.getSystemService("connectivity");
            if (connectivityManager == null) {
                throw new IllegalStateException("getSystemService: CONNECTIVITY_SERVICE failed");
            }
            NetworkInfo activeNetworkInfo = connectivityManager.getActiveNetworkInfo();
            if (activeNetworkInfo == null) {
                throw new IllegalStateException("getActiveNetworkInfo failed");
            }
            if (!activeNetworkInfo.isAvailable()) {
                throw new IllegalStateException("no available activeNetwork");
            }
            NetworkInfo networkInfo = connectivityManager.getNetworkInfo(1);
            if (networkInfo != null && networkInfo.isConnectedOrConnecting()) {
                return "WIFI";
            }
            int subtype = activeNetworkInfo.getSubtype();
            TelephonyManager telephonyManager = (TelephonyManager) context.getSystemService("phone");
            if (telephonyManager != null) {
                subtype = telephonyManager.getNetworkType();
            }
            if (subtype == 20) {
                return "5G";
            }
            switch (subtype) {
                case 1:
                case 2:
                case 4:
                case 7:
                case 11:
                    return "2G";
                case 3:
                case 5:
                case 6:
                case 8:
                case 9:
                case 10:
                case 12:
                case 14:
                case 15:
                    return "3G";
                case 13:
                    return "4G";
                default:
                    return "NULL";
            }
        } catch (Throwable th) {
            com.getui.gtc.dim.e.b.a(th);
            return "NULL";
        }
    }

    public static String j(Context context) {
        StringBuilder sb;
        int length;
        try {
            if (!com.getui.gtc.dim.e.c.a(context)) {
                throw new IllegalStateException("network not connected");
            }
            boolean zB = com.getui.gtc.dim.e.c.b(context);
            boolean zC = com.getui.gtc.dim.e.c.c(context);
            ArrayList arrayList = new ArrayList();
            ArrayList arrayList2 = new ArrayList();
            Enumeration<NetworkInterface> networkInterfaces = NetworkInterface.getNetworkInterfaces();
            while (networkInterfaces.hasMoreElements()) {
                NetworkInterface networkInterfaceNextElement = networkInterfaces.nextElement();
                if ((zB && networkInterfaceNextElement.getName().toLowerCase().contains("rmnet")) || (zC && networkInterfaceNextElement.getName().toLowerCase().contains("wlan0"))) {
                    List<InterfaceAddress> interfaceAddresses = networkInterfaceNextElement.getInterfaceAddresses();
                    ArrayList arrayList3 = new ArrayList();
                    Iterator<InterfaceAddress> it = interfaceAddresses.iterator();
                    while (it.hasNext()) {
                        InetAddress address = it.next().getAddress();
                        if (!address.isLoopbackAddress()) {
                            arrayList3.add(address.getHostAddress());
                        }
                    }
                    if (zB) {
                        arrayList.addAll(arrayList3);
                    }
                    if (zC) {
                        arrayList2.addAll(arrayList3);
                    }
                }
            }
            if (zB) {
                sb = new StringBuilder();
                Iterator it2 = arrayList.iterator();
                while (it2.hasNext()) {
                    sb.append((String) it2.next());
                    sb.append(",");
                }
                if (sb.toString().endsWith(",")) {
                    length = sb.length();
                    sb.deleteCharAt(length - 1);
                }
            } else {
                if (!zC) {
                    return "";
                }
                sb = new StringBuilder();
                Iterator it3 = arrayList2.iterator();
                while (it3.hasNext()) {
                    sb.append((String) it3.next());
                    sb.append(",");
                }
                if (sb.toString().endsWith(",")) {
                    length = sb.length();
                    sb.deleteCharAt(length - 1);
                }
            }
            return sb.toString();
        } catch (Throwable th) {
            com.getui.gtc.dim.e.b.a(th);
            return "";
        }
    }

    public static String k(Context context) {
        StringBuilder sb;
        int length;
        try {
            if (!com.getui.gtc.dim.e.c.a(context)) {
                throw new IllegalStateException("network not connected");
            }
            boolean zB = com.getui.gtc.dim.e.c.b(context);
            boolean zC = com.getui.gtc.dim.e.c.c(context);
            ArrayList arrayList = new ArrayList();
            ArrayList arrayList2 = new ArrayList();
            Enumeration<NetworkInterface> networkInterfaces = NetworkInterface.getNetworkInterfaces();
            while (networkInterfaces.hasMoreElements()) {
                NetworkInterface networkInterfaceNextElement = networkInterfaces.nextElement();
                String lowerCase = networkInterfaceNextElement.getName().toLowerCase();
                if ((zB && (lowerCase.contains("rmnet") || lowerCase.contains("ccmni"))) || (zC && lowerCase.contains("wlan0"))) {
                    List<InterfaceAddress> interfaceAddresses = networkInterfaceNextElement.getInterfaceAddresses();
                    ArrayList arrayList3 = new ArrayList();
                    Iterator<InterfaceAddress> it = interfaceAddresses.iterator();
                    boolean z = false;
                    while (it.hasNext()) {
                        InetAddress address = it.next().getAddress();
                        if (!address.isLoopbackAddress()) {
                            if (address instanceof Inet6Address) {
                                arrayList3.add(address.getHostAddress());
                            } else if (address instanceof Inet4Address) {
                                z = true;
                            }
                        }
                    }
                    if (z) {
                        if (zB) {
                            arrayList.addAll(arrayList3);
                        }
                        if (zC) {
                            arrayList2.addAll(arrayList3);
                        }
                    }
                }
            }
            if (zB) {
                sb = new StringBuilder();
                Iterator it2 = arrayList.iterator();
                while (it2.hasNext()) {
                    sb.append((String) it2.next());
                    sb.append(",");
                }
                if (sb.toString().endsWith(",")) {
                    length = sb.length();
                    sb.deleteCharAt(length - 1);
                }
            } else {
                if (!zC) {
                    return "";
                }
                sb = new StringBuilder();
                Iterator it3 = arrayList2.iterator();
                while (it3.hasNext()) {
                    sb.append((String) it3.next());
                    sb.append(",");
                }
                if (sb.toString().endsWith(",")) {
                    length = sb.length();
                    sb.deleteCharAt(length - 1);
                }
            }
            return sb.toString();
        } catch (Throwable th) {
            com.getui.gtc.dim.e.b.a(th);
            return "";
        }
    }

    public static WifiInfo l(Context context) {
        try {
            com.getui.gtc.dim.e.c.a(context, "android.permission.ACCESS_WIFI_STATE", true);
            WifiInfo connectionInfo = ((WifiManager) context.getApplicationContext().getSystemService("wifi")).getConnectionInfo();
            if (connectionInfo != null) {
                try {
                    Field declaredField = WifiInfo.class.getDeclaredField("mIpAddress");
                    declaredField.setAccessible(true);
                    declaredField.set(connectionInfo, null);
                    return connectionInfo;
                } catch (Throwable th) {
                    com.getui.gtc.dim.e.b.a(th);
                    return connectionInfo;
                }
            }
            return connectionInfo;
        } catch (Throwable th2) {
            com.getui.gtc.dim.e.b.a(th2);
            return null;
        }
    }

    public static List<ScanResult> m(Context context) {
        try {
            if (CommonUtil.isMainThread()) {
                throw new IllegalStateException("cannot get wifi list from the main thread");
            }
            com.getui.gtc.dim.e.c.a(context, Permission.ACCESS_FINE_LOCATION, true);
            List<ScanResult> scanResults = ((WifiManager) context.getApplicationContext().getSystemService("wifi")).getScanResults();
            if (scanResults == null || scanResults.size() <= 0) {
                return null;
            }
            return scanResults;
        } catch (Throwable th) {
            com.getui.gtc.dim.e.b.a(th);
            return null;
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r10v6, types: [java.lang.StringBuilder] */
    /* JADX WARN: Type inference failed for: r8v0 */
    /* JADX WARN: Type inference failed for: r8v1, types: [int] */
    /* JADX WARN: Type inference failed for: r8v14 */
    /* JADX WARN: Type inference failed for: r8v15 */
    /* JADX WARN: Type inference failed for: r8v16 */
    /* JADX WARN: Type inference failed for: r8v17 */
    /* JADX WARN: Type inference failed for: r8v18 */
    /* JADX WARN: Type inference failed for: r8v4 */
    /* JADX WARN: Type inference failed for: r8v7 */
    public static String n(Context context) {
        int systemId;
        int i;
        int baseStationId;
        ?? r8;
        boolean z;
        ?? r82;
        try {
            if (Build.VERSION.SDK_INT >= 29) {
                com.getui.gtc.dim.e.c.a(context, Permission.ACCESS_FINE_LOCATION, true);
            } else if (!com.getui.gtc.dim.e.c.a(context, Permission.ACCESS_COARSE_LOCATION) && !com.getui.gtc.dim.e.c.a(context, Permission.ACCESS_FINE_LOCATION)) {
                throw new IllegalStateException("permission coarse/fine location not granted");
            }
            TelephonyManager telephonyManager = (TelephonyManager) context.getSystemService("phone");
            List list = null;
            if (telephonyManager.getSimState() == 5) {
                String networkOperator = telephonyManager.getNetworkOperator();
                if (networkOperator == null || networkOperator.length() < 3) {
                    systemId = 0;
                    i = 0;
                } else {
                    i = Integer.parseInt(networkOperator.substring(0, 3));
                    systemId = Integer.parseInt(networkOperator.substring(3));
                }
                try {
                    CellLocation cellLocation = telephonyManager.getCellLocation();
                    z = cellLocation instanceof GsmCellLocation;
                    try {
                        if (z) {
                            int lac = ((GsmCellLocation) cellLocation).getLac();
                            baseStationId = ((GsmCellLocation) cellLocation).getCid();
                            r82 = lac;
                        } else if (cellLocation instanceof CdmaCellLocation) {
                            int networkId = ((CdmaCellLocation) cellLocation).getNetworkId();
                            if (systemId == 0) {
                                systemId = ((CdmaCellLocation) cellLocation).getSystemId();
                            }
                            baseStationId = ((CdmaCellLocation) cellLocation).getBaseStationId();
                            r82 = networkId;
                        } else {
                            baseStationId = 0;
                            r82 = 0;
                        }
                    } catch (Throwable th) {
                        th = th;
                        com.getui.gtc.dim.e.b.a(th);
                        baseStationId = 0;
                        r82 = z;
                    }
                } catch (Throwable th2) {
                    th = th2;
                    z = false;
                }
                if (Build.VERSION.SDK_INT >= 29) {
                    r8 = r82;
                } else {
                    list = (List) telephonyManager.getClass().getMethod("getNeighboringCellInfo", null).invoke(telephonyManager, null);
                    r8 = r82;
                }
            } else {
                systemId = 0;
                i = 0;
                baseStationId = 0;
                r8 = 0;
            }
            ?? sb = new StringBuilder();
            sb.append(i);
            sb.append("|");
            sb.append(systemId);
            sb.append("|");
            sb.append(r8);
            sb.append("|");
            sb.append(baseStationId);
            sb.append("|");
            for (int i2 = 0; list != null && i2 < list.size(); i2++) {
                sb.append(((NeighboringCellInfo) list.get(i2)).getCid());
                if (i2 < list.size() - 1) {
                    sb.append(",");
                }
            }
            return sb.toString();
        } catch (Throwable th3) {
            com.getui.gtc.dim.e.b.a(th3);
            return "0|0|0|0|";
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:56:0x017a A[Catch: all -> 0x01bd, TryCatch #3 {all -> 0x01bd, blocks: (B:54:0x0174, B:56:0x017a, B:57:0x017f, B:52:0x016a, B:58:0x01a3, B:60:0x01ab, B:64:0x01b3, B:65:0x01bc), top: B:78:0x0022 }] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static java.lang.String o(android.content.Context r18) {
        /*
            Method dump skipped, instruction units count: 454
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.getui.gtc.dim.c.a.o(android.content.Context):java.lang.String");
    }

    public static List<PackageInfo> p(Context context) {
        try {
            ArrayList arrayList = new ArrayList();
            Intent intent = new Intent();
            intent.setAction("android.intent.action.MAIN");
            intent.addCategory("android.intent.category.LAUNCHER");
            List<ResolveInfo> listQueryIntentActivities = context.getPackageManager().queryIntentActivities(intent, 0);
            if (listQueryIntentActivities.size() > 0) {
                Iterator<ResolveInfo> it = listQueryIntentActivities.iterator();
                while (it.hasNext()) {
                    try {
                        arrayList.add(com.getui.gtc.dim.e.d.a(it.next().activityInfo.packageName, 0));
                    } catch (Throwable unused) {
                    }
                }
            }
            return arrayList;
        } catch (Throwable th) {
            com.getui.gtc.dim.e.b.a(th);
            return Collections.EMPTY_LIST;
        }
    }

    public static List<PackageInfo> q(Context context) {
        String str;
        try {
            String lowerCase = b().toLowerCase();
            Map<String, String> map = b;
            if (map.containsKey(lowerCase)) {
                str = map.get(lowerCase);
            } else {
                Map<String, String> map2 = d;
                if (!map2.containsKey(lowerCase)) {
                    throw new RuntimeException("not support brand: ".concat(String.valueOf(lowerCase)));
                }
                str = map2.get(lowerCase);
            }
            com.getui.gtc.dim.e.c.a(context, str, false);
            PackageManager packageManager = context.getPackageManager();
            return (List) packageManager.getClass().getDeclaredMethod(new String(Base64.decode("Z2V0SW5zdGFsbGVkUGFja2FnZXM=", 0)), Integer.TYPE).invoke(packageManager, 5);
        } catch (Throwable th) {
            com.getui.gtc.dim.e.b.a(th);
            return Collections.EMPTY_LIST;
        }
    }

    public static List<PackageInfo> r(Context context) {
        String[] list;
        File parentFile;
        try {
        } catch (Throwable th) {
            com.getui.gtc.dim.e.b.a(th);
        }
        if (Build.VERSION.SDK_INT >= 29) {
            throw new RuntimeException("can not get localDirs above 29");
        }
        File externalCacheDir = context.getExternalCacheDir();
        File parentFile2 = (externalCacheDir == null || (parentFile = externalCacheDir.getParentFile()) == null) ? null : parentFile.getParentFile();
        if (parentFile2 != null && parentFile2.isDirectory() && (list = parentFile2.list(new FilenameFilter() { // from class: com.getui.gtc.dim.c.a.3
            @Override // java.io.FilenameFilter
            public final boolean accept(File file, String str) {
                try {
                    if (file.isDirectory()) {
                        if (str.contains(Operators.DOT_STR)) {
                            return true;
                        }
                    }
                } catch (Throwable unused) {
                }
                return false;
            }
        })) != null) {
            ArrayList arrayList = new ArrayList();
            for (String str : list) {
                try {
                    arrayList.add(com.getui.gtc.dim.e.d.a(str, 0));
                } catch (Throwable unused) {
                }
            }
            return arrayList;
        }
        return Collections.EMPTY_LIST;
    }
}
