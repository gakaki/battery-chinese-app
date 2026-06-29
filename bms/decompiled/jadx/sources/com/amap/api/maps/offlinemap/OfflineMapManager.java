package com.amap.api.maps.offlinemap;

import android.content.Context;
import android.os.Handler;
import com.amap.api.col.p1093sl.C0517ay;
import com.amap.api.col.p1093sl.C0518az;
import com.amap.api.col.p1093sl.C0523bd;
import com.amap.api.col.p1093sl.C0595dv;
import com.amap.api.col.p1093sl.C0598dy;
import com.amap.api.col.p1093sl.C0722in;
import com.amap.api.col.p1093sl.C0725iq;
import com.amap.api.col.p1093sl.C0726ir;
import com.amap.api.col.p1093sl.C0759jx;
import com.amap.api.maps.AMap;
import com.amap.api.maps.AMapException;
import java.util.ArrayList;
import java.util.Iterator;

/* JADX INFO: loaded from: classes.dex */
public final class OfflineMapManager {

    /* JADX INFO: renamed from: a */
    C0523bd f3105a;

    /* JADX INFO: renamed from: b */
    C0518az f3106b;

    /* JADX INFO: renamed from: c */
    private Context f3107c;

    /* JADX INFO: renamed from: d */
    private OfflineMapDownloadListener f3108d;

    /* JADX INFO: renamed from: e */
    private OfflineLoadedListener f3109e;

    /* JADX INFO: renamed from: f */
    private Handler f3110f;

    /* JADX INFO: renamed from: g */
    private Handler f3111g;

    public interface OfflineLoadedListener {
        void onVerifyComplete();
    }

    public interface OfflineMapDownloadListener {
        void onCheckUpdate(boolean z, String str);

        void onDownload(int i, int i2, String str);

        void onRemove(boolean z, String str, String str2);
    }

    /* JADX INFO: renamed from: b */
    private void m3941b() {
        this.f3108d = null;
    }

    public final void restart() {
    }

    public final void setOnOfflineLoadedListener(OfflineLoadedListener offlineLoadedListener) {
        this.f3109e = offlineLoadedListener;
    }

    public OfflineMapManager(Context context, OfflineMapDownloadListener offlineMapDownloadListener) throws Exception {
        C0726ir c0726irM2596a = C0725iq.m2596a(context, C0598dy.m1529a());
        if (c0726irM2596a.f1681a != C0725iq.c.SuccessCode) {
            throw new Exception(c0726irM2596a.f1682b);
        }
        this.f3108d = offlineMapDownloadListener;
        this.f3107c = context.getApplicationContext();
        this.f3110f = new Handler(this.f3107c.getMainLooper());
        this.f3111g = new Handler(this.f3107c.getMainLooper());
        m3938a(context);
        C0722in.m2574a().m2579a(this.f3107c);
    }

    public OfflineMapManager(Context context, OfflineMapDownloadListener offlineMapDownloadListener, AMap aMap) {
        this.f3108d = offlineMapDownloadListener;
        this.f3107c = context.getApplicationContext();
        this.f3110f = new Handler(this.f3107c.getMainLooper());
        this.f3111g = new Handler(this.f3107c.getMainLooper());
        try {
            m3938a(context);
        } catch (Throwable th) {
            th.printStackTrace();
        }
    }

