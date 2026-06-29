package com.unicom.online.account.kernel;

import android.content.Context;
import android.content.pm.PackageInfo;
import android.net.ConnectivityManager;
import android.net.NetworkInfo;
import android.os.Build;
import android.telephony.TelephonyManager;
import android.text.TextUtils;
import com.taobao.weex.el.parse.Operators;
import com.taobao.weex.performance.WXInstanceApm;
import java.lang.reflect.Method;
import java.net.Inet4Address;
import java.net.Inet6Address;
import java.net.InetAddress;
import java.net.NetworkInterface;
import java.net.SocketException;
import java.net.UnknownHostException;
import java.nio.charset.Charset;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.util.ArrayList;
import java.util.Enumeration;
import java.util.HashSet;
import java.util.List;
import org.bouncycastle.crypto.digests.SM3Digest;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes2.dex */
public final class ai {
    private static final char[] a = {'0', '1', '2', '3', '4', '5', '6', '7', '8', '9', 'a', 'b', 'c', 'd', 'e', 'f'};
    private static int b = 1;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static int f559c = 0;

    public static String a() {
        return ah.c();
    }

    public static String a(int i) {
        return ag.a(i);
    }

    public static String a(Context context) {
        return ((TelephonyManager) context.getSystemService("phone")).getSimOperator();
    }

    public static String a(Context context, String str) {
        try {
            return b(b(context, str));
        } catch (Exception unused) {
            ag.b();
            return "";
        }
    }

    public static String a(Context context, String str, String str2) {
        try {
            return a(b(context, str), str2.toLowerCase());
        } catch (Exception unused) {
            ag.b();
            return "";
        }
    }

    public static String a(String str) {
        try {
            MessageDigest messageDigest = MessageDigest.getInstance(new String(n.b("U0hBMjU2")));
            messageDigest.update(str.getBytes());
            byte[] bArrDigest = messageDigest.digest();
            StringBuffer stringBuffer = new StringBuffer("");
            for (int i = 0; i < bArrDigest.length; i++) {
                int i2 = bArrDigest[i];
                if (i2 < 0) {
                    i2 += 256;
                }
                if (i2 < 16) {
                    stringBuffer.append(WXInstanceApm.VALUE_ERROR_CODE_DEFAULT);
                }
                stringBuffer.append(Integer.toHexString(i2));
            }
            return stringBuffer.toString();
        } catch (NoSuchAlgorithmException unused) {
            ag.b();
            return "";
        }
    }

    public static String a(String str, String str2, String str3) {
        return m.b(str, str2, str3);
    }

    private static String a(List<String> list) throws JSONException {
        StringBuffer stringBufferAppend;
        JSONObject jSONObject = new JSONObject();
        StringBuffer stringBuffer = new StringBuffer();
        StringBuffer stringBuffer2 = new StringBuffer();
        if (list.size() != 0) {
            for (int i = 0; i < list.size(); i++) {
                String str = list.get(i);
                String strSubstring = str.substring(0, 3);
                try {
                    byte[] address = InetAddress.getByName(str).getAddress();
                    if (str != null && str.length() != 0) {
                        if (address.length == 4) {
                            if (!strSubstring.equals("127") && !strSubstring.equals("192")) {
                                stringBufferAppend = stringBuffer.append(str);
                                stringBufferAppend.append(Operators.SUB);
                            }
                        } else if (!str.contains("%") && !"::1".equals(str)) {
                            stringBufferAppend = stringBuffer2.append(str);
                            stringBufferAppend.append(Operators.SUB);
                        }
                    }
                } catch (UnknownHostException unused) {
                    ag.b();
                    return "{\"privateIp\":\"0.0.0.0\"}";
                }
            }
            if (stringBuffer.length() != 0 && '-' == stringBuffer.charAt(stringBuffer.length() - 1)) {
                StringBuffer stringBufferDeleteCharAt = stringBuffer.deleteCharAt(stringBuffer.length() - 1);
                int iMin = Math.min(stringBuffer2.length(), 5);
                for (int i2 = 0; i2 < iMin; i2++) {
                    jSONObject.put("privateIp", stringBufferDeleteCharAt);
                }
            }
            if (stringBuffer2.length() != 0 && '-' == stringBuffer2.charAt(stringBuffer2.length() - 1)) {
                StringBuffer stringBufferDeleteCharAt2 = stringBuffer2.deleteCharAt(stringBuffer2.length() - 1);
                int iMin2 = Math.min(stringBuffer2.length(), 5);
                for (int i3 = 0; i3 < iMin2; i3++) {
                    jSONObject.put("privateIp_v6", stringBufferDeleteCharAt2);
                }
            }
            if (jSONObject.length() > 0) {
                return jSONObject.toString();
            }
        }
        return "{\"privateIp\":\"0.0.0.0\"}";
    }

