package com.amap.api.services.poisearch;

import android.content.Context;
import com.amap.api.col.p1093sl.C0644fq;
import com.amap.api.col.p1093sl.C0699hr;
import com.amap.api.services.core.AMapException;
import com.amap.api.services.core.LatLonPoint;
import com.amap.api.services.core.PoiItem;
import com.amap.api.services.interfaces.IPoiSearch;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class PoiSearch {
    public static final String CHINESE = "zh-CN";
    public static final String ENGLISH = "en";
    public static final String EXTENSIONS_ALL = "all";
    public static final String EXTENSIONS_BASE = "base";

    /* JADX INFO: renamed from: a */
    private IPoiSearch f3466a;

    public interface OnPoiSearchListener {
        void onPoiItemSearched(PoiItem poiItem, int i);

        void onPoiSearched(PoiResult poiResult, int i);
    }

    public PoiSearch(Context context, Query query) throws AMapException {
        this.f3466a = null;
        try {
            this.f3466a = new C0699hr(context, query);
        } catch (Exception e) {
            e.printStackTrace();
            if (e instanceof AMapException) {
                throw ((AMapException) e);
            }
        }
    }

    public void setOnPoiSearchListener(OnPoiSearchListener onPoiSearchListener) {
        IPoiSearch iPoiSearch = this.f3466a;
        if (iPoiSearch != null) {
            iPoiSearch.setOnPoiSearchListener(onPoiSearchListener);
        }
    }

    public void setLanguage(String str) {
        IPoiSearch iPoiSearch = this.f3466a;
        if (iPoiSearch != null) {
            iPoiSearch.setLanguage(str);
        }
    }

    public String getLanguage() {
        IPoiSearch iPoiSearch = this.f3466a;
        if (iPoiSearch != null) {
            return iPoiSearch.getLanguage();
        }
        return null;
    }

    public PoiResult searchPOI() throws AMapException {
        IPoiSearch iPoiSearch = this.f3466a;
        if (iPoiSearch != null) {
            return iPoiSearch.searchPOI();
        }
        return null;
    }

    public void searchPOIAsyn() {
        IPoiSearch iPoiSearch = this.f3466a;
        if (iPoiSearch != null) {
            iPoiSearch.searchPOIAsyn();
        }
    }

    public PoiItem searchPOIId(String str) throws AMapException {
        IPoiSearch iPoiSearch = this.f3466a;
        if (iPoiSearch != null) {
            return iPoiSearch.searchPOIId(str);
        }
        return null;
    }

    public void searchPOIIdAsyn(String str) {
        IPoiSearch iPoiSearch = this.f3466a;
        if (iPoiSearch != null) {
            iPoiSearch.searchPOIIdAsyn(str);
        }
    }

    public void setQuery(Query query) {
        IPoiSearch iPoiSearch = this.f3466a;
        if (iPoiSearch != null) {
            iPoiSearch.setQuery(query);
        }
    }

    public void setBound(SearchBound searchBound) {
        IPoiSearch iPoiSearch = this.f3466a;
        if (iPoiSearch != null) {
            iPoiSearch.setBound(searchBound);
        }
    }

    public Query getQuery() {
        IPoiSearch iPoiSearch = this.f3466a;
        if (iPoiSearch != null) {
            return iPoiSearch.getQuery();
        }
        return null;
    }

    public SearchBound getBound() {
        IPoiSearch iPoiSearch = this.f3466a;
        if (iPoiSearch != null) {
            return iPoiSearch.getBound();
        }
        return null;
    }

    public static class Query implements Cloneable {

        /* JADX INFO: renamed from: a */
        private String f3467a;

        /* JADX INFO: renamed from: b */
        private String f3468b;

        /* JADX INFO: renamed from: c */
        private String f3469c;

        /* JADX INFO: renamed from: d */
        private int f3470d;

        /* JADX INFO: renamed from: e */
        private int f3471e;

        /* JADX INFO: renamed from: f */
        private String f3472f;

        /* JADX INFO: renamed from: g */
        private boolean f3473g;

        /* JADX INFO: renamed from: h */
        private boolean f3474h;

        /* JADX INFO: renamed from: i */
        private String f3475i;

        /* JADX INFO: renamed from: j */
        private boolean f3476j;

        /* JADX INFO: renamed from: k */
        private LatLonPoint f3477k;

        /* JADX INFO: renamed from: l */
        private boolean f3478l;

        /* JADX INFO: renamed from: m */
        private String f3479m;

        /* JADX INFO: renamed from: a */
        private static String m4066a() {
            return "";
        }

        public String getBuilding() {
            return this.f3475i;
        }

        public String getCity() {
            return this.f3469c;
        }

        public boolean getCityLimit() {
            return this.f3473g;
        }

        public String getExtensions() {
            return this.f3479m;
        }

        public LatLonPoint getLocation() {
            return this.f3477k;
        }

        public int getPageNum() {
            return this.f3470d;
        }

        public int getPageSize() {
            return this.f3471e;
        }

        protected String getQueryLanguage() {
            return this.f3472f;
        }

        public String getQueryString() {
            return this.f3467a;
        }

        public boolean isDistanceSort() {
            return this.f3476j;
        }

        public boolean isRequireSubPois() {
            return this.f3474h;
        }

        public boolean isSpecial() {
            return this.f3478l;
        }

        public void requireSubPois(boolean z) {
            this.f3474h = z;
        }

        public void setBuilding(String str) {
            this.f3475i = str;
        }

        public void setCityLimit(boolean z) {
            this.f3473g = z;
        }

        public void setDistanceSort(boolean z) {
            this.f3476j = z;
        }

        public void setExtensions(String str) {
            this.f3479m = str;
        }

        public void setLocation(LatLonPoint latLonPoint) {
            this.f3477k = latLonPoint;
        }

        public void setPageNum(int i) {
            if (i <= 0) {
                i = 1;
            }
            this.f3470d = i;
        }

        public void setPageSize(int i) {
            if (i <= 0) {
                this.f3471e = 20;
            } else if (i > 30) {
                this.f3471e = 30;
            } else {
                this.f3471e = i;
            }
        }

        public void setSpecial(boolean z) {
            this.f3478l = z;
        }

        public Query(String str, String str2) {
            this(str, str2, null);
        }

        public Query(String str, String str2, String str3) {
            this.f3470d = 1;
            this.f3471e = 20;
            this.f3472f = "zh-CN";
            this.f3473g = false;
            this.f3474h = false;
            this.f3476j = true;
            this.f3478l = true;
            this.f3479m = "base";
            this.f3467a = str;
            this.f3468b = str2;
            this.f3469c = str3;
        }

        public void setQueryLanguage(String str) {
            if ("en".equals(str)) {
                this.f3472f = "en";
            } else {
                this.f3472f = "zh-CN";
            }
        }

        public String getCategory() {
            String str = this.f3468b;
            return (str == null || str.equals("00") || this.f3468b.equals("00|")) ? m4066a() : this.f3468b;
        }

        public boolean queryEquals(Query query) {
            if (query == null) {
                return false;
            }
            if (query == this) {
                return true;
            }
            return PoiSearch.m4065b(query.f3467a, this.f3467a) && PoiSearch.m4065b(query.f3468b, this.f3468b) && PoiSearch.m4065b(query.f3472f, this.f3472f) && PoiSearch.m4065b(query.f3469c, this.f3469c) && PoiSearch.m4065b(query.f3479m, this.f3479m) && PoiSearch.m4065b(query.f3475i, this.f3475i) && query.f3473g == this.f3473g && query.f3471e == this.f3471e && query.f3476j == this.f3476j && query.f3478l == this.f3478l;
        }

        public int hashCode() {
            String str = this.f3468b;
            int iHashCode = ((str == null ? 0 : str.hashCode()) + 31) * 31;
            String str2 = this.f3469c;
            int iHashCode2 = (((((iHashCode + (str2 == null ? 0 : str2.hashCode())) * 31) + (this.f3473g ? 1231 : 1237)) * 31) + (this.f3474h ? 1231 : 1237)) * 31;
            String str3 = this.f3472f;
            int iHashCode3 = (((((iHashCode2 + (str3 == null ? 0 : str3.hashCode())) * 31) + this.f3470d) * 31) + this.f3471e) * 31;
            String str4 = this.f3467a;
            int iHashCode4 = (iHashCode3 + (str4 == null ? 0 : str4.hashCode())) * 31;
            String str5 = this.f3475i;
            return iHashCode4 + (str5 != null ? str5.hashCode() : 0);
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (obj == null || getClass() != obj.getClass()) {
                return false;
            }
            Query query = (Query) obj;
            String str = this.f3468b;
            if (str == null) {
                if (query.f3468b != null) {
                    return false;
                }
            } else if (!str.equals(query.f3468b)) {
                return false;
            }
            String str2 = this.f3469c;
            if (str2 == null) {
                if (query.f3469c != null) {
                    return false;
                }
            } else if (!str2.equals(query.f3469c)) {
                return false;
            }
            String str3 = this.f3472f;
            if (str3 == null) {
                if (query.f3472f != null) {
                    return false;
                }
            } else if (!str3.equals(query.f3472f)) {
                return false;
            }
            if (this.f3470d != query.f3470d || this.f3471e != query.f3471e) {
                return false;
            }
            String str4 = this.f3467a;
            if (str4 == null) {
                if (query.f3467a != null) {
                    return false;
                }
            } else if (!str4.equals(query.f3467a)) {
                return false;
            }
            String str5 = this.f3475i;
            if (str5 == null) {
                if (query.f3475i != null) {
                    return false;
                }
            } else if (!str5.equals(query.f3475i)) {
                return false;
            }
            if (this.f3473g != query.f3473g || this.f3474h != query.f3474h || this.f3478l != query.f3478l) {
                return false;
            }
            String str6 = this.f3479m;
            if (str6 == null) {
                if (query.f3479m != null) {
                    return false;
                }
            } else if (!str6.equals(query.f3479m)) {
                return false;
            }
            return true;
        }

        /* JADX INFO: renamed from: clone, reason: merged with bridge method [inline-methods] */
        public Query m7797clone() {
            try {
                super.clone();
            } catch (CloneNotSupportedException e) {
                C0644fq.m1911a(e, "PoiSearch", "queryclone");
            }
            Query query = new Query(this.f3467a, this.f3468b, this.f3469c);
            query.setPageNum(this.f3470d);
            query.setPageSize(this.f3471e);
            query.setQueryLanguage(this.f3472f);
            query.setCityLimit(this.f3473g);
            query.requireSubPois(this.f3474h);
            query.setBuilding(this.f3475i);
            query.setLocation(this.f3477k);
            query.setDistanceSort(this.f3476j);
            query.setSpecial(this.f3478l);
            query.setExtensions(this.f3479m);
            return query;
        }
    }

    public static class SearchBound implements Cloneable {
        public static final String BOUND_SHAPE = "Bound";
        public static final String ELLIPSE_SHAPE = "Ellipse";
        public static final String POLYGON_SHAPE = "Polygon";
        public static final String RECTANGLE_SHAPE = "Rectangle";

        /* JADX INFO: renamed from: a */
        private LatLonPoint f3480a;

        /* JADX INFO: renamed from: b */
        private LatLonPoint f3481b;

        /* JADX INFO: renamed from: c */
        private int f3482c;

        /* JADX INFO: renamed from: d */
        private LatLonPoint f3483d;

        /* JADX INFO: renamed from: e */
        private String f3484e;

        /* JADX INFO: renamed from: f */
        private boolean f3485f;

        /* JADX INFO: renamed from: g */
        private List<LatLonPoint> f3486g;

        public LatLonPoint getCenter() {
            return this.f3483d;
        }

        public LatLonPoint getLowerLeft() {
            return this.f3480a;
        }

        public List<LatLonPoint> getPolyGonList() {
            return this.f3486g;
        }

        public int getRange() {
            return this.f3482c;
        }

        public String getShape() {
            return this.f3484e;
        }

        public LatLonPoint getUpperRight() {
            return this.f3481b;
        }

        public boolean isDistanceSort() {
            return this.f3485f;
        }

        public SearchBound(LatLonPoint latLonPoint, int i) {
            this.f3485f = true;
            this.f3484e = "Bound";
            this.f3482c = i;
            this.f3483d = latLonPoint;
        }

        public SearchBound(LatLonPoint latLonPoint, int i, boolean z) {
            this.f3484e = "Bound";
            this.f3482c = i;
            this.f3483d = latLonPoint;
            this.f3485f = z;
        }

        public SearchBound(LatLonPoint latLonPoint, LatLonPoint latLonPoint2) {
            this.f3482c = 1500;
            this.f3485f = true;
            this.f3484e = "Rectangle";
            m4067a(latLonPoint, latLonPoint2);
        }

        public SearchBound(List<LatLonPoint> list) {
            this.f3482c = 1500;
            this.f3485f = true;
            this.f3484e = "Polygon";
            this.f3486g = list;
        }

        private SearchBound(LatLonPoint latLonPoint, LatLonPoint latLonPoint2, int i, LatLonPoint latLonPoint3, String str, List<LatLonPoint> list, boolean z) {
            this.f3480a = latLonPoint;
            this.f3481b = latLonPoint2;
            this.f3482c = i;
            this.f3483d = latLonPoint3;
            this.f3484e = str;
            this.f3486g = list;
            this.f3485f = z;
        }

        /* JADX INFO: renamed from: a */
        private void m4067a(LatLonPoint latLonPoint, LatLonPoint latLonPoint2) {
            this.f3480a = latLonPoint;
            this.f3481b = latLonPoint2;
            if (latLonPoint.getLatitude() >= this.f3481b.getLatitude() || this.f3480a.getLongitude() >= this.f3481b.getLongitude()) {
                new IllegalArgumentException("invalid rect ").printStackTrace();
            }
            this.f3483d = new LatLonPoint((this.f3480a.getLatitude() + this.f3481b.getLatitude()) / 2.0d, (this.f3480a.getLongitude() + this.f3481b.getLongitude()) / 2.0d);
        }

        public int hashCode() {
            LatLonPoint latLonPoint = this.f3483d;
            int iHashCode = ((((latLonPoint == null ? 0 : latLonPoint.hashCode()) + 31) * 31) + (this.f3485f ? 1231 : 1237)) * 31;
            LatLonPoint latLonPoint2 = this.f3480a;
            int iHashCode2 = (iHashCode + (latLonPoint2 == null ? 0 : latLonPoint2.hashCode())) * 31;
            LatLonPoint latLonPoint3 = this.f3481b;
            int iHashCode3 = (iHashCode2 + (latLonPoint3 == null ? 0 : latLonPoint3.hashCode())) * 31;
            List<LatLonPoint> list = this.f3486g;
            int iHashCode4 = (((iHashCode3 + (list == null ? 0 : list.hashCode())) * 31) + this.f3482c) * 31;
            String str = this.f3484e;
            return iHashCode4 + (str != null ? str.hashCode() : 0);
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (obj == null || getClass() != obj.getClass()) {
                return false;
            }
            SearchBound searchBound = (SearchBound) obj;
            LatLonPoint latLonPoint = this.f3483d;
            if (latLonPoint == null) {
                if (searchBound.f3483d != null) {
                    return false;
                }
            } else if (!latLonPoint.equals(searchBound.f3483d)) {
                return false;
            }
            if (this.f3485f != searchBound.f3485f) {
                return false;
            }
            LatLonPoint latLonPoint2 = this.f3480a;
            if (latLonPoint2 == null) {
                if (searchBound.f3480a != null) {
                    return false;
                }
            } else if (!latLonPoint2.equals(searchBound.f3480a)) {
                return false;
            }
            LatLonPoint latLonPoint3 = this.f3481b;
            if (latLonPoint3 == null) {
                if (searchBound.f3481b != null) {
                    return false;
                }
            } else if (!latLonPoint3.equals(searchBound.f3481b)) {
                return false;
            }
            List<LatLonPoint> list = this.f3486g;
            if (list == null) {
                if (searchBound.f3486g != null) {
                    return false;
                }
            } else if (!list.equals(searchBound.f3486g)) {
                return false;
            }
            if (this.f3482c != searchBound.f3482c) {
                return false;
            }
            String str = this.f3484e;
            if (str == null) {
                if (searchBound.f3484e != null) {
                    return false;
                }
            } else if (!str.equals(searchBound.f3484e)) {
                return false;
            }
            return true;
        }

        /* JADX INFO: renamed from: clone, reason: merged with bridge method [inline-methods] */
        public SearchBound m7798clone() {
            try {
                super.clone();
            } catch (CloneNotSupportedException e) {
                C0644fq.m1911a(e, "PoiSearch", "SearchBoundClone");
            }
            return new SearchBound(this.f3480a, this.f3481b, this.f3482c, this.f3483d, this.f3484e, this.f3486g, this.f3485f);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: b */
    public static boolean m4065b(String str, String str2) {
        if (str == null && str2 == null) {
            return true;
        }
        if (str == null || str2 == null) {
            return false;
        }
        return str.equals(str2);
    }
}
