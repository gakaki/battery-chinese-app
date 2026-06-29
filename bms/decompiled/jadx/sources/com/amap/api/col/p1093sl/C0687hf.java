package com.amap.api.col.p1093sl;

import android.content.Context;
import com.amap.api.services.core.AMapException;
import com.amap.api.services.weather.LocalWeatherLive;
import com.amap.api.services.weather.WeatherSearchQuery;

/* JADX INFO: renamed from: com.amap.api.col.3sl.hf */
/* JADX INFO: compiled from: WeatherLiveHandler.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0687hf extends AbstractC0688hg<WeatherSearchQuery, LocalWeatherLive> {

    /* JADX INFO: renamed from: g */
    private LocalWeatherLive f1222g;

    @Override // com.amap.api.col.p1093sl.AbstractC0688hg, com.amap.api.col.p1093sl.AbstractC0792lc
    public final /* bridge */ /* synthetic */ String getURL() {
        return super.getURL();
    }

    public C0687hf(Context context, WeatherSearchQuery weatherSearchQuery) {
        super(context, weatherSearchQuery);
        this.f1222g = new LocalWeatherLive();
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.amap.api.col.p1093sl.AbstractC0636fi, com.amap.api.col.p1093sl.AbstractC0635fh
    /* JADX INFO: renamed from: c */
    protected final String mo1842c() {
        StringBuffer stringBuffer = new StringBuffer("output=json");
        String city = ((WeatherSearchQuery) this.f1027b).getCity();
        if (!C0652fy.m1995i(city)) {
            stringBuffer.append("&city=").append(m1874b(city));
        }
        stringBuffer.append("&extensions=base");
        stringBuffer.append("&key=" + C0716ih.m2415f(this.f1030e));
        return stringBuffer.toString();
    }

    /* JADX INFO: Access modifiers changed from: private */
    @Override // com.amap.api.col.p1093sl.AbstractC0636fi, com.amap.api.col.p1093sl.AbstractC0635fh
    /* JADX INFO: renamed from: c, reason: merged with bridge method [inline-methods] */
    public LocalWeatherLive mo1841a(String str) throws AMapException {
        LocalWeatherLive localWeatherLiveM1988g = C0652fy.m1988g(str);
        this.f1222g = localWeatherLiveM1988g;
        return localWeatherLiveM1988g;
    }
}