    private static String a(byte[] bArr) {
        String str = "";
        for (int i = 0; i < bArr.length; i++) {
            if (i != 0) {
                str = str + ":";
            }
            String hexString = Integer.toHexString(bArr[i] & 255);
            if (hexString.length() == 1) {
                str = str + WXInstanceApm.VALUE_ERROR_CODE_DEFAULT;
            }
            str = str + hexString;
        }
        return str;
    }

    private static String a(byte[] bArr, String str) {
        try {
            return a(MessageDigest.getInstance(str).digest(bArr));
        } catch (Exception unused) {
            ag.b();
            return "";
        }
    }

    private static boolean a(ConnectivityManager connectivityManager) {
        try {
            Method declaredMethod = ConnectivityManager.class.getDeclaredMethod("getMobileDataEnabled", null);
            declaredMethod.setAccessible(true);
            return ((Boolean) declaredMethod.invoke(connectivityManager, null)).booleanValue();
        } catch (Exception unused) {
            ag.b();
            return true;
        }
    }

    public static int b(Context context) {
        int iD = d(context);
        ah.a(iD);
        return iD;
    }

    public static String b(int i) {
        int i2;
        if (2 == i) {
            try {
                return a(g());
            } catch (JSONException unused) {
                return "{\"privateIp\":\"0.0.0.0\"}";
            }
        }
        if (ah.q != null) {
            c cVar = ah.q;
            return c.a();
        }
        JSONObject jSONObject = new JSONObject();
        try {
            HashSet hashSet = new HashSet();
            HashSet hashSet2 = new HashSet();
            StringBuilder sb = new StringBuilder();
            StringBuilder sb2 = new StringBuilder();
            StringBuilder sb3 = new StringBuilder();
            Enumeration<NetworkInterface> networkInterfaces = NetworkInterface.getNetworkInterfaces();
            while (true) {
                if (!networkInterfaces.hasMoreElements()) {
                    break;
                }
                NetworkInterface networkInterfaceNextElement = networkInterfaces.nextElement();
                if (!networkInterfaceNextElement.isVirtual() && networkInterfaceNextElement.isUp()) {
                    Enumeration<InetAddress> inetAddresses = networkInterfaceNextElement.getInetAddresses();
                    while (inetAddresses.hasMoreElements()) {
                        InetAddress inetAddressNextElement = inetAddresses.nextElement();
                        if (!inetAddressNextElement.isLoopbackAddress() && !inetAddressNextElement.isLinkLocalAddress() && !inetAddressNextElement.isMulticastAddress() && !inetAddressNextElement.isAnyLocalAddress()) {
                            if (inetAddressNextElement instanceof Inet4Address) {
                                hashSet.add(inetAddressNextElement.getHostAddress());
                            }
                            if (inetAddressNextElement instanceof Inet6Address) {
                                String hostAddress = inetAddressNextElement.getHostAddress();
                                if (hostAddress.contains("%")) {
                                    hostAddress = hostAddress.substring(0, hostAddress.indexOf("%"));
                                }
                                hashSet2.add(hostAddress);
                            }
                        }
                    }
                }
            }
            if (hashSet.size() > 0) {
                Object[] array = hashSet.toArray();
                int iMin = Math.min(array.length, 5);
                for (int i3 = 0; i3 < iMin; i3++) {
                    sb.append((String) array[i3]);
                    if (i3 < iMin - 1) {
                        sb.append(Operators.SUB);
                    }
                }
                sb3.append("&private_ip=".concat(String.valueOf(sb)));
                jSONObject.put("privateIp", sb.toString());
            }
            if (hashSet2.size() > 0) {
                Object[] array2 = hashSet2.toArray();
                int iMin2 = Math.min(array2.length, 5);
                for (i2 = 0; i2 < iMin2; i2++) {
                    sb2.append((String) array2[i2]);
                    if (i2 < iMin2 - 1) {
                        sb2.append(Operators.SUB);
                    }
                }
                sb3.append("&private_ip_v6=".concat(String.valueOf(sb2)));
                jSONObject.put("privateIp_v6", sb2.toString());
            }
            return 1 == i ? sb.length() != 0 ? jSONObject.toString() : "{\"privateIp\":\"0.0.0.0\"}" : sb3.toString();
        } catch (Exception unused2) {
            return "{\"privateIp\":\"0.0.0.0\"}";
        }
    }

    public static String b(String str) {
        try {
            MessageDigest messageDigest = MessageDigest.getInstance(new String(n.b("TUQ1")));
            messageDigest.update(str.getBytes());
            byte[] bArrDigest = messageDigest.digest();
            StringBuffer stringBuffer = new StringBuffer("");
            for (int i = 0; i < bArrDigest.length; i++) {
                int i2 = bArrDigest[i];
                if (i2 < 0) {
                    i2 += 256;
                }
                if (i2 < 16) {
                    stringBuffer.append(WXInstanceApm.VALUE_ERROR_CODE_DEFAULT);
                }
                stringBuffer.append(Integer.toHexString(i2));
            }
            return stringBuffer.toString();
        } catch (NoSuchAlgorithmException unused) {
            ag.b();
            return "";
        }
    }

