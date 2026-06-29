package com.amap.api.col.p1093sl;

import android.content.Context;
import com.amap.api.services.core.AMapException;
import com.amap.api.services.weather.LocalWeatherForecast;
import com.amap.api.services.weather.WeatherSearchQuery;

/* JADX INFO: renamed from: com.amap.api.col.3sl.he */
/* JADX INFO: compiled from: WeatherForecastHandler.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0686he extends AbstractC0688hg<WeatherSearchQuery, LocalWeatherForecast> {

    /* JADX INFO: renamed from: g */
    private LocalWeatherForecast f1221g;

    @Override // com.amap.api.col.p1093sl.AbstractC0688hg, com.amap.api.col.p1093sl.AbstractC0792lc
    public final /* bridge */ /* synthetic */ String getURL() {
        return super.getURL();
    }

    public C0686he(Context context, WeatherSearchQuery weatherSearchQuery) {
        super(context, weatherSearchQuery);
        this.f1221g = new LocalWeatherForecast();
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
        stringBuffer.append("&extensions=all");
        stringBuffer.append("&key=" + C0716ih.m2415f(this.f1030e));
        return stringBuffer.toString();
    }

    /* JADX INFO: Access modifiers changed from: private */
    @Override // com.amap.api.col.p1093sl.AbstractC0636fi, com.amap.api.col.p1093sl.AbstractC0635fh
    /* JADX INFO: renamed from: c, reason: merged with bridge method [inline-methods] */
    public LocalWeatherForecast mo1841a(String str) throws AMapException {
        LocalWeatherForecast localWeatherForecastM1991h = C0652fy.m1991h(str);
        this.f1221g = localWeatherForecastM1991h;
        return localWeatherForecastM1991h;
    }
}
