package com.amap.api.col.s;

import android.content.Context;
import com.amap.api.services.core.AMapException;
import com.amap.api.services.weather.LocalWeatherForecast;
import com.amap.api.services.weather.WeatherSearchQuery;

/* JADX INFO: compiled from: WeatherForecastHandler.java */
/* JADX INFO: loaded from: classes.dex */
public final class bb extends bd<WeatherSearchQuery, LocalWeatherForecast> {
    private LocalWeatherForecast g;

    @Override // com.amap.api.col.s.bd, com.amap.api.col.s.dz
    public final /* bridge */ /* synthetic */ String b() {
        return super.b();
    }

    /* JADX WARN: Type inference failed for: r0v0, types: [com.amap.api.services.weather.WeatherSearchQuery, java.lang.Object] */
    @Override // com.amap.api.col.s.bd
    public final /* bridge */ /* synthetic */ WeatherSearchQuery c_() {
        return super.c_();
    }

    public bb(Context context, WeatherSearchQuery weatherSearchQuery) {
        super(context, weatherSearchQuery);
        this.g = new LocalWeatherForecast();
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.amap.api.col.s.f, com.amap.api.col.s.e
    protected final String a_() {
        StringBuffer stringBuffer = new StringBuffer();
        stringBuffer.append("output=json");
        String city = ((WeatherSearchQuery) this.b).getCity();
        if (!v.i(city)) {
            String strB = b(city);
            stringBuffer.append("&city=");
            stringBuffer.append(strB);
        }
        stringBuffer.append("&extensions=all");
        stringBuffer.append("&key=" + bw.f(this.e));
        return stringBuffer.toString();
    }

    /* JADX INFO: Access modifiers changed from: private */
    @Override // com.amap.api.col.s.f, com.amap.api.col.s.e
    /* JADX INFO: renamed from: c, reason: merged with bridge method [inline-methods] */
    public LocalWeatherForecast a(String str) throws AMapException {
        LocalWeatherForecast localWeatherForecastH = v.h(str);
        this.g = localWeatherForecastH;
        return localWeatherForecastH;
    }
}
