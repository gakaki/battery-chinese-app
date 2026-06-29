package com.amap.api.services.share;

import android.content.Context;
import com.amap.api.col.p1093sl.C0704hw;
import com.amap.api.services.core.AMapException;
import com.amap.api.services.core.LatLonPoint;
import com.amap.api.services.core.LatLonSharePoint;
import com.amap.api.services.core.PoiItem;
import com.amap.api.services.interfaces.IShareSearch;

/* JADX INFO: loaded from: classes.dex */
public class ShareSearch {
    public static final int BusComfortable = 4;
    public static final int BusDefault = 0;
    public static final int BusLeaseChange = 2;
    public static final int BusLeaseWalk = 3;
    public static final int BusNoSubway = 5;
    public static final int BusSaveMoney = 1;
    public static final int DrivingAvoidCongestion = 4;
    public static final int DrivingDefault = 0;
    public static final int DrivingNoHighWay = 3;
    public static final int DrivingNoHighWayAvoidCongestion = 6;
    public static final int DrivingNoHighWaySaveMoney = 5;
    public static final int DrivingNoHighWaySaveMoneyAvoidCongestion = 8;
    public static final int DrivingSaveMoney = 1;
    public static final int DrivingSaveMoneyAvoidCongestion = 7;
    public static final int DrivingShortDistance = 2;
    public static final int NaviAvoidCongestion = 4;
    public static final int NaviDefault = 0;
    public static final int NaviNoHighWay = 3;
    public static final int NaviNoHighWayAvoidCongestion = 6;
    public static final int NaviNoHighWaySaveMoney = 5;
    public static final int NaviNoHighWaySaveMoneyAvoidCongestion = 8;
    public static final int NaviSaveMoney = 1;
    public static final int NaviSaveMoneyAvoidCongestion = 7;
    public static final int NaviShortDistance = 2;

    /* JADX INFO: renamed from: a */
    private IShareSearch f3911a;

    public interface OnShareSearchListener {
        void onBusRouteShareUrlSearched(String str, int i);

        void onDrivingRouteShareUrlSearched(String str, int i);

        void onLocationShareUrlSearched(String str, int i);

        void onNaviShareUrlSearched(String str, int i);

        void onPoiShareUrlSearched(String str, int i);

        void onWalkRouteShareUrlSearched(String str, int i);
    }

    public ShareSearch(Context context) throws AMapException {
        if (this.f3911a == null) {
            try {
                this.f3911a = new C0704hw(context);
            } catch (Exception e) {
                e.printStackTrace();
                if (e instanceof AMapException) {
                    throw ((AMapException) e);
                }
            }
        }
    }

    public void setOnShareSearchListener(OnShareSearchListener onShareSearchListener) {
        IShareSearch iShareSearch = this.f3911a;
        if (iShareSearch != null) {
            iShareSearch.setOnShareSearchListener(onShareSearchListener);
        }
    }

    public void searchPoiShareUrlAsyn(PoiItem poiItem) {
        IShareSearch iShareSearch = this.f3911a;
        if (iShareSearch != null) {
            iShareSearch.searchPoiShareUrlAsyn(poiItem);
        }
    }

    public void searchBusRouteShareUrlAsyn(ShareBusRouteQuery shareBusRouteQuery) {
        IShareSearch iShareSearch = this.f3911a;
        if (iShareSearch != null) {
            iShareSearch.searchBusRouteShareUrlAsyn(shareBusRouteQuery);
        }
    }

    public void searchWalkRouteShareUrlAsyn(ShareWalkRouteQuery shareWalkRouteQuery) {
        IShareSearch iShareSearch = this.f3911a;
        if (iShareSearch != null) {
            iShareSearch.searchWalkRouteShareUrlAsyn(shareWalkRouteQuery);
        }
    }

    public void searchDrivingRouteShareUrlAsyn(ShareDrivingRouteQuery shareDrivingRouteQuery) {
        IShareSearch iShareSearch = this.f3911a;
        if (iShareSearch != null) {
            iShareSearch.searchDrivingRouteShareUrlAsyn(shareDrivingRouteQuery);
        }
    }

    public void searchNaviShareUrlAsyn(ShareNaviQuery shareNaviQuery) {
        IShareSearch iShareSearch = this.f3911a;
        if (iShareSearch != null) {
            iShareSearch.searchNaviShareUrlAsyn(shareNaviQuery);
        }
    }

    public void searchLocationShareUrlAsyn(LatLonSharePoint latLonSharePoint) {
        IShareSearch iShareSearch = this.f3911a;
        if (iShareSearch != null) {
            iShareSearch.searchLocationShareUrlAsyn(latLonSharePoint);
        }
    }

    public String searchPoiShareUrl(PoiItem poiItem) throws AMapException {
        IShareSearch iShareSearch = this.f3911a;
        if (iShareSearch == null) {
            return null;
        }
        iShareSearch.searchPoiShareUrl(poiItem);
        return null;
    }

