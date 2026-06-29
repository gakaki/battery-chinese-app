package com.amap.api.maps.model;

import android.os.Parcel;
import android.os.Parcelable;

/* JADX INFO: renamed from: com.amap.api.maps.model.b */
/* JADX INFO: compiled from: TileCreator.java */
/* JADX INFO: loaded from: classes.dex */
final class C0916b implements Parcelable.Creator<Tile> {
    C0916b() {
    }

    @Override // android.os.Parcelable.Creator
    public final /* synthetic */ Tile createFromParcel(Parcel parcel) {
        return m3917a(parcel);
    }

    @Override // android.os.Parcelable.Creator
    public final /* synthetic */ Tile[] newArray(int i) {
        return m3918a(i);
    }

    /* JADX INFO: renamed from: a */
    private static Tile m3917a(Parcel parcel) {
        return new Tile(parcel.readInt(), parcel.readInt(), parcel.readInt(), parcel.createByteArray(), parcel.readInt() == 1);
    }

    /* JADX INFO: renamed from: a */
    private static Tile[] m3918a(int i) {
        return new Tile[i];
    }
}
