package com.amap.api.services.weather;

/* JADX INFO: loaded from: classes.dex */
public class LocalWeatherForecastResult {

    /* JADX INFO: renamed from: a */
    private WeatherSearchQuery f3939a;

    /* JADX INFO: renamed from: b */
    private LocalWeatherForecast f3940b;

    public LocalWeatherForecast getForecastResult() {
        return this.f3940b;
    }

    public WeatherSearchQuery getWeatherForecastQuery() {
        return this.f3939a;
    }

    public static LocalWeatherForecastResult createPagedResult(WeatherSearchQuery weatherSearchQuery, LocalWeatherForecast localWeatherForecast) {
        return new LocalWeatherForecastResult(weatherSearchQuery, localWeatherForecast);
    }

    private LocalWeatherForecastResult(WeatherSearchQuery weatherSearchQuery, LocalWeatherForecast localWeatherForecast) {
        this.f3939a = weatherSearchQuery;
        this.f3940b = localWeatherForecast;
    }
}
