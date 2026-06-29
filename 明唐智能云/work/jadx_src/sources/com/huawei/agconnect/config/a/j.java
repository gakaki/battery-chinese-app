package com.huawei.agconnect.config.a;

import android.util.Log;
import com.huawei.agconnect.AGCRoutePolicy;
import com.mtxny.ibms.constant.URLConstant;
import java.io.Closeable;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.Reader;
import java.io.StringWriter;
import java.io.Writer;
import java.util.HashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes2.dex */
public final class j {
    public static AGCRoutePolicy a(String str, String str2) {
        if (str != null) {
            byte b = -1;
            int iHashCode = str.hashCode();
            if (iHashCode != 2155) {
                if (iHashCode != 2177) {
                    if (iHashCode != 2627) {
                        if (iHashCode == 2644 && str.equals("SG")) {
                            b = 3;
                        }
                    } else if (str.equals("RU")) {
                        b = 2;
                    }
                } else if (str.equals("DE")) {
                    b = 1;
                }
            } else if (str.equals("CN")) {
                b = 0;
            }
            if (b == 0) {
                return AGCRoutePolicy.CHINA;
            }
            if (b == 1) {
                return AGCRoutePolicy.GERMANY;
            }
            if (b == 2) {
                return AGCRoutePolicy.RUSSIA;
            }
            if (b == 3) {
                return AGCRoutePolicy.SINGAPORE;
            }
        }
        if (str2 != null) {
            if (str2.contains("connect-drcn")) {
                return AGCRoutePolicy.CHINA;
            }
            if (str2.contains("connect-dre")) {
                return AGCRoutePolicy.GERMANY;
            }
            if (str2.contains("connect-drru")) {
                return AGCRoutePolicy.RUSSIA;
            }
            if (str2.contains("connect-dra")) {
                return AGCRoutePolicy.SINGAPORE;
            }
        }
        return AGCRoutePolicy.UNKNOWN;
    }

    public static String a(InputStream inputStream, String str) throws IOException {
        StringWriter stringWriter = new StringWriter();
        a(new InputStreamReader(inputStream, str), stringWriter);
        return stringWriter.toString();
    }

    public static String a(String str) {
        int i = 0;
        if (str.length() > 0) {
            while (str.charAt(i) == '/') {
                i++;
            }
        }
        return URLConstant.sp + str.substring(i);
    }

    public static Map<String, String> a(Map<String, String> map) {
        HashMap map2 = new HashMap();
        for (Map.Entry<String, String> entry : map.entrySet()) {
            map2.put(a(entry.getKey()), entry.getValue());
        }
        return map2;
    }

    public static void a(Closeable closeable) {
        if (closeable != null) {
            try {
                closeable.close();
            } catch (IOException unused) {
                Log.e("Utils", "Exception when closing the 'Closeable'.");
            }
        }
    }

    public static void a(Reader reader, Writer writer) throws IOException {
        a(reader, writer, new char[4096]);
    }

    public static void a(Reader reader, Writer writer, char[] cArr) throws IOException {
        while (true) {
            int i = reader.read(cArr);
            if (-1 == i) {
                return;
            } else {
                writer.write(cArr, 0, i);
            }
        }
    }
}
