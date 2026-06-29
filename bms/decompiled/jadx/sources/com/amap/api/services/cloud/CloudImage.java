package com.amap.api.services.cloud;

import android.os.Parcel;
import android.os.Parcelable;

/* JADX INFO: loaded from: classes.dex */
public class CloudImage implements Parcelable {
    public static final Parcelable.Creator<CloudImage> CREATOR = new Parcelable.Creator<CloudImage>() { // from class: com.amap.api.services.cloud.CloudImage.1
        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ CloudImage createFromParcel(Parcel parcel) {
            return m4012a(parcel);
        }

        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ CloudImage[] newArray(int i) {
            return m4013a(i);
        }

        /* JADX INFO: renamed from: a */
        private static CloudImage m4012a(Parcel parcel) {
            return new CloudImage(parcel);
        }

        /* JADX INFO: renamed from: a */
        private static CloudImage[] m4013a(int i) {
            return new CloudImage[i];
        }
    };

    /* JADX INFO: renamed from: a */
    private String f3220a;

    /* JADX INFO: renamed from: b */
    private String f3221b;

    /* JADX INFO: renamed from: c */
    private String f3222c;

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public String getId() {
        return this.f3220a;
    }

    public String getPreurl() {
        return this.f3221b;
    }

    public String getUrl() {
        return this.f3222c;
    }

    public void setId(String str) {
        this.f3220a = str;
    }

    public void setPreurl(String str) {
        this.f3221b = str;
    }

    public void setUrl(String str) {
        this.f3222c = str;
    }

    public CloudImage(String str, String str2, String str3) {
        this.f3220a = str;
        this.f3221b = str2;
        this.f3222c = str3;
    }

    public CloudImage(Parcel parcel) {
        this.f3220a = parcel.readString();
        this.f3221b = parcel.readString();
        this.f3222c = parcel.readString();
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        parcel.writeString(this.f3220a);
        parcel.writeString(this.f3221b);
        parcel.writeString(this.f3222c);
    }
}