    public String searchNaviShareUrl(ShareNaviQuery shareNaviQuery) throws AMapException {
        IShareSearch iShareSearch = this.f3911a;
        if (iShareSearch == null) {
            return null;
        }
        iShareSearch.searchNaviShareUrl(shareNaviQuery);
        return null;
    }

    public String searchLocationShareUrl(LatLonSharePoint latLonSharePoint) throws AMapException {
        IShareSearch iShareSearch = this.f3911a;
        if (iShareSearch == null) {
            return null;
        }
        iShareSearch.searchLocationShareUrl(latLonSharePoint);
        return null;
    }

    public String searchBusRouteShareUrl(ShareBusRouteQuery shareBusRouteQuery) throws AMapException {
        IShareSearch iShareSearch = this.f3911a;
        if (iShareSearch == null) {
            return null;
        }
        iShareSearch.searchBusRouteShareUrl(shareBusRouteQuery);
        return null;
    }

    public String searchDrivingRouteShareUrl(ShareDrivingRouteQuery shareDrivingRouteQuery) throws AMapException {
        IShareSearch iShareSearch = this.f3911a;
        if (iShareSearch == null) {
            return null;
        }
        iShareSearch.searchDrivingRouteShareUrl(shareDrivingRouteQuery);
        return null;
    }

    public String searchWalkRouteShareUrl(ShareWalkRouteQuery shareWalkRouteQuery) throws AMapException {
        IShareSearch iShareSearch = this.f3911a;
        if (iShareSearch == null) {
            return null;
        }
        iShareSearch.searchWalkRouteShareUrl(shareWalkRouteQuery);
        return null;
    }

    public static class ShareNaviQuery {

        /* JADX INFO: renamed from: a */
        private ShareFromAndTo f3920a;

        /* JADX INFO: renamed from: b */
        private int f3921b;

        public ShareFromAndTo getFromAndTo() {
            return this.f3920a;
        }

        public int getNaviMode() {
            return this.f3921b;
        }

        public ShareNaviQuery(ShareFromAndTo shareFromAndTo, int i) {
            this.f3920a = shareFromAndTo;
            this.f3921b = i;
        }
    }

    public static class ShareWalkRouteQuery {

        /* JADX INFO: renamed from: a */
        private ShareFromAndTo f3922a;

        /* JADX INFO: renamed from: b */
        private int f3923b;

        public ShareFromAndTo getShareFromAndTo() {
            return this.f3922a;
        }

        public int getWalkMode() {
            return this.f3923b;
        }

        public ShareWalkRouteQuery(ShareFromAndTo shareFromAndTo, int i) {
            this.f3922a = shareFromAndTo;
            this.f3923b = i;
        }
    }

    public static class ShareDrivingRouteQuery {

        /* JADX INFO: renamed from: a */
        private ShareFromAndTo f3914a;

        /* JADX INFO: renamed from: b */
        private int f3915b;

        public int getDrivingMode() {
            return this.f3915b;
        }

        public ShareFromAndTo getShareFromAndTo() {
            return this.f3914a;
        }

        public ShareDrivingRouteQuery(ShareFromAndTo shareFromAndTo, int i) {
            this.f3914a = shareFromAndTo;
            this.f3915b = i;
        }
    }

    public static class ShareBusRouteQuery {

        /* JADX INFO: renamed from: a */
        private ShareFromAndTo f3912a;

        /* JADX INFO: renamed from: b */
        private int f3913b;

        public int getBusMode() {
            return this.f3913b;
        }

        public ShareFromAndTo getShareFromAndTo() {
            return this.f3912a;
        }

        public ShareBusRouteQuery(ShareFromAndTo shareFromAndTo, int i) {
            this.f3912a = shareFromAndTo;
            this.f3913b = i;
        }
    }

    public static class ShareFromAndTo {

        /* JADX INFO: renamed from: a */
        private LatLonPoint f3916a;

        /* JADX INFO: renamed from: b */
        private LatLonPoint f3917b;

        /* JADX INFO: renamed from: c */
        private String f3918c = "起点";

        /* JADX INFO: renamed from: d */
        private String f3919d = "终点";

        public LatLonPoint getFrom() {
            return this.f3916a;
        }

        public String getFromName() {
            return this.f3918c;
        }

        public LatLonPoint getTo() {
            return this.f3917b;
        }

        public String getToName() {
            return this.f3919d;
        }

        public void setFromName(String str) {
            this.f3918c = str;
        }

        public void setToName(String str) {
            this.f3919d = str;
        }

        public ShareFromAndTo(LatLonPoint latLonPoint, LatLonPoint latLonPoint2) {
            this.f3916a = latLonPoint;
            this.f3917b = latLonPoint2;
        }
    }
}
