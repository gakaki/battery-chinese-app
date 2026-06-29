package com.amap.api.maps.model;

import android.graphics.Bitmap;
import android.os.Parcel;
import android.os.Parcelable;
import com.amap.api.col.p1093sl.C0598dy;

/* JADX INFO: loaded from: classes.dex */
public final class BitmapDescriptor implements Parcelable, Cloneable {
    public static final BitmapDescriptorCreator CREATOR = new BitmapDescriptorCreator();

    /* JADX INFO: renamed from: a */
    int f3017a;

    /* JADX INFO: renamed from: b */
    int f3018b;
    protected Object mBitmap;
    private String mId;

    @Override // android.os.Parcelable
    public final int describeContents() {
        return 0;
    }

    public final int getHeight() {
        return this.f3018b;
    }

    public final String getId() {
        return this.mId;
    }

    public final int getWidth() {
        return this.f3017a;
    }

    BitmapDescriptor(Bitmap bitmap, String str) {
        this.f3017a = 0;
        this.f3018b = 0;
        if (bitmap != null) {
            try {
                this.f3017a = bitmap.getWidth();
                this.f3018b = bitmap.getHeight();
                if (bitmap.getConfig() == null) {
                    this.mBitmap = bitmap.copy(Bitmap.Config.ARGB_8888, true);
                } else {
                    this.mBitmap = bitmap.copy(bitmap.getConfig(), true);
                }
            } catch (Throwable th) {
                C0598dy.m1540a(th);
                return;
            }
        }
        this.mId = str;
    }

    private BitmapDescriptor(Bitmap bitmap, int i, int i2, String str) {
        this.f3017a = i;
        this.f3018b = i2;
        this.mBitmap = bitmap;
        this.mId = str;
    }

    /* JADX INFO: renamed from: clone, reason: merged with bridge method [inline-methods] */
    public final BitmapDescriptor m7780clone() {
        try {
            Object obj = this.mBitmap;
            return new BitmapDescriptor(((Bitmap) obj).copy(((Bitmap) obj).getConfig(), true), this.f3017a, this.f3018b, this.mId);
        } catch (Throwable th) {
            th.printStackTrace();
            C0598dy.m1540a(th);
            return null;
        }
    }

    public final Bitmap getBitmap() {
        return (Bitmap) this.mBitmap;
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i) {
        parcel.writeString(this.mId);
        parcel.writeParcelable((Bitmap) this.mBitmap, i);
        parcel.writeInt(this.f3017a);
        parcel.writeInt(this.f3018b);
    }

    public final void recycle() {
        try {
            C0598dy.m1538a((Bitmap) this.mBitmap);
        } catch (Throwable th) {
            C0598dy.m1540a(th);
        }
    }

    public final boolean equals(Object obj) {
        BitmapDescriptor bitmapDescriptor;
        Object obj2;
        Object obj3 = this.mBitmap;
        if (obj3 == null || ((Bitmap) obj3).isRecycled() || obj == null) {
            return false;
        }
        if (this == obj) {
            return true;
        }
        if (getClass() == obj.getClass() && (obj2 = (bitmapDescriptor = (BitmapDescriptor) obj).mBitmap) != null && !((Bitmap) obj2).isRecycled() && this.f3017a == bitmapDescriptor.getWidth() && this.f3018b == bitmapDescriptor.getHeight()) {
            try {
                return ((Bitmap) this.mBitmap).sameAs((Bitmap) bitmapDescriptor.mBitmap);
            } catch (Throwable th) {
                C0598dy.m1540a(th);
            }
        }
        return false;
    }

    public final int hashCode() {
        return super.hashCode();
    }
}
