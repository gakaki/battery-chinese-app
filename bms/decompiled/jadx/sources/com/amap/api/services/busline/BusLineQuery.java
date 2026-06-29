package com.amap.api.services.busline;

/* JADX INFO: loaded from: classes.dex */
public class BusLineQuery implements Cloneable {

    /* JADX INFO: renamed from: a */
    private String f3191a;

    /* JADX INFO: renamed from: b */
    private String f3192b;

    /* JADX INFO: renamed from: e */
    private SearchType f3195e;

    /* JADX INFO: renamed from: c */
    private int f3193c = 20;

    /* JADX INFO: renamed from: d */
    private int f3194d = 1;

    /* JADX INFO: renamed from: f */
    private String f3196f = "base";

    public enum SearchType {
        BY_LINE_ID,
        BY_LINE_NAME
    }

    public SearchType getCategory() {
        return this.f3195e;
    }

    public String getCity() {
        return this.f3192b;
    }

    public String getExtensions() {
        return this.f3196f;
    }

    public int getPageNumber() {
        return this.f3194d;
    }

    public int getPageSize() {
        return this.f3193c;
    }

    public String getQueryString() {
        return this.f3191a;
    }

    public void setCategory(SearchType searchType) {
        this.f3195e = searchType;
    }

    public void setCity(String str) {
        this.f3192b = str;
    }

    public void setExtensions(String str) {
        this.f3196f = str;
    }

    public void setPageNumber(int i) {
        if (i <= 0) {
            i = 1;
        }
        this.f3194d = i;
    }

    public void setPageSize(int i) {
        this.f3193c = i;
    }

    public void setQueryString(String str) {
        this.f3191a = str;
    }

    public BusLineQuery(String str, SearchType searchType, String str2) {
        this.f3191a = str;
        this.f3195e = searchType;
        this.f3192b = str2;
    }

    /* JADX INFO: renamed from: clone, reason: merged with bridge method [inline-methods] */
    public BusLineQuery m7792clone() {
        BusLineQuery busLineQuery = new BusLineQuery(this.f3191a, this.f3195e, this.f3192b);
        busLineQuery.setPageNumber(this.f3194d);
        busLineQuery.setPageSize(this.f3193c);
        busLineQuery.setExtensions(this.f3196f);
        return busLineQuery;
    }

    public boolean weakEquals(BusLineQuery busLineQuery) {
        if (this == busLineQuery) {
            return true;
        }
        if (busLineQuery == null) {
            return false;
        }
        if (this.f3191a == null) {
            if (busLineQuery.getQueryString() != null) {
                return false;
            }
        } else if (!busLineQuery.getQueryString().equals(this.f3191a)) {
            return false;
        }
        if (this.f3192b == null) {
            if (busLineQuery.getCity() != null) {
                return false;
            }
        } else if (!busLineQuery.getCity().equals(this.f3192b)) {
            return false;
        }
        return this.f3193c == busLineQuery.getPageSize() && busLineQuery.getCategory().compareTo(this.f3195e) == 0;
    }

    public int hashCode() {
        SearchType searchType = this.f3195e;
        int iHashCode = ((searchType == null ? 0 : searchType.hashCode()) + 31) * 31;
        String str = this.f3192b;
        int iHashCode2 = (((((iHashCode + (str == null ? 0 : str.hashCode())) * 31) + this.f3194d) * 31) + this.f3193c) * 31;
        String str2 = this.f3191a;
        int iHashCode3 = (iHashCode2 + (str2 == null ? 0 : str2.hashCode())) * 31;
        String str3 = this.f3196f;
        return iHashCode3 + (str3 != null ? str3.hashCode() : 0);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj == null || getClass() != obj.getClass()) {
            return false;
        }
        BusLineQuery busLineQuery = (BusLineQuery) obj;
        if (this.f3195e != busLineQuery.f3195e) {
            return false;
        }
        String str = this.f3192b;
        if (str == null) {
            if (busLineQuery.f3192b != null) {
                return false;
            }
        } else if (!str.equals(busLineQuery.f3192b)) {
            return false;
        }
        if (this.f3194d != busLineQuery.f3194d || this.f3193c != busLineQuery.f3193c) {
            return false;
        }
        String str2 = this.f3191a;
        if (str2 == null) {
            if (busLineQuery.f3191a != null) {
                return false;
            }
        } else if (!str2.equals(busLineQuery.f3191a)) {
            return false;
        }
        String str3 = this.f3196f;
        if (str3 == null) {
            if (busLineQuery.f3196f != null) {
                return false;
            }
        } else if (!str3.equals(busLineQuery.f3196f)) {
            return false;
        }
        return true;
    }
}
