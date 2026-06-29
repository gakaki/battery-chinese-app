package com.amap.api.services.cloud;

import android.content.Context;
import com.amap.api.col.p1093sl.C0644fq;
import com.amap.api.col.p1093sl.C0665gk;
import com.amap.api.col.p1093sl.C0693hl;
import com.amap.api.services.core.AMapException;
import com.amap.api.services.core.LatLonPoint;
import com.amap.api.services.interfaces.ICloudSearch;
import com.taobao.weex.p023el.parse.Operators;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class CloudSearch {

    /* JADX INFO: renamed from: a */
    private ICloudSearch f3235a;

    public interface OnCloudSearchListener {
        void onCloudItemDetailSearched(CloudItemDetail cloudItemDetail, int i);

        void onCloudSearched(CloudResult cloudResult, int i);
    }

    public CloudSearch(Context context) throws AMapException {
        if (this.f3235a == null) {
            try {
                this.f3235a = new C0693hl(context);
            } catch (Exception e) {
                e.printStackTrace();
                if (e instanceof AMapException) {
                    throw ((AMapException) e);
                }
            }
        }
    }

    public void setOnCloudSearchListener(OnCloudSearchListener onCloudSearchListener) {
        ICloudSearch iCloudSearch = this.f3235a;
        if (iCloudSearch != null) {
            iCloudSearch.setOnCloudSearchListener(onCloudSearchListener);
        }
    }

    public void searchCloudAsyn(Query query) {
        ICloudSearch iCloudSearch = this.f3235a;
        if (iCloudSearch != null) {
            iCloudSearch.searchCloudAsyn(query);
        }
    }

    public void searchCloudDetailAsyn(String str, String str2) {
        ICloudSearch iCloudSearch = this.f3235a;
        if (iCloudSearch != null) {
            iCloudSearch.searchCloudDetailAsyn(str, str2);
        }
    }

    public static class Query implements Cloneable {

        /* JADX INFO: renamed from: a */
        private String f3236a;

        /* JADX INFO: renamed from: d */
        private String f3239d;

        /* JADX INFO: renamed from: e */
        private SearchBound f3240e;

        /* JADX INFO: renamed from: f */
        private Sortingrules f3241f;

        /* JADX INFO: renamed from: b */
        private int f3237b = 1;

        /* JADX INFO: renamed from: c */
        private int f3238c = 20;

        /* JADX INFO: renamed from: g */
        private ArrayList<C0665gk> f3242g = new ArrayList<>();

        /* JADX INFO: renamed from: h */
        private List<String> f3243h = new ArrayList();

        public SearchBound getBound() {
            return this.f3240e;
        }

        public int getPageNum() {
            return this.f3237b;
        }

        public int getPageSize() {
            return this.f3238c;
        }

        public String getQueryString() {
            return this.f3236a;
        }

        public Sortingrules getSortingrules() {
            return this.f3241f;
        }

        public String getTableID() {
            return this.f3239d;
        }

        public void setBound(SearchBound searchBound) {
            this.f3240e = searchBound;
        }

        public void setPageNum(int i) {
            this.f3237b = i;
        }

        public void setPageSize(int i) {
            if (i <= 0) {
                this.f3238c = 20;
            } else if (i > 100) {
                this.f3238c = 100;
            } else {
                this.f3238c = i;
            }
        }

        public void setSortingrules(Sortingrules sortingrules) {
            this.f3241f = sortingrules;
        }

        public void setTableID(String str) {
            this.f3239d = str;
        }

        public Query(String str, String str2, SearchBound searchBound) throws AMapException {
            if (C0644fq.m1912a(str) || searchBound == null) {
                throw new AMapException("无效的参数 - IllegalArgumentException");
            }
            this.f3239d = str;
            this.f3236a = str2;
            this.f3240e = searchBound;
        }

        private Query() {
        }

        public void addFilterString(String str, String str2) {
            if (str == null || str2 == null) {
                return;
            }
            this.f3243h.add(str + str2);
        }

        public String getFilterString() {
            StringBuffer stringBuffer = new StringBuffer();
            try {
                int size = this.f3243h.size();
                for (int i = 0; i < size; i++) {
                    stringBuffer.append(this.f3243h.get(i));
                    if (i != size - 1) {
                        stringBuffer.append(Operators.AND);
                    }
                }
            } catch (Throwable th) {
                th.printStackTrace();
            }
            return stringBuffer.toString();
        }

        public void addFilterNum(String str, String str2, String str3) {
            this.f3242g.add(new C0665gk(str, str2, str3));
        }

        /* JADX INFO: renamed from: a */
        private ArrayList<C0665gk> m4021a() {
            if (this.f3242g == null) {
                return null;
            }
            ArrayList<C0665gk> arrayList = new ArrayList<>();
            arrayList.addAll(this.f3242g);
            return arrayList;
        }

        /* JADX INFO: renamed from: b */
        private ArrayList<String> m4024b() {
            if (this.f3243h == null) {
                return null;
            }
            ArrayList<String> arrayList = new ArrayList<>();
            arrayList.addAll(this.f3243h);
            return arrayList;
        }

        public String getFilterNumString() {
            StringBuffer stringBuffer = new StringBuffer();
            try {
                int size = this.f3242g.size();
                for (int i = 0; i < size; i++) {
                    C0665gk c0665gk = this.f3242g.get(i);
                    stringBuffer.append(c0665gk.m2110a()).append(Operators.f4650GE).append(c0665gk.m2111b()).append(Operators.AND).append(c0665gk.m2110a()).append(Operators.f4652LE).append(c0665gk.m2112c());
                    if (i != size - 1) {
                        stringBuffer.append(Operators.AND);
                    }
                }
            } catch (Throwable th) {
                th.printStackTrace();
            }
            return stringBuffer.toString();
        }

        /* JADX INFO: renamed from: a */
        private static boolean m4022a(SearchBound searchBound, SearchBound searchBound2) {
            if (searchBound == null && searchBound2 == null) {
                return true;
            }
            if (searchBound == null || searchBound2 == null) {
                return false;
            }
            return searchBound.equals(searchBound2);
        }

        /* JADX INFO: renamed from: a */
        private static boolean m4023a(Sortingrules sortingrules, Sortingrules sortingrules2) {
            if (sortingrules == null && sortingrules2 == null) {
                return true;
            }
            if (sortingrules == null || sortingrules2 == null) {
                return false;
            }
            return sortingrules.equals(sortingrules2);
        }

        public boolean queryEquals(Query query) {
            if (query == null) {
                return false;
            }
            if (query == this) {
                return true;
            }
            return CloudSearch.m4020b(query.f3236a, this.f3236a) && CloudSearch.m4020b(query.getTableID(), getTableID()) && CloudSearch.m4020b(query.getFilterString(), getFilterString()) && CloudSearch.m4020b(query.getFilterNumString(), getFilterNumString()) && query.f3238c == this.f3238c && m4022a(query.getBound(), getBound()) && m4023a(query.getSortingrules(), getSortingrules());
        }

        public int hashCode() {
            ArrayList<C0665gk> arrayList = this.f3242g;
            int iHashCode = ((arrayList == null ? 0 : arrayList.hashCode()) + 31) * 31;
            List<String> list = this.f3243h;
            int iHashCode2 = (iHashCode + (list == null ? 0 : list.hashCode())) * 31;
            SearchBound searchBound = this.f3240e;
            int iHashCode3 = (((((iHashCode2 + (searchBound == null ? 0 : searchBound.hashCode())) * 31) + this.f3237b) * 31) + this.f3238c) * 31;
            String str = this.f3236a;
            int iHashCode4 = (iHashCode3 + (str == null ? 0 : str.hashCode())) * 31;
            Sortingrules sortingrules = this.f3241f;
            int iHashCode5 = (iHashCode4 + (sortingrules == null ? 0 : sortingrules.hashCode())) * 31;
            String str2 = this.f3239d;
            return iHashCode5 + (str2 != null ? str2.hashCode() : 0);
        }

        public boolean equals(Object obj) {
            if (obj != null && (obj instanceof Query)) {
                if (obj == this) {
                    return true;
                }
                Query query = (Query) obj;
                if (queryEquals(query) && query.f3237b == this.f3237b) {
                    return true;
                }
            }
            return false;
        }

        /* JADX INFO: renamed from: clone, reason: merged with bridge method [inline-methods] */
        public Query m7794clone() {
            Query query;
            AMapException e;
            try {
                super.clone();
            } catch (CloneNotSupportedException e2) {
                e2.printStackTrace();
            }
            try {
                query = new Query(this.f3239d, this.f3236a, this.f3240e);
                try {
                    query.setPageNum(this.f3237b);
                    query.setPageSize(this.f3238c);
                    query.setSortingrules(getSortingrules());
                    query.f3242g = m4021a();
                    query.f3243h = m4024b();
                } catch (AMapException e3) {
                    e = e3;
                    e.printStackTrace();
                }
            } catch (AMapException e4) {
                query = null;
                e = e4;
            }
            return query == null ? new Query() : query;
        }
    }

    public static class Sortingrules {
        public static final int DISTANCE = 1;
        public static final int WEIGHT = 0;

        /* JADX INFO: renamed from: a */
        private int f3251a;

        /* JADX INFO: renamed from: b */
        private String f3252b;

        /* JADX INFO: renamed from: c */
        private boolean f3253c;

        public Sortingrules(String str, boolean z) {
            this.f3251a = 0;
            this.f3252b = str;
            this.f3253c = z;
        }

        public Sortingrules(int i) {
            this.f3253c = true;
            this.f3251a = i;
        }

        public String toString() {
            if (C0644fq.m1912a(this.f3252b)) {
                int i = this.f3251a;
                return i == 0 ? "_weight:desc" : i == 1 ? "_distance:asc" : "";
            }
            if (this.f3253c) {
                return this.f3252b + ":asc";
            }
            return this.f3252b + ":desc";
        }

        public int hashCode() {
            int i = ((this.f3253c ? 1231 : 1237) + 31) * 31;
            String str = this.f3252b;
            return ((i + (str == null ? 0 : str.hashCode())) * 31) + this.f3251a;
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (obj == null || getClass() != obj.getClass()) {
                return false;
            }
            Sortingrules sortingrules = (Sortingrules) obj;
            if (this.f3253c != sortingrules.f3253c) {
                return false;
            }
            String str = this.f3252b;
            if (str == null) {
                if (sortingrules.f3252b != null) {
                    return false;
                }
            } else if (!str.equals(sortingrules.f3252b)) {
                return false;
            }
            return this.f3251a == sortingrules.f3251a;
        }
    }

    public static class SearchBound implements Cloneable {
        public static final String BOUND_SHAPE = "Bound";
        public static final String LOCAL_SHAPE = "Local";
        public static final String POLYGON_SHAPE = "Polygon";
        public static final String RECTANGLE_SHAPE = "Rectangle";

        /* JADX INFO: renamed from: a */
        private LatLonPoint f3244a;

        /* JADX INFO: renamed from: b */
        private LatLonPoint f3245b;

        /* JADX INFO: renamed from: c */
        private int f3246c;

        /* JADX INFO: renamed from: d */
        private LatLonPoint f3247d;

        /* JADX INFO: renamed from: e */
        private String f3248e;

        /* JADX INFO: renamed from: f */
        private List<LatLonPoint> f3249f;

        /* JADX INFO: renamed from: g */
        private String f3250g;

        public LatLonPoint getCenter() {
            return this.f3247d;
        }

        public String getCity() {
            return this.f3250g;
        }

        public LatLonPoint getLowerLeft() {
            return this.f3244a;
        }

        public List<LatLonPoint> getPolyGonList() {
            return this.f3249f;
        }

        public int getRange() {
            return this.f3246c;
        }

        public String getShape() {
            return this.f3248e;
        }

        public LatLonPoint getUpperRight() {
            return this.f3245b;
        }

        public SearchBound(LatLonPoint latLonPoint, int i) {
            this.f3248e = "Bound";
            this.f3246c = i;
            this.f3247d = latLonPoint;
        }

        public SearchBound(LatLonPoint latLonPoint, LatLonPoint latLonPoint2) {
            this.f3248e = "Rectangle";
            if (m4026a(latLonPoint, latLonPoint2)) {
                return;
            }
            new IllegalArgumentException("invalid rect ").printStackTrace();
        }

        public SearchBound(List<LatLonPoint> list) {
            this.f3248e = "Polygon";
            this.f3249f = list;
        }

        public SearchBound(String str) {
            this.f3248e = LOCAL_SHAPE;
            this.f3250g = str;
        }

        /* JADX INFO: renamed from: a */
        private boolean m4026a(LatLonPoint latLonPoint, LatLonPoint latLonPoint2) {
            this.f3244a = latLonPoint;
            this.f3245b = latLonPoint2;
            return latLonPoint != null && latLonPoint2 != null && latLonPoint.getLatitude() < this.f3245b.getLatitude() && this.f3244a.getLongitude() < this.f3245b.getLongitude();
        }

        /* JADX INFO: renamed from: a */
        private static boolean m4027a(List<LatLonPoint> list, List<LatLonPoint> list2) {
            if (list == null && list2 == null) {
                return true;
            }
            if (list == null || list2 == null || list.size() != list2.size()) {
                return false;
            }
            int size = list.size();
            for (int i = 0; i < size; i++) {
                if (!list.get(i).equals(list2.get(i))) {
                    return false;
                }
            }
            return true;
        }

        public int hashCode() {
            LatLonPoint latLonPoint = this.f3247d;
            int iHashCode = ((latLonPoint == null ? 0 : latLonPoint.hashCode()) + 31) * 31;
            LatLonPoint latLonPoint2 = this.f3244a;
            int iHashCode2 = (iHashCode + (latLonPoint2 == null ? 0 : latLonPoint2.hashCode())) * 31;
            LatLonPoint latLonPoint3 = this.f3245b;
            int iHashCode3 = (iHashCode2 + (latLonPoint3 == null ? 0 : latLonPoint3.hashCode())) * 31;
            List<LatLonPoint> list = this.f3249f;
            int iHashCode4 = (((iHashCode3 + (list == null ? 0 : list.hashCode())) * 31) + this.f3246c) * 31;
            String str = this.f3248e;
            int iHashCode5 = (iHashCode4 + (str == null ? 0 : str.hashCode())) * 31;
            String str2 = this.f3250g;
            return iHashCode5 + (str2 != null ? str2.hashCode() : 0);
        }

        public boolean equals(Object obj) {
            if (obj != null && (obj instanceof SearchBound)) {
                SearchBound searchBound = (SearchBound) obj;
                if (!getShape().equalsIgnoreCase(searchBound.getShape())) {
                    return false;
                }
                if (getShape().equals("Bound")) {
                    return searchBound.f3247d.equals(this.f3247d) && searchBound.f3246c == this.f3246c;
                }
                if (getShape().equals("Polygon")) {
                    return m4027a(searchBound.f3249f, this.f3249f);
                }
                if (getShape().equals(LOCAL_SHAPE)) {
                    return searchBound.f3250g.equals(this.f3250g);
                }
                if (searchBound.f3244a.equals(this.f3244a) && searchBound.f3245b.equals(this.f3245b)) {
                    return true;
                }
            }
            return false;
        }

        /* JADX INFO: renamed from: a */
        private List<LatLonPoint> m4025a() {
            if (this.f3249f == null) {
                return null;
            }
            ArrayList arrayList = new ArrayList();
            for (LatLonPoint latLonPoint : this.f3249f) {
                arrayList.add(new LatLonPoint(latLonPoint.getLatitude(), latLonPoint.getLongitude()));
            }
            return arrayList;
        }

        /* JADX INFO: renamed from: clone, reason: merged with bridge method [inline-methods] */
        public SearchBound m7795clone() {
            try {
                super.clone();
            } catch (CloneNotSupportedException e) {
                e.printStackTrace();
            }
            if (getShape().equals("Bound")) {
                return new SearchBound(this.f3247d, this.f3246c);
            }
            if (getShape().equals("Polygon")) {
                return new SearchBound(m4025a());
            }
            if (getShape().equals(LOCAL_SHAPE)) {
                return new SearchBound(this.f3250g);
            }
            return new SearchBound(this.f3244a, this.f3245b);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: b */
    public static boolean m4020b(String str, String str2) {
        if (str == null && str2 == null) {
            return true;
        }
        if (str == null || str2 == null) {
            return false;
        }
        return str.equals(str2);
    }
}
