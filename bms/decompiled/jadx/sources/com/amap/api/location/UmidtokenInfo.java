package com.amap.api.location;

import android.content.Context;
import android.os.Handler;
import com.amap.api.col.p1093sl.C0720il;
import com.autonavi.aps.amapapi.utils.C1079b;

/* JADX INFO: loaded from: classes.dex */
public class UmidtokenInfo {

    /* JADX INFO: renamed from: d */
    private static AMapLocationClient f2965d;

    /* JADX INFO: renamed from: a */
    static Handler f2962a = new Handler();

    /* JADX INFO: renamed from: b */
    static String f2963b = null;

    /* JADX INFO: renamed from: e */
    private static long f2966e = 30000;

    /* JADX INFO: renamed from: c */
    static boolean f2964c = true;

    public static String getUmidtoken() {
        return f2963b;
    }

    public static void setLocAble(boolean z) {
        f2964c = z;
    }

    public static synchronized void setUmidtoken(Context context, String str) {
        try {
            f2963b = str;
            C0720il.m2511a(str);
            if (f2965d == null && f2964c) {
                C0895a c0895a = new C0895a();
                f2965d = new AMapLocationClient(context);
                AMapLocationClientOption aMapLocationClientOption = new AMapLocationClientOption();
                aMapLocationClientOption.setOnceLocation(true);
                aMapLocationClientOption.setNeedAddress(false);
                f2965d.setLocationOption(aMapLocationClientOption);
                f2965d.setLocationListener(c0895a);
                f2965d.startLocation();
                f2962a.postDelayed(new Runnable() { // from class: com.amap.api.location.UmidtokenInfo.1
                    @Override // java.lang.Runnable
                    public final void run() {
                        try {
                            if (UmidtokenInfo.f2965d != null) {
                                UmidtokenInfo.f2965d.onDestroy();
                            }
                        } catch (Throwable th) {
                            C1079b.m4607a(th, "UmidListener", "postDelayed");
                        }
                    }
                }, 30000L);
            }
        } catch (Throwable th) {
            C1079b.m4607a(th, "UmidListener", "setUmidtoken");
        }
    }

    /* JADX INFO: renamed from: com.amap.api.location.UmidtokenInfo$a */
    static class C0895a implements AMapLocationListener {
        C0895a() {
        }

        @Override // com.amap.api.location.AMapLocationListener
        public final void onLocationChanged(AMapLocation aMapLocation) {
            try {
                if (UmidtokenInfo.f2965d != null) {
                    UmidtokenInfo.f2962a.removeCallbacksAndMessages(null);
                    UmidtokenInfo.f2965d.onDestroy();
                }
            } catch (Throwable th) {
                C1079b.m4607a(th, "UmidListener", "onLocationChanged");
            }
        }
    }
}
