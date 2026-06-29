package io.dcloud.p036e.p038c.p039h;

import android.content.Context;
import io.dcloud.common.util.Base64;
import io.dcloud.common.util.BaseInfo;
import io.dcloud.common.util.LoadAppUtils;
import io.dcloud.common.util.Md5Utils;
import io.dcloud.common.util.PdrUtil;
import io.dcloud.p036e.p038c.C2068g;
import io.dcloud.p044f.C2084a;
import java.io.ByteArrayOutputStream;
import java.security.Key;
import java.security.KeyFactory;
import java.security.spec.X509EncodedKeySpec;
import java.util.Locale;
import javax.crypto.Cipher;
import org.json.JSONArray;
import org.json.JSONObject;

/* JADX INFO: renamed from: io.dcloud.e.c.h.b */
/* JADX INFO: loaded from: classes.dex */
public class C2070b {
    /* JADX INFO: renamed from: a */
    private static boolean m5778a(Context context, String str) {
        if (C2068g.m5767b() && !PdrUtil.isEmpty(C2068g.m5766a())) {
            try {
                JSONArray jSONArray = new JSONObject(new String(m5779a(Base64.decode2bytes(C2068g.m5766a()), m5777a(C2084a.m5884d())))).getJSONArray("appkeys");
                String strM5781b = m5781b(context, str);
                for (int i = 0; i < jSONArray.length(); i++) {
                    String string = jSONArray.getString(i);
                    if (!PdrUtil.isEmpty(string) && PdrUtil.isEquals(string, strM5781b)) {
                        return true;
                    }
                }
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
        return false;
    }

    /* JADX INFO: renamed from: b */
    private static String m5781b(Context context, String str) {
        if (PdrUtil.isEmpty(str)) {
            str = m5775a();
        }
        return Md5Utils.md5((str + m5776a(context)) + m5780b(context) + C2084a.m5878a(C2084a.m5875a(), true, 60));
    }

    /* JADX INFO: renamed from: c */
    public static boolean m5782c(Context context) {
        return (C2068g.m5767b() && m5778a(context, (String) null)) ? false : true;
    }

    /* JADX INFO: renamed from: d */
    public static boolean m5784d(Context context, String str) {
        return (C2068g.m5767b() && m5778a(context, str)) ? false : true;
    }

    /* JADX INFO: renamed from: c */
    public static boolean m5783c(Context context, String str) {
        return m5778a(context, str);
    }

    /* JADX INFO: renamed from: b */
    private static String m5780b(Context context) {
        return LoadAppUtils.getAppSignatureSHA1(context);
    }

    /* JADX INFO: renamed from: a */
    private static String m5776a(Context context) {
        return context.getPackageName().toLowerCase(Locale.ENGLISH);
    }

    /* JADX INFO: renamed from: a */
    private static String m5775a() {
        return BaseInfo.sDefaultBootApp;
    }

    /* JADX INFO: renamed from: a */
    private static Key m5777a(String str) {
        try {
            return KeyFactory.getInstance(C2084a.m5877a("WltJ")).generatePublic(new X509EncodedKeySpec(Base64.decode2bytes(str)));
        } catch (Exception unused) {
            return null;
        }
    }

    /* JADX INFO: renamed from: a */
    private static byte[] m5779a(byte[] bArr, Key key) {
        try {
            Cipher cipher = Cipher.getInstance(C2084a.m5877a("WltJJ01LSidYQ0tbOVhpbGxhZm8="));
            cipher.init(2, key);
            int blockSize = cipher.getBlockSize();
            ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream(bArr.length);
            int i = 0;
            while (true) {
                int i2 = i * blockSize;
                if (bArr.length - i2 > 0) {
                    byteArrayOutputStream.write(cipher.doFinal(bArr, i2, blockSize));
                    i++;
                } else {
                    return byteArrayOutputStream.toByteArray();
                }
            }
        } catch (Exception unused) {
            return null;
        }
    }
}