    /* JADX INFO: renamed from: a */
    private void m3938a(Context context) {
        this.f3107c = context.getApplicationContext();
        C0518az.f380b = false;
        C0518az c0518azM1012a = C0518az.m1012a(this.f3107c);
        this.f3106b = c0518azM1012a;
        c0518azM1012a.m1035a(new C0518az.a() { // from class: com.amap.api.maps.offlinemap.OfflineMapManager.1
            @Override // com.amap.api.col.p1093sl.C0518az.a
            /* JADX INFO: renamed from: a */
            public final void mo1053a(final C0517ay c0517ay) {
                if (OfflineMapManager.this.f3108d == null || c0517ay == null) {
                    return;
                }
                OfflineMapManager.this.f3110f.post(new Runnable() { // from class: com.amap.api.maps.offlinemap.OfflineMapManager.1.1
                    @Override // java.lang.Runnable
                    public final void run() {
                        try {
                            OfflineMapManager.this.f3108d.onDownload(c0517ay.m983c().m1222b(), c0517ay.getcompleteCode(), c0517ay.getCity());
                        } catch (Throwable th) {
                            th.printStackTrace();
                        }
                    }
                });
            }

            @Override // com.amap.api.col.p1093sl.C0518az.a
            /* JADX INFO: renamed from: b */
            public final void mo1054b(final C0517ay c0517ay) {
                if (OfflineMapManager.this.f3108d == null || c0517ay == null) {
                    return;
                }
                OfflineMapManager.this.f3110f.post(new Runnable() { // from class: com.amap.api.maps.offlinemap.OfflineMapManager.1.2
                    @Override // java.lang.Runnable
                    public final void run() {
                        try {
                            if (!c0517ay.m983c().equals(c0517ay.f364g) && !c0517ay.m983c().equals(c0517ay.f358a)) {
                                OfflineMapManager.this.f3108d.onCheckUpdate(false, c0517ay.getCity());
                                return;
                            }
                            OfflineMapManager.this.f3108d.onCheckUpdate(true, c0517ay.getCity());
                        } catch (Throwable th) {
                            th.printStackTrace();
                        }
                    }
                });
            }

            @Override // com.amap.api.col.p1093sl.C0518az.a
            /* JADX INFO: renamed from: c */
            public final void mo1055c(final C0517ay c0517ay) {
                if (OfflineMapManager.this.f3108d == null || c0517ay == null) {
                    return;
                }
                OfflineMapManager.this.f3110f.post(new Runnable() { // from class: com.amap.api.maps.offlinemap.OfflineMapManager.1.3
                    @Override // java.lang.Runnable
                    public final void run() {
                        try {
                            if (c0517ay.m983c().equals(c0517ay.f358a)) {
                                OfflineMapManager.this.f3108d.onRemove(true, c0517ay.getCity(), "");
                            } else {
                                OfflineMapManager.this.f3108d.onRemove(false, c0517ay.getCity(), "");
                            }
                        } catch (Throwable th) {
                            th.printStackTrace();
                        }
                    }
                });
            }

            @Override // com.amap.api.col.p1093sl.C0518az.a
            /* JADX INFO: renamed from: a */
            public final void mo1052a() {
                if (OfflineMapManager.this.f3109e != null) {
                    OfflineMapManager.this.f3110f.post(new Runnable() { // from class: com.amap.api.maps.offlinemap.OfflineMapManager.1.4
                        @Override // java.lang.Runnable
                        public final void run() {
                            try {
                                OfflineMapManager.this.f3109e.onVerifyComplete();
                            } catch (Throwable th) {
                                th.printStackTrace();
                            }
                        }
                    });
                }
            }
        });
        try {
            this.f3106b.m1033a();
            this.f3105a = this.f3106b.f385f;
            C0595dv.m1494b(context);
        } catch (Throwable th) {
            th.printStackTrace();
        }
    }

    public final void downloadByCityCode(String str) throws AMapException {
        try {
            this.f3106b.m1050f(str);
        } catch (Throwable th) {
            th.printStackTrace();
        }
    }

    public final void downloadByCityName(String str) throws AMapException {
        try {
            this.f3106b.m1048e(str);
        } catch (Throwable th) {
            th.printStackTrace();
        }
    }

    public final void downloadByProvinceName(String str) throws AMapException {
        try {
            m3937a();
            OfflineMapProvince itemByProvinceName = getItemByProvinceName(str);
            if (itemByProvinceName == null) {
                throw new AMapException("无效的参数 - IllegalArgumentException");
            }
            Iterator<OfflineMapCity> it = itemByProvinceName.getCityList().iterator();
            while (it.hasNext()) {
                final String city = it.next().getCity();
                this.f3111g.post(new Runnable() { // from class: com.amap.api.maps.offlinemap.OfflineMapManager.2
                    @Override // java.lang.Runnable
                    public final void run() {
                        try {
                            OfflineMapManager.this.f3106b.m1048e(city);
                        } catch (AMapException e) {
                            C0759jx.m2895c(e, "OfflineMapManager", "downloadByProvinceName");
                        }
                    }
                });
            }
        } catch (Throwable th) {
            if (th instanceof AMapException) {
                throw th;
            }
            C0759jx.m2895c(th, "OfflineMapManager", "downloadByProvinceName");
        }
    }

