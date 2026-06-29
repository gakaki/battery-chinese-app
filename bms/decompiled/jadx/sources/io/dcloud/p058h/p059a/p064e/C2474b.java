package io.dcloud.p058h.p059a.p064e;

import android.content.Context;
import android.content.Intent;
import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;
import android.content.pm.ResolveInfo;
import android.net.Uri;
import android.os.Build;
import android.util.Log;
import android.widget.Toast;
import com.autonavi.amap.mapcore.AMapEngineUtils;
import io.dcloud.sdk.core.util.MainHandlerUtil;
import java.util.List;

/* JADX INFO: renamed from: io.dcloud.h.a.e.b */
/* JADX INFO: loaded from: classes.dex */
public class C2474b {

    /* JADX INFO: renamed from: io.dcloud.h.a.e.b$a */
    /* JADX INFO: loaded from: classes2.dex */
    class a implements Runnable {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ Context f6348a;

        /* JADX INFO: renamed from: b */
        final /* synthetic */ String f6349b;

        a(Context context, String str) {
            this.f6348a = context;
            this.f6349b = str;
        }

        @Override // java.lang.Runnable
        public void run() {
            Toast.makeText(this.f6348a, this.f6349b, 0).show();
        }
    }

    /* JADX INFO: renamed from: a */
    public static boolean m6537a(Context context, String str) {
        if (str == null) {
            return false;
        }
        if (str.equals(context.getPackageName())) {
            return true;
        }
        try {
            return context.getPackageManager().getPackageInfo(str, 256) != null;
        } catch (PackageManager.NameNotFoundException e) {
            e.printStackTrace();
            return false;
        }
    }

    /* JADX INFO: renamed from: b */
    public static void m6538b(Context context, String str) {
        MainHandlerUtil.getMainHandler().post(new a(context, str));
    }

    /* JADX INFO: renamed from: c */
    public static void m6539c(Context context, String str) {
        try {
            Intent intent = new Intent();
            if (!Build.BRAND.equalsIgnoreCase("vivo") && m6537a(context, "com.android.browser")) {
                intent.setPackage("com.android.browser");
            }
            intent.setData(Uri.parse(str));
            intent.setAction("android.intent.action.VIEW");
            intent.setFlags(AMapEngineUtils.MAX_P20_WIDTH);
            context.startActivity(intent);
        } catch (Exception e) {
            Log.e("ADUtils", "openBrowser exception: " + e.getMessage());
            e.printStackTrace();
        }
    }

    /* JADX INFO: renamed from: d */
    public static boolean m6540d(Context context, String str) {
        try {
            Intent uri = Intent.parseUri(str, 1);
            uri.setSelector(null);
            uri.setComponent(null);
            uri.addCategory("android.intent.category.BROWSABLE");
            List<ResolveInfo> listQueryIntentActivities = context.getPackageManager().queryIntentActivities(uri, 65536);
            if (listQueryIntentActivities == null || listQueryIntentActivities.isEmpty()) {
                return false;
            }
            uri.setFlags(AMapEngineUtils.MAX_P20_WIDTH);
            context.startActivity(uri);
            return true;
        } catch (Exception e) {
            Log.e("ADUtils", "openDeepLink exception: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }

    /* JADX INFO: renamed from: e */
    public static void m6541e(Context context, String str) {
        try {
            Intent intent = new Intent();
            intent.setClass(context, Class.forName("io.dcloud.sdk.activity.WebViewActivity"));
            intent.putExtra("url", str);
            intent.setData(Uri.parse(str));
            intent.setAction("android.intent.action.VIEW");
            intent.setFlags(AMapEngineUtils.MAX_P20_WIDTH);
            context.startActivity(intent);
        } catch (Exception e) {
            Log.e("ADUtils", "openUrl exception: " + e.getMessage());
            e.printStackTrace();
        }
    }

    /* JADX INFO: renamed from: f */
    public static PackageInfo m6542f(Context context, String str) {
        return context.getPackageManager().getPackageArchiveInfo(str, 1);
    }

    /* JADX INFO: renamed from: a */
    public static void m6536a(Context context) {
        m6538b(context, "已开始下载，完成后自动打开安装界面");
    }
}
