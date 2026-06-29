package com.amap.api.col.s;

import android.content.Context;
import android.os.Bundle;
import android.os.Handler;
import android.os.Message;
import com.amap.api.col.s.cf;
import com.amap.api.col.s.y;
import com.amap.api.services.core.AMapException;
import com.amap.api.services.interfaces.IWeatherSearch;
import com.amap.api.services.weather.LocalWeatherForecastResult;
import com.amap.api.services.weather.LocalWeatherLiveResult;
import com.amap.api.services.weather.WeatherSearch;
import com.amap.api.services.weather.WeatherSearchQuery;

/* JADX INFO: compiled from: WeatherSearchCore.java */
/* JADX INFO: loaded from: classes.dex */
public final class bu implements IWeatherSearch {
    private Context a;
    private WeatherSearchQuery b;
    private WeatherSearch.OnWeatherSearchListener c;
    private LocalWeatherLiveResult d;
    private LocalWeatherForecastResult e;
    private Handler f;

    public bu(Context context) throws AMapException {
        this.f = null;
        cg cgVarA = cf.a(context, m.a(false));
        if (cgVarA.a != cf.c.SuccessCode) {
            throw new AMapException(cgVarA.b, 1, cgVarA.b, cgVarA.a.a());
        }
        this.a = context.getApplicationContext();
        this.f = y.a();
    }

    @Override // com.amap.api.services.interfaces.IWeatherSearch
    public final WeatherSearchQuery getQuery() {
        return this.b;
    }

    @Override // com.amap.api.services.interfaces.IWeatherSearch
    public final void setQuery(WeatherSearchQuery weatherSearchQuery) {
        this.b = weatherSearchQuery;
    }

    @Override // com.amap.api.services.interfaces.IWeatherSearch
    public final void searchWeatherAsyn() {
        try {
            ax.a().a(new Runnable() { // from class: com.amap.api.col.s.bu.1
                @Override // java.lang.Runnable
                public final void run() {
                    Message messageObtainMessage = y.a().obtainMessage();
                    messageObtainMessage.arg1 = 13;
                    Bundle bundle = new Bundle();
                    if (bu.this.b == null) {
                        try {
                            throw new AMapException("无效的参数 - IllegalArgumentException");
                        } catch (AMapException e) {
                            n.a(e, "WeatherSearch", "searchWeatherAsyn");
                            return;
                        }
                    }
                    if (bu.this.b.getType() == 1) {
                        try {
                            bu.this.d = bu.this.a();
                            bundle.putInt("errorCode", 1000);
                            return;
                        } catch (AMapException e2) {
                            bundle.putInt("errorCode", e2.getErrorCode());
                            n.a(e2, "WeatherSearch", "searchWeatherAsyn");
                            return;
                        } catch (Throwable th) {
                            n.a(th, "WeatherSearch", "searchWeatherAnsyThrowable");
                            return;
                        } finally {
                            y.o oVar = new y.o();
                            messageObtainMessage.what = 1301;
                            oVar.b = bu.this.c;
                            oVar.a = bu.this.d;
                            messageObtainMessage.obj = oVar;
                            messageObtainMessage.setData(bundle);
                            bu.this.f.sendMessage(messageObtainMessage);
                        }
                    }
                    if (bu.this.b.getType() == 2) {
                        try {
                            try {
                                bu.this.e = bu.this.b();
                                bundle.putInt("errorCode", 1000);
                            } finally {
                                y.n nVar = new y.n();
                                messageObtainMessage.what = 1302;
                                nVar.b = bu.this.c;
                                nVar.a = bu.this.e;
                                messageObtainMessage.obj = nVar;
                                messageObtainMessage.setData(bundle);
                                bu.this.f.sendMessage(messageObtainMessage);
                            }
                        } catch (AMapException e3) {
                            bundle.putInt("errorCode", e3.getErrorCode());
                            n.a(e3, "WeatherSearch", "searchWeatherAsyn");
                        } catch (Throwable th2) {
                            n.a(th2, "WeatherSearch", "searchWeatherAnsyThrowable");
                        }
                    }
                }
            });
        } catch (Throwable th) {
            th.printStackTrace();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public LocalWeatherLiveResult a() throws AMapException {
        w.a(this.a);
        WeatherSearchQuery weatherSearchQuery = this.b;
        if (weatherSearchQuery == null) {
            throw new AMapException("无效的参数 - IllegalArgumentException");
        }
        bc bcVar = new bc(this.a, weatherSearchQuery);
        return LocalWeatherLiveResult.createPagedResult((WeatherSearchQuery) bcVar.c_(), bcVar.c());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public LocalWeatherForecastResult b() throws AMapException {
        w.a(this.a);
        WeatherSearchQuery weatherSearchQuery = this.b;
        if (weatherSearchQuery == null) {
            throw new AMapException("无效的参数 - IllegalArgumentException");
        }
        bb bbVar = new bb(this.a, weatherSearchQuery);
        return LocalWeatherForecastResult.createPagedResult((WeatherSearchQuery) bbVar.c_(), bbVar.c());
    }

    @Override // com.amap.api.services.interfaces.IWeatherSearch
    public final void setOnWeatherSearchListener(WeatherSearch.OnWeatherSearchListener onWeatherSearchListener) {
        this.c = onWeatherSearchListener;
    }
}
