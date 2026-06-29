package com.amap.api.services.weather;

import android.os.Parcel;
import android.os.Parcelable;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class LocalWeatherForecast implements Parcelable {
    public static final Parcelable.Creator<LocalWeatherForecast> CREATOR = new Parcelable.Creator<LocalWeatherForecast>() { // from class: com.amap.api.services.weather.LocalWeatherForecast.1
        @Override // android.os.Parcelable.Creator
        public final /* bridge */ /* synthetic */ LocalWeatherForecast[] newArray(int i) {
            return null;
        }

        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ LocalWeatherForecast createFromParcel(Parcel parcel) {
            return m4176a(parcel);
        }

        /* JADX INFO: renamed from: a */
        private static LocalWeatherForecast m4176a(Parcel parcel) {
            return new LocalWeatherForecast(parcel);
        }
    };

    /* JADX INFO: renamed from: a */
    private String f3934a;

    /* JADX INFO: renamed from: b */
    private String f3935b;

    /* JADX INFO: renamed from: c */
    private String f3936c;

    /* JADX INFO: renamed from: d */
    private String f3937d;

    /* JADX INFO: renamed from: e */
    private List<LocalDayWeatherForecast> f3938e;

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public String getAdCode() {
        return this.f3936c;
    }

    public String getCity() {
        return this.f3935b;
    }

    public String getProvince() {
        return this.f3934a;
    }

    public String getReportTime() {
        return this.f3937d;
    }

    public List<LocalDayWeatherForecast> getWeatherForecast() {
        return this.f3938e;
    }

    public void setAdCode(String str) {
        this.f3936c = str;
    }

    public void setCity(String str) {
        this.f3935b = str;
    }

    public void setProvince(String str) {
        this.f3934a = str;
    }

    public void setReportTime(String str) {
        this.f3937d = str;
    }

    public void setWeatherForecast(List<LocalDayWeatherForecast> list) {
        this.f3938e = list;
    }

    public LocalWeatherForecast() {
        this.f3938e = new ArrayList();
    }

    public LocalWeatherForecast(Parcel parcel) {
        this.f3938e = new ArrayList();
        this.f3934a = parcel.readString();
        this.f3935b = parcel.readString();
        this.f3936c = parcel.readString();
        this.f3937d = parcel.readString();
        this.f3938e = parcel.readArrayList(LocalWeatherForecast.class.getClassLoader());
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        parcel.writeString(this.f3934a);
        parcel.writeString(this.f3935b);
        parcel.writeString(this.f3936c);
        parcel.writeString(this.f3937d);
        parcel.writeList(this.f3938e);
    }
}
