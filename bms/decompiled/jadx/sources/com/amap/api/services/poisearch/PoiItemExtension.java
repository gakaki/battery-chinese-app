package com.amap.api.services.poisearch;

import android.os.Parcel;
import android.os.Parcelable;

/* JADX INFO: loaded from: classes.dex */
public class PoiItemExtension implements Parcelable {
    public static final Parcelable.Creator<PoiItemExtension> CREATOR = new Parcelable.Creator<PoiItemExtension>() { // from class: com.amap.api.services.poisearch.PoiItemExtension.1
        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ PoiItemExtension createFromParcel(Parcel parcel) {
            return m4060a(parcel);
        }

        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ PoiItemExtension[] newArray(int i) {
            return m4061a(i);
        }

        /* JADX INFO: renamed from: a */
        private static PoiItemExtension m4060a(Parcel parcel) {
            return new PoiItemExtension(parcel);
        }

        /* JADX INFO: renamed from: a */
        private static PoiItemExtension[] m4061a(int i) {
            return new PoiItemExtension[i];
        }
    };

    /* JADX INFO: renamed from: a */
    private String f3449a;

    /* JADX INFO: renamed from: b */
    private String f3450b;

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public String getOpentime() {
        return this.f3449a;
    }

    public String getmRating() {
        return this.f3450b;
    }

    public PoiItemExtension(String str, String str2) {
        this.f3449a = str;
        this.f3450b = str2;
    }

    protected PoiItemExtension(Parcel parcel) {
        this.f3449a = parcel.readString();
        this.f3450b = parcel.readString();
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        parcel.writeString(this.f3449a);
        parcel.writeString(this.f3450b);
    }
}
