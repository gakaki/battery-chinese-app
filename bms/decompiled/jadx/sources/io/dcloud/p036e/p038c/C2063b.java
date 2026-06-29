package io.dcloud.p036e.p038c;

import android.content.Context;
import android.net.Uri;
import android.text.TextUtils;
import android.util.Base64;
import android.webkit.URLUtil;
import io.dcloud.common.DHInterface.DCI;
import io.dcloud.common.DHInterface.IApp;
import io.dcloud.common.DHInterface.IConfusionMgr;
import io.dcloud.common.adapter.util.DeviceInfo;
import io.dcloud.common.adapter.util.PlatformUtil;
import io.dcloud.common.util.FileUtil;
import io.dcloud.common.util.IOUtil;
import io.dcloud.common.util.PdrUtil;
import java.io.File;
import java.io.InputStream;
import java.util.Map;
import org.json.JSONObject;

/* JADX INFO: renamed from: io.dcloud.e.c.b */
/* JADX INFO: loaded from: classes.dex */
public class C2063b implements IConfusionMgr {

    /* JADX INFO: renamed from: a */
    private static String f5495a;

    /* JADX INFO: renamed from: b */
    private static String f5496b;

    /* JADX INFO: renamed from: c */
    private static String f5497c;

    /* JADX INFO: renamed from: d */
    private static String f5498d;

    /* JADX INFO: renamed from: e */
    private static String f5499e;

    /* JADX INFO: renamed from: f */
    private static String f5500f;

    /* JADX INFO: renamed from: g */
    private static IConfusionMgr f5501g;

    /* JADX INFO: renamed from: i */
    private DCI f5503i;

    /* JADX INFO: renamed from: h */
    private int f5502h = 3;

    /* JADX INFO: renamed from: j */
    final String f5504j = "##";

    /* JADX INFO: renamed from: k */
    private boolean f5505k = false;

    private C2063b() {
        Object objInvokeMethod = PlatformUtil.invokeMethod(decodeString(m5731b(), true, this.f5502h), "getInstance", null);
        if (objInvokeMethod == null || !(objInvokeMethod instanceof DCI)) {
            return;
        }
        this.f5503i = (DCI) objInvokeMethod;
    }

    /* JADX INFO: renamed from: a */
    private String m5728a() {
        return "amwtZ2BvbHZnLWVmYnd2cWYtYGUtYEVmYnd2cWZKbnNvKjZhM2Q4OGZhLTRiYTAtNDc5Zi05NDIyLWU1YWFiZTE1ODk3YjY3";
    }

    /* JADX INFO: renamed from: a */
    private String m5729a(String str) throws Exception {
        byte[] bytes = str.getBytes("GBK");
        for (int i = 0; i < bytes.length; i++) {
            bytes[i] = (byte) (bytes[i] ^ 8);
        }
        return new String(bytes, "GBK");
    }

    /* JADX INFO: renamed from: b */
    private String m5731b() {
        return "amwtZ2BvbHZnLWBsbm5sbS1gcC1HTyo2YTNkODhmYS00YmEwLTQ3OWYtOTQyMi1lNWFhYmUxNTg5N2I2Nw==";
    }

