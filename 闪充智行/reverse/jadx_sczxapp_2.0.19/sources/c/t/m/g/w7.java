package c.t.m.g;

import android.content.Context;
import android.content.Intent;
import android.os.Build;
import java.io.UnsupportedEncodingException;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class w7 {
    public static void a(Context context) {
        try {
            String str = Build.MANUFACTURER;
            boolean z = Boolean.parseBoolean(l8.a().get("enable_invoke_map"));
            if (f8.d()) {
                f8.c("ManHattanStrategy", "invokeMap start, manufacturer = " + str + ", control = " + z);
            }
            if (z) {
                if (str.equals("Meizu") || str.equals("samsung") || str.equals("OnePlus")) {
                    long jA = k8.a("LocationSDK", "location_invoke_map_time", 0L);
                    int iA = k8.a("LocationSDK", "location_invoke_map_count", 0);
                    long jCurrentTimeMillis = System.currentTimeMillis();
                    if (f8.d()) {
                        StringBuilder sb = new StringBuilder("invokeMap middle, result = ");
                        sb.append(jCurrentTimeMillis - jA > 86400000 && iA <= 5);
                        f8.c("ManHattanStrategy", sb.toString());
                    }
                    if (jCurrentTimeMillis - jA <= 86400000 || iA > 5) {
                        return;
                    }
                    k8.b("LocationSDK", "location_invoke_map_time", System.currentTimeMillis());
                    k8.b("LocationSDK", "location_invoke_map_count", iA + 1);
                    Intent intent = new Intent();
                    intent.setPackage(a(0));
                    intent.setAction(a(1));
                    intent.putExtra("source", "location_official");
                    context.startService(intent);
                    if (f8.d()) {
                        f8.c("ManHattanStrategy", "invokeMap end, " + a(0) + ", " + a(1));
                    }
                }
            }
        } catch (Throwable th) {
            if (f8.d()) {
                f8.a("ManHattanStrategy", "invokeMap exception", th);
            }
        }
    }

    public static String a(int i) {
        byte[] bArr = {-100, -112, -110, -47, -117, -102, -111, -100, -102, -111, -117, -47, -110, -98, -113, -47, -120, -98, -108, -102, -118, -113};
        int i2 = (i * 7) + 15 > 15 ? 21 : 15;
        byte[] bArr2 = new byte[i2];
        for (int i3 = 0; i3 < i2; i3++) {
            if (i2 > 15 && i3 > 9) {
                bArr2[i3] = (byte) (~bArr[i3 + 1]);
            } else {
                bArr2[i3] = (byte) (~bArr[i3]);
            }
        }
        try {
            return new String(bArr2, "UTF-8");
        } catch (UnsupportedEncodingException e) {
            e.printStackTrace();
            return "";
        }
    }
}
