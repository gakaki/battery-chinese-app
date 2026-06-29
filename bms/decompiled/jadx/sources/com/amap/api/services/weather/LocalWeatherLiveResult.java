package com.amap.api.services.weather;

/* JADX INFO: loaded from: classes.dex */
public class LocalWeatherLiveResult {

    /* JADX INFO: renamed from: a */
    private WeatherSearchQuery f3950a;

    /* JADX INFO: renamed from: b */
    private LocalWeatherLive f3951b;

    public LocalWeatherLive getLiveResult() {
        return this.f3951b;
    }

    public WeatherSearchQuery getWeatherLiveQuery() {
        return this.f3950a;
    }

    public static LocalWeatherLiveResult createPagedResult(WeatherSearchQuery weatherSearchQuery, LocalWeatherLive localWeatherLive) {
        return new LocalWeatherLiveResult(weatherSearchQuery, localWeatherLive);
    }

    private LocalWeatherLiveResult(WeatherSearchQuery weatherSearchQuery, LocalWeatherLive localWeatherLive) {
        this.f3950a = weatherSearchQuery;
        this.f3951b = localWeatherLive;
    }
}
