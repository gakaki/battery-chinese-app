package com.amap.api.services.weather;

import android.os.Parcel;
import android.os.Parcelable;

/* JADX INFO: loaded from: classes.dex */
public class LocalDayWeatherForecast implements Parcelable {
    public static final Parcelable.Creator<LocalDayWeatherForecast> CREATOR = new Parcelable.Creator<LocalDayWeatherForecast>() { // from class: com.amap.api.services.weather.LocalDayWeatherForecast.1
        @Override // android.os.Parcelable.Creator
        public final /* bridge */ /* synthetic */ LocalDayWeatherForecast[] newArray(int i) {
            return null;
        }

        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ LocalDayWeatherForecast createFromParcel(Parcel parcel) {
            return m4175a(parcel);
        }

        /* JADX INFO: renamed from: a */
        private static LocalDayWeatherForecast m4175a(Parcel parcel) {
            return new LocalDayWeatherForecast(parcel);
        }
    };

    /* JADX INFO: renamed from: a */
    private String f3924a;

    /* JADX INFO: renamed from: b */
    private String f3925b;

    /* JADX INFO: renamed from: c */
    private String f3926c;

    /* JADX INFO: renamed from: d */
    private String f3927d;

    /* JADX INFO: renamed from: e */
    private String f3928e;

    /* JADX INFO: renamed from: f */
    private String f3929f;

    /* JADX INFO: renamed from: g */
    private String f3930g;

    /* JADX INFO: renamed from: h */
    private String f3931h;

    /* JADX INFO: renamed from: i */
    private String f3932i;

    /* JADX INFO: renamed from: j */
    private String f3933j;

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public String getDate() {
        return this.f3924a;
    }

    public String getDayTemp() {
        return this.f3928e;
    }

    public String getDayWeather() {
        return this.f3926c;
    }

    public String getDayWindDirection() {
        return this.f3930g;
    }

    public String getDayWindPower() {
        return this.f3932i;
    }

    public String getNightTemp() {
        return this.f3929f;
    }

    public String getNightWeather() {
        return this.f3927d;
    }

    public String getNightWindDirection() {
        return this.f3931h;
    }

    public String getNightWindPower() {
        return this.f3933j;
    }

    public String getWeek() {
        return this.f3925b;
    }

    public void setDate(String str) {
        this.f3924a = str;
    }

    public void setDayTemp(String str) {
        this.f3928e = str;
    }

    public void setDayWeather(String str) {
        this.f3926c = str;
    }

    public void setDayWindDirection(String str) {
        this.f3930g = str;
    }

    public void setDayWindPower(String str) {
        this.f3932i = str;
    }

    public void setNightTemp(String str) {
        this.f3929f = str;
    }

    public void setNightWeather(String str) {
        this.f3927d = str;
    }

    public void setNightWindDirection(String str) {
        this.f3931h = str;
    }

    public void setNightWindPower(String str) {
        this.f3933j = str;
    }

    public void setWeek(String str) {
        this.f3925b = str;
    }

    public LocalDayWeatherForecast() {
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        parcel.writeString(this.f3924a);
        parcel.writeString(this.f3925b);
        parcel.writeString(this.f3926c);
        parcel.writeString(this.f3927d);
        parcel.writeString(this.f3928e);
        parcel.writeString(this.f3929f);
        parcel.writeString(this.f3930g);
        parcel.writeString(this.f3931h);
        parcel.writeString(this.f3932i);
        parcel.writeString(this.f3933j);
    }

    public LocalDayWeatherForecast(Parcel parcel) {
        this.f3924a = parcel.readString();
        this.f3925b = parcel.readString();
        this.f3926c = parcel.readString();
        this.f3927d = parcel.readString();
        this.f3928e = parcel.readString();
        this.f3929f = parcel.readString();
        this.f3930g = parcel.readString();
        this.f3931h = parcel.readString();
        this.f3932i = parcel.readString();
        this.f3933j = parcel.readString();
    }
}