    @Override // io.dcloud.common.DHInterface.IConfusionMgr
    public String decodeString(String str) {
        try {
            return m5729a(new String(Base64.decode(str, 2)));
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    @Override // io.dcloud.common.DHInterface.IConfusionMgr
    public String decryptStr(String str) {
        try {
            return m5729a(str);
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    @Override // io.dcloud.common.DHInterface.IConfusionMgr
    public String encodeString(String str, boolean z, int i) {
        if (!z) {
            return str;
        }
        try {
            if (PdrUtil.isEmpty(str)) {
                return str;
            }
            byte[] bytes = str.getBytes("utf-8");
            for (int i2 = 0; i2 < bytes.length; i2++) {
                bytes[i2] = (byte) (bytes[i2] ^ i);
            }
            return "##" + Base64.encodeToString((Base64.encodeToString(bytes, 2) + "*6a3d88fa-4ba0-479f-9422-e5aabe15897b" + (i + 64)).getBytes(), 2);
        } catch (Exception unused) {
            return "";
        }
    }

    @Override // io.dcloud.common.DHInterface.IConfusionMgr
    public String getCSJClassName() {
        if (TextUtils.isEmpty(f5499e)) {
            try {
                f5499e = m5729a("kge&jq|mlifkm&{lc&gxmfil{lc&\\\\Il[lc");
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
        return f5499e;
    }

    @Override // io.dcloud.common.DHInterface.IConfusionMgr
    public Map<String, String> getData(String str) {
        Object objInvokeMethod = PlatformUtil.invokeMethod(decodeString(m5728a(), true, this.f5502h), "getData", null, new Class[]{String.class}, new Object[]{str});
        if (objInvokeMethod == null || !(objInvokeMethod instanceof Map)) {
            return null;
        }
        return (Map) objInvokeMethod;
    }

    @Override // io.dcloud.common.DHInterface.IConfusionMgr
    public InputStream getEncryptionInputStream(String str, IApp iApp) {
        byte[] bArrMo5242lf;
        Object objInvokeMethod;
        File file = null;
        if (TextUtils.isEmpty(str) || iApp == null || URLUtil.isNetworkUrl(str)) {
            return null;
        }
        InputStream fileInputStream = (Boolean.parseBoolean(iApp.obtainConfigProperty(IApp.ConfigProperty.CONFIG_USE_V3_ENCRYPTION)) || (objInvokeMethod = PlatformUtil.invokeMethod(decodeString(m5728a(), true, this.f5502h), decodeString("b218TWZrenF4fGFnZkFmeH18W3x6bWll"), null, new Class[]{String.class, IApp.class}, new Object[]{str, iApp})) == null || !(objInvokeMethod instanceof InputStream)) ? null : (InputStream) objInvokeMethod;
        if (fileInputStream != null) {
            return fileInputStream;
        }
        boolean z = iApp.obtainRunningAppMode() == 1;
        if (str.startsWith(DeviceInfo.FILE_PROTOCOL)) {
            try {
                Uri uri = Uri.parse(str);
                if (uri != null) {
                    file = new File(uri.getPath());
                }
            } catch (Exception unused) {
            }
        } else {
            file = new File(str);
        }
        if (file == null && !z) {
            return fileInputStream;
        }
        try {
            if (z) {
                fileInputStream = PlatformUtil.getInputStream(str, 0);
            } else if (file != null && file.exists()) {
                fileInputStream = FileUtil.getFileInputStream(iApp.getActivity(), file);
            }
            return (fileInputStream == null || !isV3Encryption() || !this.f5503i.mo5240cf(iApp.obtainAppId(), str) || (bArrMo5242lf = this.f5503i.mo5242lf(iApp.obtainAppId(), str, IOUtil.getBytes(fileInputStream))) == null) ? fileInputStream : IOUtil.byte2InputStream(bArrMo5242lf);
        } catch (Exception e) {
            e.printStackTrace();
            return fileInputStream;
        }
    }

    @Override // io.dcloud.common.DHInterface.IConfusionMgr
    public String getGDTClassName() {
        if (TextUtils.isEmpty(f5498d)) {
            try {
                f5498d = m5729a("kge&yy&m&il{&{xdi{`&[xdi{`IL");
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
        return f5498d;
    }

    @Override // io.dcloud.common.DHInterface.IConfusionMgr
    public String getKSClassName() {
        if (TextUtils.isEmpty(f5500f)) {
            try {
                f5500f = m5729a("kge&c\u007fil&{lc&ixa&C{Il[LC");
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
        return f5500f;
    }

    @Override // io.dcloud.common.DHInterface.IConfusionMgr
    public String getODS() {
        return "##V2hOMGMzNUZaM0pYU25kQ1p4Ri9VMTRUZFdkZlFsaGRGR1ZVV0d4d1UwSjhmM1ZCUUVwallYUllVV0p6ZFhaQmR4aGdVWGgyZjF0SGZHc1JVV2hBVXc9PSo2YTNkODhmYS00YmEwLTQ3OWYtOTQyMi1lNWFhYmUxNTg5N2IxMTQ=";
    }

    @Override // io.dcloud.common.DHInterface.IConfusionMgr
    public String getS5DS() {
        return "UWV/BnpHVVhMahB0EU1XA15hAEFOAWlGVHBkcgluSF0HFhlQZx15Yhhjb3xCHgRfWxV+cQhPS1ICFxRzdkUfeyo2YTNkODhmYS00YmEwLTQ3OWYtOTQyMi1lNWFhYmUxNTg5N2IxMjQ=";
    }

    @Override // io.dcloud.common.DHInterface.IConfusionMgr
    public String getSIV() {
        if (TextUtils.isEmpty(f5496b)) {
            try {
                f5496b = m5729a("@\\ED=XD][Z]F\\AEM");
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
        return f5496b;
    }

    @Override // io.dcloud.common.DHInterface.IConfusionMgr
    public String getSK() {
        if (TextUtils.isEmpty(f5495a)) {
            try {
                f5495a = m5729a("LKdg}l.:\"8V9+>88");
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
        return f5495a;
    }

    @Override // io.dcloud.common.DHInterface.IConfusionMgr
    public String getSPK() {
        return "MIIBIjANBgkqhkiG9w0BAQEFAAOCAQ8AMIIBCgKCAQEAw4a5Rcq2ZWsKUogf5rc6Q+RqEZiFS6hq6FmNd5q6ZVwIRedk7HV5B6c7WCvLcEYhEe+dnF4XqhCiZe31nvp4FpmEvIDJrzh20qEwHAGcEUijF+0iXOWOskLpDqtXuk/anskpyJ/KstPbreHKVSE4DHqxgGf0ZUn7Z4BZynIGfAK/zizsIcRQwFccBHIsgi0AT+HBdXnxGWBK9LbeSnCzotqLTPEBrV9LhZsUGcY4B+HB1qTOS1PF2sv+/UDvmgWtM9PX3FrzuB8uy8gR+vf0XYJadaL6x0NlRRcIpE5R84oWuaarSfoNr3prFbh+EkYctODHmoiVIvqdfUspqRdZaQIDAQAB";
    }

    @Override // io.dcloud.common.DHInterface.IConfusionMgr
    public String getSQK() {
        if (TextUtils.isEmpty(f5497c)) {
            try {
                f5497c = m5729a("Y.:]\"8MV9[+>88\\?");
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
        return f5497c;
    }

    @Override // io.dcloud.common.DHInterface.IConfusionMgr
    public String handleEncryption(Context context, byte[] bArr) {
        Object objInvokeMethod = PlatformUtil.invokeMethod(decodeString(m5728a(), true, this.f5502h), decodeString("YGlmbGRtTWZrenF4fGFnZg=="), null, new Class[]{Context.class, byte[].class}, new Object[]{context, bArr});
        if (objInvokeMethod != null) {
            return String.valueOf(objInvokeMethod);
        }
        return null;
    }

    @Override // io.dcloud.common.DHInterface.IConfusionMgr
    public boolean isV3Encryption() {
        return this.f5505k;
    }

    @Override // io.dcloud.common.DHInterface.IConfusionMgr
    public void recordEncryptionResources(String str, JSONObject jSONObject) {
        PlatformUtil.invokeMethod(decodeString(m5728a(), true, this.f5502h), decodeString("em1rZ3psTWZrenF4fGFnZlpte2d9emttew=="), null, new Class[]{String.class, JSONObject.class}, new Object[]{str, jSONObject});
    }

    @Override // io.dcloud.common.DHInterface.IConfusionMgr
    public boolean recordEncryptionV3Resources(String str, String str2) {
        if (this.f5503i != null && !PdrUtil.isEmpty(str2)) {
            this.f5505k = this.f5503i.mo5241dt(str, str2.getBytes());
        }
        return this.f5505k;
    }

    @Override // io.dcloud.common.DHInterface.IConfusionMgr
    public void removeData(String str) {
        PlatformUtil.invokeMethod(decodeString(m5728a(), true, this.f5502h), "removeData", null, new Class[]{String.class}, new Object[]{str});
    }

    /* JADX INFO: renamed from: c */
    public static IConfusionMgr m5732c() {
        if (f5501g == null) {
            f5501g = new C2063b();
        }
        return f5501g;
    }

    @Override // io.dcloud.common.DHInterface.IConfusionMgr
    public String decryptStr(String str, byte b) {
        try {
            return m5730a(str, b);
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    /* JADX INFO: renamed from: a */
    private String m5730a(String str, byte b) throws Exception {
        byte[] bytes = str.getBytes("GBK");
        for (int i = 0; i < bytes.length; i++) {
            bytes[i] = (byte) (bytes[i] ^ b);
        }
        return new String(bytes, "GBK");
    }

    @Override // io.dcloud.common.DHInterface.IConfusionMgr
    public String decodeString(String str, boolean z, int i) {
        boolean z2;
        if (PdrUtil.isEmpty(str)) {
            return str;
        }
        if (str.startsWith("##")) {
            str = str.substring(2);
            z2 = true;
        } else {
            z2 = false;
        }
        byte[] bArrDecode = Base64.decode(str, 2);
        if (z) {
            try {
                String str2 = new String(bArrDecode);
                if (str2.contains("*6a3d88fa-4ba0-479f-9422-e5aabe15897b")) {
                    String strSubstring = str2.substring(0, str2.indexOf("*6a3d88fa-4ba0-479f-9422-e5aabe15897b"));
                    if (Integer.valueOf(str2.substring(r0 + 37)).intValue() - 64 == i) {
                        if (z2) {
                            bArrDecode = Base64.decode(strSubstring, 2);
                        } else {
                            bArrDecode = strSubstring.getBytes("utf-8");
                        }
                        for (int i2 = 0; i2 < bArrDecode.length; i2++) {
                            bArrDecode[i2] = (byte) (bArrDecode[i2] ^ i);
                        }
                    }
                }
            } catch (Exception e) {
                e.printStackTrace();
                return null;
            }
        }
        return new String(bArrDecode, "utf-8");
    }
}
