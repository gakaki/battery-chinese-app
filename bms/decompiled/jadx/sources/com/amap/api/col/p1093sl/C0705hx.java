package com.amap.api.col.p1093sl;

import android.content.Context;
import android.os.Bundle;
import android.os.Handler;
import android.os.Message;
import com.amap.api.col.p1093sl.C0725iq;
import com.amap.api.col.p1093sl.HandlerC0656gb;
import com.amap.api.maps.model.MyLocationStyle;
import com.amap.api.services.core.AMapException;
import com.amap.api.services.interfaces.IWeatherSearch;
import com.amap.api.services.weather.LocalWeatherForecastResult;
import com.amap.api.services.weather.LocalWeatherLiveResult;
import com.amap.api.services.weather.WeatherSearch;
import com.amap.api.services.weather.WeatherSearchQuery;

/* JADX INFO: renamed from: com.amap.api.col.3sl.hx */
/* JADX INFO: compiled from: WeatherSearchCore.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0705hx implements IWeatherSearch {

    /* JADX INFO: renamed from: a */
    private Context f1378a;

    /* JADX INFO: renamed from: b */
    private WeatherSearchQuery f1379b;

    /* JADX INFO: renamed from: c */
    private WeatherSearch.OnWeatherSearchListener f1380c;

    /* JADX INFO: renamed from: d */
    private LocalWeatherLiveResult f1381d;

    /* JADX INFO: renamed from: e */
    private LocalWeatherForecastResult f1382e;

    /* JADX INFO: renamed from: f */
    private Handler f1383f;

    @Override // com.amap.api.services.interfaces.IWeatherSearch
    public final WeatherSearchQuery getQuery() {
        return this.f1379b;
    }

    @Override // com.amap.api.services.interfaces.IWeatherSearch
    public final void setOnWeatherSearchListener(WeatherSearch.OnWeatherSearchListener onWeatherSearchListener) {
        this.f1380c = onWeatherSearchListener;
    }

    @Override // com.amap.api.services.interfaces.IWeatherSearch
    public final void setQuery(WeatherSearchQuery weatherSearchQuery) {
        this.f1379b = weatherSearchQuery;
    }

    public C0705hx(Context context) throws AMapException {
        this.f1383f = null;
        C0726ir c0726irM2596a = C0725iq.m2596a(context, C0643fp.m1895a(false));
        if (c0726irM2596a.f1681a != C0725iq.c.SuccessCode) {
            throw new AMapException(c0726irM2596a.f1682b, 1, c0726irM2596a.f1682b, c0726irM2596a.f1681a.m2621a());
        }
        this.f1378a = context.getApplicationContext();
        this.f1383f = HandlerC0656gb.m2070a();
    }

    @Override // com.amap.api.services.interfaces.IWeatherSearch
    public final void searchWeatherAsyn() {
        try {
            C0682ha.m2232a().m2234a(new Runnable() { // from class: com.amap.api.col.3sl.hx.1
                @Override // java.lang.Runnable
                public final void run() {
                    Message messageObtainMessage = HandlerC0656gb.m2070a().obtainMessage();
                    messageObtainMessage.arg1 = 13;
                    Bundle bundle = new Bundle();
                    if (C0705hx.this.f1379b == null) {
                        try {
                            throw new AMapException("无效的参数 - IllegalArgumentException");
                        } catch (AMapException e) {
                            C0644fq.m1911a(e, "WeatherSearch", "searchWeatherAsyn");
                            return;
                        }
                    }
                    if (C0705hx.this.f1379b.getType() == 1) {
                        try {
                            try {
                                C0705hx c0705hx = C0705hx.this;
                                c0705hx.f1381d = c0705hx.m2327a();
                                bundle.putInt(MyLocationStyle.ERROR_CODE, 1000);
                                return;
                            } finally {
                                HandlerC0656gb.o oVar = new HandlerC0656gb.o();
                                messageObtainMessage.what = 1301;
                                oVar.f1108b = C0705hx.this.f1380c;
                                oVar.f1107a = C0705hx.this.f1381d;
                                messageObtainMessage.obj = oVar;
                                messageObtainMessage.setData(bundle);
                                C0705hx.this.f1383f.sendMessage(messageObtainMessage);
                            }
                        } catch (AMapException e2) {
                            bundle.putInt(MyLocationStyle.ERROR_CODE, e2.getErrorCode());
                            C0644fq.m1911a(e2, "WeatherSearch", "searchWeatherAsyn");
                            return;
                        } catch (Throwable th) {
                            C0644fq.m1911a(th, "WeatherSearch", "searchWeatherAnsyThrowable");
                            return;
                        }
                    }
                    if (C0705hx.this.f1379b.getType() == 2) {
                        try {
                            try {
                                C0705hx c0705hx2 = C0705hx.this;
                                c0705hx2.f1382e = c0705hx2.m2330b();
                                bundle.putInt(MyLocationStyle.ERROR_CODE, 1000);
                            } finally {
                                HandlerC0656gb.n nVar = new HandlerC0656gb.n();
                                messageObtainMessage.what = 1302;
                                nVar.f1106b = C0705hx.this.f1380c;
                                nVar.f1105a = C0705hx.this.f1382e;
                                messageObtainMessage.obj = nVar;
                                messageObtainMessage.setData(bundle);
                                C0705hx.this.f1383f.sendMessage(messageObtainMessage);
                            }
                        } catch (AMapException e3) {
                            bundle.putInt(MyLocationStyle.ERROR_CODE, e3.getErrorCode());
                            C0644fq.m1911a(e3, "WeatherSearch", "searchWeatherAsyn");
                        } catch (Throwable th2) {
                            C0644fq.m1911a(th2, "WeatherSearch", "searchWeatherAnsyThrowable");
                        }
                    }
                }
            });
        } catch (Throwable th) {
            th.printStackTrace();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: a */
    public LocalWeatherLiveResult m2327a() throws AMapException {
        C0653fz.m2029a(this.f1378a);
        WeatherSearchQuery weatherSearchQuery = this.f1379b;
        if (weatherSearchQuery == null) {
            throw new AMapException("无效的参数 - IllegalArgumentException");
        }
        C0687hf c0687hf = new C0687hf(this.f1378a, weatherSearchQuery);
        return LocalWeatherLiveResult.createPagedResult(c0687hf.m2240f(), c0687hf.m1872d());
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: b */
    public LocalWeatherForecastResult m2330b() throws AMapException {
        C0653fz.m2029a(this.f1378a);
        WeatherSearchQuery weatherSearchQuery = this.f1379b;
        if (weatherSearchQuery == null) {
            throw new AMapException("无效的参数 - IllegalArgumentException");
        }
        C0686he c0686he = new C0686he(this.f1378a, weatherSearchQuery);
        return LocalWeatherForecastResult.createPagedResult(c0686he.m2240f(), c0686he.m1872d());
    }
}