    public final void remove(String str) {
        try {
            if (this.f3106b.m1039b(str)) {
                this.f3106b.m1042c(str);
                return;
            }
            OfflineMapProvince offlineMapProvinceM1094c = this.f3105a.m1094c(str);
            if (offlineMapProvinceM1094c != null && offlineMapProvinceM1094c.getCityList() != null) {
                Iterator<OfflineMapCity> it = offlineMapProvinceM1094c.getCityList().iterator();
                while (it.hasNext()) {
                    final String city = it.next().getCity();
                    this.f3111g.post(new Runnable() { // from class: com.amap.api.maps.offlinemap.OfflineMapManager.3
                        @Override // java.lang.Runnable
                        public final void run() {
                            OfflineMapManager.this.f3106b.m1042c(city);
                        }
                    });
                }
                return;
            }
            OfflineMapDownloadListener offlineMapDownloadListener = this.f3108d;
            if (offlineMapDownloadListener != null) {
                offlineMapDownloadListener.onRemove(false, str, "没有该城市");
            }
        } catch (Throwable th) {
            th.printStackTrace();
        }
    }

    public final ArrayList<OfflineMapProvince> getOfflineMapProvinceList() {
        return this.f3105a.m1089a();
    }

    public final OfflineMapCity getItemByCityCode(String str) {
        return this.f3105a.m1088a(str);
    }

    public final OfflineMapCity getItemByCityName(String str) {
        return this.f3105a.m1092b(str);
    }

    public final OfflineMapProvince getItemByProvinceName(String str) {
        return this.f3105a.m1094c(str);
    }

    public final ArrayList<OfflineMapCity> getOfflineMapCityList() {
        return this.f3105a.m1093b();
    }

    public final ArrayList<OfflineMapCity> getDownloadingCityList() {
        return this.f3105a.m1097e();
    }

    public final ArrayList<OfflineMapProvince> getDownloadingProvinceList() {
        return this.f3105a.m1098f();
    }

    public final ArrayList<OfflineMapCity> getDownloadOfflineMapCityList() {
        return this.f3105a.m1095c();
    }

    public final ArrayList<OfflineMapProvince> getDownloadOfflineMapProvinceList() {
        return this.f3105a.m1096d();
    }

    /* JADX INFO: renamed from: a */
    private void m3939a(String str) throws AMapException {
        this.f3106b.m1036a(str);
    }

    public final void updateOfflineCityByCode(String str) throws AMapException {
        OfflineMapCity itemByCityCode = getItemByCityCode(str);
        if (itemByCityCode == null || itemByCityCode.getCity() == null) {
            throw new AMapException("无效的参数 - IllegalArgumentException");
        }
        m3939a(itemByCityCode.getCity());
    }

    public final void updateOfflineCityByName(String str) throws AMapException {
        m3939a(str);
    }

    public final void updateOfflineMapProvinceByName(String str) throws AMapException {
        m3939a(str);
    }

    /* JADX INFO: renamed from: a */
    private void m3937a() throws AMapException {
        if (!C0598dy.m1570d(this.f3107c)) {
            throw new AMapException(AMapException.ERROR_CONNECTION);
        }
    }

    public final void stop() {
        this.f3106b.m1043d();
    }

    public final void pause() {
        this.f3106b.m1046e();
    }

    public final void pauseByName(String str) {
        this.f3106b.m1045d(str);
    }

    public final void destroy() {
        try {
            C0518az c0518az = this.f3106b;
            if (c0518az != null) {
                c0518az.m1049f();
            }
            m3941b();
            Handler handler = this.f3110f;
            if (handler != null) {
                handler.removeCallbacksAndMessages(null);
            }
            this.f3110f = null;
            Handler handler2 = this.f3111g;
            if (handler2 != null) {
                handler2.removeCallbacksAndMessages(null);
            }
            this.f3111g = null;
        } catch (Throwable th) {
            th.printStackTrace();
        }
    }
}