    public static String b(String str, String str2, String str3) {
        return m.a(str, str2, str3);
    }

    private static String b(byte[] bArr) {
        try {
            SM3Digest sM3Digest = new SM3Digest();
            sM3Digest.update(bArr, 0, bArr.length);
            byte[] bArr2 = new byte[sM3Digest.getDigestSize()];
            sM3Digest.doFinal(bArr2, 0);
            return a(bArr2);
        } catch (Exception unused) {
            ag.b();
            return "";
        }
    }

    public static void b() {
        ag.a();
    }

    private static byte[] b(Context context, String str) {
        try {
            PackageInfo packageInfo = context.getPackageManager().getPackageInfo(context.getPackageName(), 64);
            if (packageInfo.packageName.equals(str)) {
                return packageInfo.signatures[0].toByteArray();
            }
            return null;
        } catch (Exception unused) {
            ag.b();
            return null;
        }
    }

    public static int c() {
        f559c = 0;
        b = 0;
        return 0;
    }

    public static String c(Context context) {
        try {
            return (String) context.getPackageManager().getApplicationLabel(context.getPackageManager().getApplicationInfo(context.getPackageName(), 0));
        } catch (Exception unused) {
            return "";
        }
    }

    public static String c(String str) {
        SM3Digest sM3Digest = new SM3Digest();
        byte[] bytes = str.getBytes(Charset.forName("UTF-8"));
        sM3Digest.update(bytes, 0, bytes.length);
        byte[] bArr = new byte[sM3Digest.getDigestSize()];
        sM3Digest.doFinal(bArr, 0);
        return s.a(bArr);
    }

    public static int d() {
        return b;
    }

    private static int d(Context context) {
        ConnectivityManager connectivityManager;
        NetworkInfo activeNetworkInfo;
        try {
            connectivityManager = (ConnectivityManager) context.getApplicationContext().getSystemService("connectivity");
            ag.b("android Build.VERSION:" + Build.VERSION.SDK_INT);
            activeNetworkInfo = connectivityManager.getActiveNetworkInfo();
        } catch (Exception unused) {
            ag.b();
        }
        if (activeNetworkInfo != null && activeNetworkInfo.isAvailable()) {
            if (activeNetworkInfo.getType() == 1) {
                if (a(connectivityManager)) {
                    ag.b("Data and WIFI");
                    return 1;
                }
                ag.b("Only WIFI");
                return 2;
            }
            if (activeNetworkInfo.getType() == 0) {
                ag.b("Only Data");
                String extraInfo = activeNetworkInfo.getExtraInfo();
                if (TextUtils.isEmpty(extraInfo)) {
                    return 0;
                }
                ah.d(extraInfo);
                ah.a(ah.e(extraInfo));
                return 0;
            }
            return -1;
        }
        return -1;
    }

    public static int d(String str) {
        try {
            byte[] address = InetAddress.getByName(str).getAddress();
            return (address[0] & 255) | ((address[3] & 255) << 24) | ((address[2] & 255) << 16) | ((address[1] & 255) << 8);
        } catch (UnknownHostException unused) {
            return -1;
        }
    }

    public static int e() {
        return f559c;
    }

    public static void e(String str) {
        ag.a(0, str);
    }

    public static int f() {
        int i = f559c;
        if (i < 0 || i > b) {
            return b;
        }
        int i2 = i + 1;
        f559c = i2;
        return i2;
    }

    private static List<String> g() {
        Enumeration<InetAddress> inetAddresses;
        ArrayList arrayList = new ArrayList();
        try {
            Enumeration<NetworkInterface> networkInterfaces = NetworkInterface.getNetworkInterfaces();
            if (networkInterfaces != null) {
                while (networkInterfaces.hasMoreElements()) {
                    NetworkInterface networkInterfaceNextElement = networkInterfaces.nextElement();
                    if (!networkInterfaceNextElement.isVirtual() && networkInterfaceNextElement.isUp() && (inetAddresses = networkInterfaceNextElement.getInetAddresses()) != null) {
                        while (inetAddresses.hasMoreElements()) {
                            InetAddress inetAddressNextElement = inetAddresses.nextElement();
                            if (!inetAddressNextElement.isLoopbackAddress() && !inetAddressNextElement.isLinkLocalAddress() && !inetAddressNextElement.isMulticastAddress() && !inetAddressNextElement.isAnyLocalAddress() && inetAddressNextElement != null && ((inetAddressNextElement instanceof Inet4Address) || (inetAddressNextElement instanceof Inet6Address))) {
                                arrayList.add(inetAddressNextElement.getHostAddress());
                            }
                        }
                    }
                }
            }
            return arrayList;
        } catch (SocketException unused) {
            ag.b();
            return arrayList;
        }
    }
}
