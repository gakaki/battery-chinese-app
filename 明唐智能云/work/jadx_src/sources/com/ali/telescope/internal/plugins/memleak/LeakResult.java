package com.ali.telescope.internal.plugins.memleak;

import android.os.Parcel;
import android.os.Parcelable;

/* JADX INFO: loaded from: classes.dex */
public class LeakResult implements Parcelable {
    public static final Parcelable.Creator<LeakResult> CREATOR = new Parcelable.Creator<LeakResult>() { // from class: com.ali.telescope.internal.plugins.memleak.LeakResult.1
        @Override // android.os.Parcelable.Creator
        /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
        public LeakResult createFromParcel(Parcel parcel) {
            return new LeakResult(parcel);
        }

        @Override // android.os.Parcelable.Creator
        /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
        public LeakResult[] newArray(int i) {
            return new LeakResult[i];
        }
    };
    public boolean hasLeak;
    public LeakItem[] leakList;

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public LeakResult() {
    }

    protected LeakResult(Parcel parcel) {
        this.leakList = (LeakItem[]) parcel.createTypedArray(LeakItem.CREATOR);
        this.hasLeak = parcel.readByte() != 0;
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        parcel.writeTypedArray(this.leakList, i);
        parcel.writeByte(this.hasLeak ? (byte) 1 : (byte) 0);
    }

    LeakResult resolve() {
        LeakItem[] leakItemArr;
        if (this.hasLeak && (leakItemArr = this.leakList) != null) {
            for (LeakItem leakItem : leakItemArr) {
                if (leakItem.keyBytes != null) {
                    leakItem.key = new String(leakItem.keyBytes);
                }
                if (leakItem.leakTrace != null && leakItem.leakTrace.length > 0) {
                    leakItem.leakClass = leakItem.leakTrace[leakItem.leakTrace.length - 1];
                } else {
                    leakItem.leakClass = "";
                }
            }
        }
        return this;
    }

    public String toString() {
        StringBuilder sb = new StringBuilder();
        if (this.hasLeak) {
            sb.append("memory has leak\n");
            LeakItem[] leakItemArr = this.leakList;
            if (leakItemArr != null) {
                for (LeakItem leakItem : leakItemArr) {
                    sb.append("leak item :\n");
                    if (leakItem.leakTrace != null) {
                        for (String str : leakItem.leakTrace) {
                            sb.append(str + "\n");
                        }
                    }
                    if (leakItem.keyBytes != null) {
                        sb.append("key: " + new String(leakItem.keyBytes) + "\n");
                    }
                    sb.append("leak class: " + leakItem.leakClass);
                }
            }
        } else {
            sb.append("no memory leak found");
        }
        return sb.toString();
    }

    public static class LeakItem implements Parcelable {
        public static final Parcelable.Creator<LeakItem> CREATOR = new Parcelable.Creator<LeakItem>() { // from class: com.ali.telescope.internal.plugins.memleak.LeakResult.LeakItem.1
            @Override // android.os.Parcelable.Creator
            /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
            public LeakItem createFromParcel(Parcel parcel) {
                return new LeakItem(parcel);
            }

            @Override // android.os.Parcelable.Creator
            /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
            public LeakItem[] newArray(int i) {
                return new LeakItem[i];
            }
        };
        public String key;
        private byte[] keyBytes;
        public String leakClass;
        public String[] leakTrace;

        @Override // android.os.Parcelable
        public int describeContents() {
            return 0;
        }

        public LeakItem() {
        }

        protected LeakItem(Parcel parcel) {
            this.leakTrace = parcel.createStringArray();
            this.key = parcel.readString();
            this.keyBytes = parcel.createByteArray();
            this.leakClass = parcel.readString();
        }

        @Override // android.os.Parcelable
        public void writeToParcel(Parcel parcel, int i) {
            parcel.writeStringArray(this.leakTrace);
            parcel.writeString(this.key);
            parcel.writeByteArray(this.keyBytes);
            parcel.writeString(this.leakClass);
        }
    }
}
