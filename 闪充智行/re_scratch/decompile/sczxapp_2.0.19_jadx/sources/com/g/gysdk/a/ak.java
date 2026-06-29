package com.g.gysdk.a;

import android.content.Context;
import android.content.pm.ApplicationInfo;
import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;
import android.os.Build;
import com.taobao.weex.performance.WXInstanceApm;
import java.security.MessageDigest;

/* JADX INFO: loaded from: classes.dex */
public class ak {
    public String a;
    public String b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public String f424c;
    public long d;
    public String e;

    public ak(Context context) {
        this.a = "";
        this.b = "";
        this.f424c = "";
        this.d = 0L;
        this.e = "";
        try {
            this.a = context.getPackageName();
            PackageManager packageManager = context.getPackageManager();
            PackageInfo packageInfo = packageManager.getPackageInfo(this.a, 64);
            ApplicationInfo applicationInfo = packageManager.getApplicationInfo(this.a, 0);
            this.f424c = packageInfo.versionName;
            if (Build.VERSION.SDK_INT < 28) {
                this.d = packageInfo.versionCode;
            } else {
                this.d = packageInfo.getLongVersionCode();
            }
            this.b = (String) packageManager.getApplicationLabel(applicationInfo);
            this.e = a(packageInfo);
        } catch (Throwable th) {
            ap.e(th);
        }
    }

    private String a(PackageInfo packageInfo) {
        try {
            MessageDigest messageDigest = MessageDigest.getInstance("SHA-256");
            messageDigest.update(packageInfo.signatures[0].toByteArray());
            byte[] bArrDigest = messageDigest.digest();
            StringBuilder sb = new StringBuilder();
            for (int i = 0; i < bArrDigest.length; i++) {
                String string = Integer.toString(bArrDigest[i] & 255, 16);
                if (string.length() == 1) {
                    string = WXInstanceApm.VALUE_ERROR_CODE_DEFAULT + string;
                }
                if (i != bArrDigest.length - 1) {
                    string = string + ":";
                }
                sb.append(string);
            }
            return sb.toString().toUpperCase();
        } catch (Throwable th) {
            ap.c(th);
            return "";
        }
    }
}
