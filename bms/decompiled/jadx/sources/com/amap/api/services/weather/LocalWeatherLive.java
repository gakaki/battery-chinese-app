package com.amap.api.services.weather;

import android.os.Parcel;
import android.os.Parcelable;

/* JADX INFO: loaded from: classes.dex */
public class LocalWeatherLive implements Parcelable {
    public static final Parcelable.Creator<LocalWeatherLive> CREATOR = new Parcelable.Creator<LocalWeatherLive>() { // from class: com.amap.api.services.weather.LocalWeatherLive.1
        @Override // android.os.Parcelable.Creator
        public final /* bridge */ /* synthetic */ LocalWeatherLive[] newArray(int i) {
            return null;
        }

        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ LocalWeatherLive createFromParcel(Parcel parcel) {
            return m4177a(parcel);
        }

        /* JADX INFO: renamed from: a */
        private static LocalWeatherLive m4177a(Parcel parcel) {
            return new LocalWeatherLive(parcel);
        }
    };

    /* JADX INFO: renamed from: a */
    private String f3941a;

    /* JADX INFO: renamed from: b */
    private String f3942b;

    /* JADX INFO: renamed from: c */
    private String f3943c;

    /* JADX INFO: renamed from: d */
    private String f3944d;

    /* JADX INFO: renamed from: e */
    private String f3945e;

    /* JADX INFO: renamed from: f */
    private String f3946f;

    /* JADX INFO: renamed from: g */
    private String f3947g;

    /* JADX INFO: renamed from: h */
    private String f3948h;

    /* JADX INFO: renamed from: i */
    private String f3949i;

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public String getAdCode() {
        return this.f3943c;
    }

    public String getCity() {
        return this.f3942b;
    }

    public String getHumidity() {
        return this.f3948h;
    }

    public String getProvince() {
        return this.f3941a;
    }

    public String getReportTime() {
        return this.f3949i;
    }

    public String getTemperature() {
        return this.f3945e;
    }

    public String getWeather() {
        return this.f3944d;
    }

    public String getWindDirection() {
        return this.f3946f;
    }

    public String getWindPower() {
        return this.f3947g;
    }

    public void setAdCode(String str) {
        this.f3943c = str;
    }

    public void setCity(String str) {
        this.f3942b = str;
    }

    public void setHumidity(String str) {
        this.f3948h = str;
    }

    public void setProvince(String str) {
        this.f3941a = str;
    }

    public void setReportTime(String str) {
        this.f3949i = str;
    }

    public void setTemperature(String str) {
        this.f3945e = str;
    }

    public void setWeather(String str) {
        this.f3944d = str;
    }

    public void setWindDirection(String str) {
        this.f3946f = str;
    }

    public void setWindPower(String str) {
        this.f3947g = str;
    }

    public LocalWeatherLive() {
    }

    public LocalWeatherLive(Parcel parcel) {
        this.f3941a = parcel.readString();
        this.f3942b = parcel.readString();
        this.f3943c = parcel.readString();
        this.f3944d = parcel.readString();
        this.f3945e = parcel.readString();
        this.f3946f = parcel.readString();
        this.f3947g = parcel.readString();
        this.f3948h = parcel.readString();
        this.f3949i = parcel.readString();
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        parcel.writeString(this.f3941a);
        parcel.writeString(this.f3942b);
        parcel.writeString(this.f3943c);
        parcel.writeString(this.f3944d);
        parcel.writeString(this.f3945e);
        parcel.writeString(this.f3946f);
        parcel.writeString(this.f3947g);
        parcel.writeString(this.f3948h);
        parcel.writeString(this.f3949i);
    }
}
