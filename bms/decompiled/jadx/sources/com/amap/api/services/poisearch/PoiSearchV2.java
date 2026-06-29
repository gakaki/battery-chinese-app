package com.amap.api.services.poisearch;

import android.content.Context;
import com.amap.api.col.p1093sl.C0644fq;
import com.amap.api.col.p1093sl.C0700hs;
import com.amap.api.services.core.AMapException;
import com.amap.api.services.core.LatLonPoint;
import com.amap.api.services.core.PoiItemV2;
import com.amap.api.services.interfaces.IPoiSearchV2;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class PoiSearchV2 {
    public static final String CHINESE = "zh-CN";
    public static final String ENGLISH = "en";

    /* JADX INFO: renamed from: a */
    private IPoiSearchV2 f3487a;

    public interface OnPoiSearchListener {
        void onPoiItemSearched(PoiItemV2 poiItemV2, int i);

        void onPoiSearched(PoiResultV2 poiResultV2, int i);
    }

    public enum PremiumType {
        DEFAULT(""),
        ENTIRETY("entirety_poi");


        /* JADX INFO: renamed from: a */
        private final String f3489a;

        /* JADX INFO: renamed from: a */
        final String m4071a() {
            return this.f3489a;
        }

        PremiumType(String str) {
            this.f3489a = str;
        }

        /* JADX INFO: renamed from: a */
        static PremiumType m4070a(String str) {
            PremiumType premiumType = DEFAULT;
            if (str.equals(premiumType.m4071a())) {
                return premiumType;
            }
            PremiumType premiumType2 = ENTIRETY;
            return str.equals(premiumType2.m4071a()) ? premiumType2 : premiumType;
        }
    }

    public PoiSearchV2(Context context, Query query) throws AMapException {
        this.f3487a = null;
        try {
            this.f3487a = new C0700hs(context, query);
        } catch (Exception e) {
            e.printStackTrace();
            if (e instanceof AMapException) {
                throw ((AMapException) e);
            }
        }
    }

    public void setOnPoiSearchListener(OnPoiSearchListener onPoiSearchListener) {
        IPoiSearchV2 iPoiSearchV2 = this.f3487a;
        if (iPoiSearchV2 != null) {
            iPoiSearchV2.setOnPoiSearchListener(onPoiSearchListener);
        }
    }

    public PoiResultV2 searchPOI() throws AMapException {
        IPoiSearchV2 iPoiSearchV2 = this.f3487a;
        if (iPoiSearchV2 != null) {
            return iPoiSearchV2.searchPOI();
        }
        return null;
    }

    public void searchPOIAsyn() {
        IPoiSearchV2 iPoiSearchV2 = this.f3487a;
        if (iPoiSearchV2 != null) {
            iPoiSearchV2.searchPOIAsyn();
        }
    }

    public PoiItemV2 searchPOIId(String str) throws AMapException {
        IPoiSearchV2 iPoiSearchV2 = this.f3487a;
        if (iPoiSearchV2 != null) {
            return iPoiSearchV2.searchPOIId(str);
        }
        return null;
    }

    public void searchPOIIdAsyn(String str) {
        IPoiSearchV2 iPoiSearchV2 = this.f3487a;
        if (iPoiSearchV2 != null) {
            iPoiSearchV2.searchPOIIdAsyn(str);
        }
    }

    public void setQuery(Query query) {
        IPoiSearchV2 iPoiSearchV2 = this.f3487a;
        if (iPoiSearchV2 != null) {
            iPoiSearchV2.setQuery(query);
        }
    }

    public void setBound(SearchBound searchBound) {
        IPoiSearchV2 iPoiSearchV2 = this.f3487a;
        if (iPoiSearchV2 != null) {
            iPoiSearchV2.setBound(searchBound);
        }
    }

    public Query getQuery() {
        IPoiSearchV2 iPoiSearchV2 = this.f3487a;
        if (iPoiSearchV2 != null) {
            return iPoiSearchV2.getQuery();
        }
        return null;
    }

    public SearchBound getBound() {
        IPoiSearchV2 iPoiSearchV2 = this.f3487a;
        if (iPoiSearchV2 != null) {
            return iPoiSearchV2.getBound();
        }
        return null;
    }

    public static class ShowFields {
        public static final int ALL = -1;
        public static final int BUSINESS = 2;
        public static final int CHILDREN = 1;
        public static final int DEFAULT = 0;
        public static final int INDOOR = 4;
        public static final int NAVI = 8;
        public static final int PHOTOS = 16;
        public int value;

        public int getValue() {
            return this.value;
        }

        public void setValue(int i) {
            this.value = i;
        }

        ShowFields() {
            this.value = 0;
        }

        public ShowFields(int i) {
            this.value = i;
        }
    }

    public static class Query implements Cloneable {

        /* JADX INFO: renamed from: a */
        private String f3490a;

        /* JADX INFO: renamed from: b */
        private String f3491b;

        /* JADX INFO: renamed from: c */
        private String f3492c;

        /* JADX INFO: renamed from: d */
        private int f3493d;

        /* JADX INFO: renamed from: e */
        private int f3494e;

        /* JADX INFO: renamed from: f */
        private String f3495f;

        /* JADX INFO: renamed from: g */
        private boolean f3496g;

        /* JADX INFO: renamed from: h */
        private String f3497h;

        /* JADX INFO: renamed from: i */
        private boolean f3498i;

        /* JADX INFO: renamed from: j */
        private LatLonPoint f3499j;

        /* JADX INFO: renamed from: k */
        private boolean f3500k;

        /* JADX INFO: renamed from: l */
        private String f3501l;

        /* JADX INFO: renamed from: m */
        private String f3502m;

        /* JADX INFO: renamed from: n */
        private ShowFields f3503n;

        /* JADX INFO: renamed from: a */
        private static String m4072a() {
            return "";
        }

        public String getBuilding() {
            return this.f3497h;
        }

        public String getChannel() {
            return this.f3501l;
        }

        public String getCity() {
            return this.f3492c;
        }

        public boolean getCityLimit() {
            return this.f3496g;
        }

        public LatLonPoint getLocation() {
            return this.f3499j;
        }

        public int getPageNum() {
            return this.f3493d;
        }

        public int getPageSize() {
            return this.f3494e;
        }

        public String getPremium() {
            return this.f3502m;
        }

        protected String getQueryLanguage() {
            return this.f3495f;
        }

        public String getQueryString() {
            return this.f3490a;
        }

        public ShowFields getShowFields() {
            return this.f3503n;
        }

        public boolean isDistanceSort() {
            return this.f3498i;
        }

        public boolean isSpecial() {
            return this.f3500k;
        }

        public void setBuilding(String str) {
            this.f3497h = str;
        }

        public void setChannel(String str) {
            this.f3501l = str;
        }

        public void setCityLimit(boolean z) {
            this.f3496g = z;
        }

        public void setDistanceSort(boolean z) {
            this.f3498i = z;
        }

        public void setLocation(LatLonPoint latLonPoint) {
            this.f3499j = latLonPoint;
        }

        public void setPageNum(int i) {
            if (i <= 0) {
                i = 1;
            }
            this.f3493d = i;
        }

        public void setPageSize(int i) {
            if (i <= 0) {
                this.f3494e = 20;
            } else if (i > 30) {
                this.f3494e = 30;
            } else {
                this.f3494e = i;
            }
        }

        public void setSpecial(boolean z) {
            this.f3500k = z;
        }

        public Query(String str, String str2) {
            this(str, str2, null);
        }

        public Query(String str, String str2, String str3) {
            this.f3493d = 1;
            this.f3494e = 20;
            this.f3495f = "zh-CN";
            this.f3496g = false;
            this.f3498i = true;
            this.f3500k = true;
            this.f3502m = PremiumType.DEFAULT.m4071a();
            this.f3503n = new ShowFields();
            this.f3490a = str;
            this.f3491b = str2;
            this.f3492c = str3;
        }

        public void setQueryLanguage(String str) {
            if ("en".equals(str)) {
                this.f3495f = "en";
            } else {
                this.f3495f = "zh-CN";
            }
        }

        public String getCategory() {
            String str = this.f3491b;
            return (str == null || str.equals("00") || this.f3491b.equals("00|")) ? m4072a() : this.f3491b;
        }

        public void setShowFields(ShowFields showFields) {
            if (showFields == null) {
                this.f3503n = new ShowFields();
            } else {
                this.f3503n = showFields;
            }
        }

        public void setPremium(PremiumType premiumType) {
            if (premiumType == null) {
                return;
            }
            this.f3502m = premiumType.m4071a();
        }

        public boolean queryEquals(Query query) {
            if (query == null) {
                return false;
            }
            if (query == this) {
                return true;
            }
            return PoiSearchV2.m4069b(query.f3490a, this.f3490a) && PoiSearchV2.m4069b(query.f3491b, this.f3491b) && PoiSearchV2.m4069b(query.f3495f, this.f3495f) && PoiSearchV2.m4069b(query.f3492c, this.f3492c) && PoiSearchV2.m4069b(query.f3497h, this.f3497h) && PoiSearchV2.m4069b(query.f3501l, this.f3501l) && PoiSearchV2.m4069b(query.f3502m, this.f3502m) && query.f3496g == this.f3496g && query.f3494e == this.f3494e && query.f3498i == this.f3498i && query.f3500k == this.f3500k && query.f3503n.value == this.f3503n.value;
        }

        public int hashCode() {
            String str = this.f3491b;
            int iHashCode = ((str == null ? 0 : str.hashCode()) + 31) * 31;
            String str2 = this.f3501l;
            int iHashCode2 = (iHashCode + (str2 == null ? 0 : str2.hashCode())) * 31;
            String str3 = this.f3502m;
            int iHashCode3 = (iHashCode2 + (str3 == null ? 0 : str3.hashCode())) * 31;
            String str4 = this.f3492c;
            int iHashCode4 = (((iHashCode3 + (str4 == null ? 0 : str4.hashCode())) * 31) + (this.f3496g ? 1231 : 1237)) * 31;
            String str5 = this.f3495f;
            int iHashCode5 = (((((iHashCode4 + (str5 == null ? 0 : str5.hashCode())) * 31) + this.f3493d) * 31) + this.f3494e) * 31;
            String str6 = this.f3490a;
            int iHashCode6 = (iHashCode5 + (str6 == null ? 0 : str6.hashCode())) * 31;
            String str7 = this.f3497h;
            return ((iHashCode6 + (str7 != null ? str7.hashCode() : 0)) * 31) + (this.f3503n.value % 1024);
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (obj == null || getClass() != obj.getClass()) {
                return false;
            }
            Query query = (Query) obj;
            String str = this.f3491b;
            if (str == null) {
                if (query.f3491b != null) {
                    return false;
                }
            } else if (!str.equals(query.f3491b)) {
                return false;
            }
            String str2 = this.f3492c;
            if (str2 == null) {
                if (query.f3492c != null) {
                    return false;
                }
            } else if (!str2.equals(query.f3492c)) {
                return false;
            }
            String str3 = this.f3495f;
            if (str3 == null) {
                if (query.f3495f != null) {
                    return false;
                }
            } else if (!str3.equals(query.f3495f)) {
                return false;
            }
            if (this.f3493d != query.f3493d || this.f3494e != query.f3494e) {
                return false;
            }
            String str4 = this.f3490a;
            if (str4 == null) {
                if (query.f3490a != null) {
                    return false;
                }
            } else if (!str4.equals(query.f3490a)) {
                return false;
            }
            String str5 = this.f3501l;
            if (str5 == null) {
                if (query.f3501l != null) {
                    return false;
                }
            } else if (!str5.equals(query.f3501l)) {
                return false;
            }
            String str6 = this.f3502m;
            if (str6 == null) {
                if (query.f3502m != null) {
                    return false;
                }
            } else if (!str6.equals(query.f3502m)) {
                return false;
            }
            String str7 = this.f3497h;
            if (str7 == null) {
                if (query.f3497h != null) {
                    return false;
                }
            } else if (!str7.equals(query.f3497h)) {
                return false;
            }
            return this.f3496g == query.f3496g && this.f3500k == query.f3500k && this.f3503n.value == this.f3503n.value;
        }

        /* JADX INFO: renamed from: clone, reason: merged with bridge method [inline-methods] */
        public Query m7799clone() {
            try {
                super.clone();
            } catch (CloneNotSupportedException e) {
                C0644fq.m1911a(e, "PoiSearch", "queryclone");
            }
            Query query = new Query(this.f3490a, this.f3491b, this.f3492c);
            query.setPageNum(this.f3493d);
            query.setPageSize(this.f3494e);
            query.setQueryLanguage(this.f3495f);
            query.setCityLimit(this.f3496g);
            query.setBuilding(this.f3497h);
            query.setLocation(this.f3499j);
            query.setDistanceSort(this.f3498i);
            query.setSpecial(this.f3500k);
            query.setChannel(this.f3501l);
            query.setPremium(PremiumType.m4070a(this.f3502m));
            query.setShowFields(new ShowFields(this.f3503n.value));
            return query;
        }
    }

    public static class SearchBound implements Cloneable {
        public static final String BOUND_SHAPE = "Bound";
        public static final String ELLIPSE_SHAPE = "Ellipse";
        public static final String POLYGON_SHAPE = "Polygon";
        public static final String RECTANGLE_SHAPE = "Rectangle";

        /* JADX INFO: renamed from: a */
        private LatLonPoint f3504a;

        /* JADX INFO: renamed from: b */
        private LatLonPoint f3505b;

        /* JADX INFO: renamed from: c */
        private int f3506c;

        /* JADX INFO: renamed from: d */
        private LatLonPoint f3507d;

        /* JADX INFO: renamed from: e */
        private String f3508e;

        /* JADX INFO: renamed from: f */
        private boolean f3509f;

        /* JADX INFO: renamed from: g */
        private List<LatLonPoint> f3510g;

        public LatLonPoint getCenter() {
            return this.f3507d;
        }

        public LatLonPoint getLowerLeft() {
            return this.f3504a;
        }

        public List<LatLonPoint> getPolyGonList() {
            return this.f3510g;
        }

        public int getRange() {
            return this.f3506c;
        }

        public String getShape() {
            return this.f3508e;
        }

        public LatLonPoint getUpperRight() {
            return this.f3505b;
        }

        public boolean isDistanceSort() {
            return this.f3509f;
        }

        public SearchBound(LatLonPoint latLonPoint, int i) {
            this.f3509f = true;
            this.f3508e = "Bound";
            this.f3506c = i;
            this.f3507d = latLonPoint;
        }

        public SearchBound(LatLonPoint latLonPoint, int i, boolean z) {
            this.f3508e = "Bound";
            this.f3506c = i;
            this.f3507d = latLonPoint;
            this.f3509f = z;
        }

        public SearchBound(LatLonPoint latLonPoint, LatLonPoint latLonPoint2) {
            this.f3506c = 1500;
            this.f3509f = true;
            this.f3508e = "Rectangle";
            m4073a(latLonPoint, latLonPoint2);
        }

        public SearchBound(List<LatLonPoint> list) {
            this.f3506c = 1500;
            this.f3509f = true;
            this.f3508e = "Polygon";
            this.f3510g = list;
        }

        private SearchBound(LatLonPoint latLonPoint, LatLonPoint latLonPoint2, int i, LatLonPoint latLonPoint3, String str, List<LatLonPoint> list, boolean z) {
            this.f3504a = latLonPoint;
            this.f3505b = latLonPoint2;
            this.f3506c = i;
            this.f3507d = latLonPoint3;
            this.f3508e = str;
            this.f3510g = list;
            this.f3509f = z;
        }

        /* JADX INFO: renamed from: a */
        private void m4073a(LatLonPoint latLonPoint, LatLonPoint latLonPoint2) {
            this.f3504a = latLonPoint;
            this.f3505b = latLonPoint2;
            if (latLonPoint.getLatitude() >= this.f3505b.getLatitude() || this.f3504a.getLongitude() >= this.f3505b.getLongitude()) {
                new IllegalArgumentException("invalid rect ").printStackTrace();
            }
            this.f3507d = new LatLonPoint((this.f3504a.getLatitude() + this.f3505b.getLatitude()) / 2.0d, (this.f3504a.getLongitude() + this.f3505b.getLongitude()) / 2.0d);
        }

        public int hashCode() {
            LatLonPoint latLonPoint = this.f3507d;
            int iHashCode = ((((latLonPoint == null ? 0 : latLonPoint.hashCode()) + 31) * 31) + (this.f3509f ? 1231 : 1237)) * 31;
            LatLonPoint latLonPoint2 = this.f3504a;
            int iHashCode2 = (iHashCode + (latLonPoint2 == null ? 0 : latLonPoint2.hashCode())) * 31;
            LatLonPoint latLonPoint3 = this.f3505b;
            int iHashCode3 = (iHashCode2 + (latLonPoint3 == null ? 0 : latLonPoint3.hashCode())) * 31;
            List<LatLonPoint> list = this.f3510g;
            int iHashCode4 = (((iHashCode3 + (list == null ? 0 : list.hashCode())) * 31) + this.f3506c) * 31;
            String str = this.f3508e;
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
            LatLonPoint latLonPoint = this.f3507d;
            if (latLonPoint == null) {
                if (searchBound.f3507d != null) {
                    return false;
                }
            } else if (!latLonPoint.equals(searchBound.f3507d)) {
                return false;
            }
            if (this.f3509f != searchBound.f3509f) {
                return false;
            }
            LatLonPoint latLonPoint2 = this.f3504a;
            if (latLonPoint2 == null) {
                if (searchBound.f3504a != null) {
                    return false;
                }
            } else if (!latLonPoint2.equals(searchBound.f3504a)) {
                return false;
            }
            LatLonPoint latLonPoint3 = this.f3505b;
            if (latLonPoint3 == null) {
                if (searchBound.f3505b != null) {
                    return false;
                }
            } else if (!latLonPoint3.equals(searchBound.f3505b)) {
                return false;
            }
            List<LatLonPoint> list = this.f3510g;
            if (list == null) {
                if (searchBound.f3510g != null) {
                    return false;
                }
            } else if (!list.equals(searchBound.f3510g)) {
                return false;
            }
            if (this.f3506c != searchBound.f3506c) {
                return false;
            }
            String str = this.f3508e;
            if (str == null) {
                if (searchBound.f3508e != null) {
                    return false;
                }
            } else if (!str.equals(searchBound.f3508e)) {
                return false;
            }
            return true;
        }

        /* JADX INFO: renamed from: clone, reason: merged with bridge method [inline-methods] */
        public SearchBound m7800clone() {
            try {
                super.clone();
            } catch (CloneNotSupportedException e) {
                C0644fq.m1911a(e, "PoiSearch", "SearchBoundClone");
            }
            return new SearchBound(this.f3504a, this.f3505b, this.f3506c, this.f3507d, this.f3508e, this.f3510g, this.f3509f);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: b */
    public static boolean m4069b(String str, String str2) {
        if (str == null && str2 == null) {
            return true;
        }
        if (str == null || str2 == null) {
            return false;
        }
        return str.equals(str2);
    }
}
