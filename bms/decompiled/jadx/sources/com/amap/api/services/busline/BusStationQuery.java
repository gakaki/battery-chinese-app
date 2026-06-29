package com.amap.api.services.busline;

import com.amap.api.col.p1093sl.C0644fq;

/* JADX INFO: loaded from: classes.dex */
public class BusStationQuery implements Cloneable {

    /* JADX INFO: renamed from: a */
    private String f3210a;

    /* JADX INFO: renamed from: b */
    private String f3211b;

    /* JADX INFO: renamed from: c */
    private int f3212c = 20;

    /* JADX INFO: renamed from: d */
    private int f3213d = 1;

    public String getCity() {
        return this.f3211b;
    }

    public int getPageNumber() {
        return this.f3213d;
    }

    public int getPageSize() {
        return this.f3212c;
    }

    public String getQueryString() {
        return this.f3210a;
    }

    public void setCity(String str) {
        this.f3211b = str;
    }

    public void setPageNumber(int i) {
        if (i <= 0) {
            i = 1;
        }
        this.f3213d = i;
    }

    public void setPageSize(int i) {
        this.f3212c = i;
    }

    public void setQueryString(String str) {
        this.f3210a = str;
    }

    public BusStationQuery(String str, String str2) {
        this.f3210a = str;
        this.f3211b = str2;
        if (m4010a()) {
            return;
        }
        new IllegalArgumentException("Empty query").printStackTrace();
    }

    /* JADX INFO: renamed from: a */
    private boolean m4010a() {
        return !C0644fq.m1912a(this.f3210a);
    }

    /* JADX INFO: renamed from: clone, reason: merged with bridge method [inline-methods] */
    public BusStationQuery m7793clone() {
        BusStationQuery busStationQuery = new BusStationQuery(this.f3210a, this.f3211b);
        busStationQuery.setPageNumber(this.f3213d);
        busStationQuery.setPageSize(this.f3212c);
        return busStationQuery;
    }

    public int hashCode() {
        String str = this.f3211b;
        int iHashCode = ((((((str == null ? 0 : str.hashCode()) + 31) * 31) + this.f3213d) * 31) + this.f3212c) * 31;
        String str2 = this.f3210a;
        return iHashCode + (str2 != null ? str2.hashCode() : 0);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj == null || getClass() != obj.getClass()) {
            return false;
        }
        BusStationQuery busStationQuery = (BusStationQuery) obj;
        String str = this.f3211b;
        if (str == null) {
            if (busStationQuery.f3211b != null) {
                return false;
            }
        } else if (!str.equals(busStationQuery.f3211b)) {
            return false;
        }
        if (this.f3213d != busStationQuery.f3213d || this.f3212c != busStationQuery.f3212c) {
            return false;
        }
        String str2 = this.f3210a;
        if (str2 == null) {
            if (busStationQuery.f3210a != null) {
                return false;
            }
        } else if (!str2.equals(busStationQuery.f3210a)) {
            return false;
        }
        return true;
    }

    public boolean weakEquals(BusStationQuery busStationQuery) {
        if (this == busStationQuery) {
            return true;
        }
        if (busStationQuery == null) {
            return false;
        }
        String str = this.f3211b;
        if (str == null) {
            if (busStationQuery.f3211b != null) {
                return false;
            }
        } else if (!str.equals(busStationQuery.f3211b)) {
            return false;
        }
        if (this.f3212c != busStationQuery.f3212c) {
            return false;
        }
        String str2 = this.f3210a;
        if (str2 == null) {
            if (busStationQuery.f3210a != null) {
                return false;
            }
        } else if (!str2.equals(busStationQuery.f3210a)) {
            return false;
        }
        return true;
    }
}
