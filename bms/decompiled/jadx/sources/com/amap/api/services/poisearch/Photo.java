package com.amap.api.services.poisearch;

import android.os.Parcel;
import android.os.Parcelable;

/* JADX INFO: loaded from: classes.dex */
public final class Photo implements Parcelable {
    public static final Parcelable.Creator<Photo> CREATOR = new Parcelable.Creator<Photo>() { // from class: com.amap.api.services.poisearch.Photo.1
        @Override // android.os.Parcelable.Creator
        public final /* bridge */ /* synthetic */ Photo[] newArray(int i) {
            return null;
        }

        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ Photo createFromParcel(Parcel parcel) {
            return m4059a(parcel);
        }

        /* JADX INFO: renamed from: a */
        private static Photo m4059a(Parcel parcel) {
            return new Photo(parcel);
        }
    };

    /* JADX INFO: renamed from: a */
    private String f3447a;

    /* JADX INFO: renamed from: b */
    private String f3448b;

    @Override // android.os.Parcelable
    public final int describeContents() {
        return 0;
    }

    public final String getTitle() {
        return this.f3447a;
    }

    public final String getUrl() {
        return this.f3448b;
    }

    public final void setTitle(String str) {
        this.f3447a = str;
    }

    public final void setUrl(String str) {
        this.f3448b = str;
    }

    public Photo() {
    }

    public Photo(String str, String str2) {
        this.f3447a = str;
        this.f3448b = str2;
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i) {
        parcel.writeString(this.f3447a);
        parcel.writeString(this.f3448b);
    }

    public Photo(Parcel parcel) {
        this.f3447a = parcel.readString();
        this.f3448b = parcel.readString();
    }
}
