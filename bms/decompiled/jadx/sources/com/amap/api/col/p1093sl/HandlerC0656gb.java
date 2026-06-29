package com.amap.api.col.p1093sl;

import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import com.amap.api.maps.model.MyLocationStyle;
import com.amap.api.services.auto.AutoTChargeStationResult;
import com.amap.api.services.auto.AutoTSearch;
import com.amap.api.services.busline.BusLineResult;
import com.amap.api.services.busline.BusLineSearch;
import com.amap.api.services.busline.BusStationResult;
import com.amap.api.services.busline.BusStationSearch;
import com.amap.api.services.cloud.CloudItemDetail;
import com.amap.api.services.cloud.CloudResult;
import com.amap.api.services.cloud.CloudSearch;
import com.amap.api.services.core.AMapException;
import com.amap.api.services.core.PoiItem;
import com.amap.api.services.core.PoiItemV2;
import com.amap.api.services.district.DistrictResult;
import com.amap.api.services.district.DistrictSearch;
import com.amap.api.services.geocoder.GeocodeResult;
import com.amap.api.services.geocoder.GeocodeSearch;
import com.amap.api.services.geocoder.RegeocodeResult;
import com.amap.api.services.help.Inputtips;
import com.amap.api.services.nearby.NearbySearch;
import com.amap.api.services.nearby.NearbySearchResult;
import com.amap.api.services.poisearch.PoiResult;
import com.amap.api.services.poisearch.PoiResultV2;
import com.amap.api.services.poisearch.PoiSearch;
import com.amap.api.services.poisearch.PoiSearchV2;
import com.amap.api.services.route.BusRouteResult;
import com.amap.api.services.route.BusRouteResultV2;
import com.amap.api.services.route.DistanceResult;
import com.amap.api.services.route.DistanceSearch;
import com.amap.api.services.route.DriveRoutePlanResult;
import com.amap.api.services.route.DriveRouteResult;
import com.amap.api.services.route.DriveRouteResultV2;
import com.amap.api.services.route.RideRouteResult;
import com.amap.api.services.route.RideRouteResultV2;
import com.amap.api.services.route.RouteSearch;
import com.amap.api.services.route.RouteSearchV2;
import com.amap.api.services.route.TruckRouteRestult;
import com.amap.api.services.route.WalkRouteResult;
import com.amap.api.services.route.WalkRouteResultV2;
import com.amap.api.services.routepoisearch.RoutePOISearch;
import com.amap.api.services.routepoisearch.RoutePOISearchResult;
import com.amap.api.services.share.ShareSearch;
import com.amap.api.services.weather.LocalWeatherForecastResult;
import com.amap.api.services.weather.LocalWeatherLiveResult;
import com.amap.api.services.weather.WeatherSearch;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: renamed from: com.amap.api.col.3sl.gb */
/* JADX INFO: compiled from: MessageHandler.java */
/* JADX INFO: loaded from: classes.dex */
public final class HandlerC0656gb extends Handler {

    /* JADX INFO: renamed from: a */
    private static HandlerC0656gb f1078a;

    /* JADX INFO: renamed from: com.amap.api.col.3sl.gb$a */
    /* JADX INFO: compiled from: MessageHandler.java */
    public static class a {

        /* JADX INFO: renamed from: a */
        public AutoTChargeStationResult f1079a;

        /* JADX INFO: renamed from: b */
        public AutoTSearch.OnChargeStationListener f1080b;
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.gb$b */
    /* JADX INFO: compiled from: MessageHandler.java */
    public static class b {

        /* JADX INFO: renamed from: a */
        public BusLineResult f1081a;

        /* JADX INFO: renamed from: b */
        public BusLineSearch.OnBusLineSearchListener f1082b;
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.gb$c */
    /* JADX INFO: compiled from: MessageHandler.java */
    public static class c {

        /* JADX INFO: renamed from: a */
        public BusStationResult f1083a;

        /* JADX INFO: renamed from: b */
        public BusStationSearch.OnBusStationSearchListener f1084b;
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.gb$d */
    /* JADX INFO: compiled from: MessageHandler.java */
    public static class d {

        /* JADX INFO: renamed from: a */
        public CloudItemDetail f1085a;

        /* JADX INFO: renamed from: b */
        public CloudSearch.OnCloudSearchListener f1086b;
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.gb$e */
    /* JADX INFO: compiled from: MessageHandler.java */
    public static class e {

        /* JADX INFO: renamed from: a */
        public CloudResult f1087a;

        /* JADX INFO: renamed from: b */
        public CloudSearch.OnCloudSearchListener f1088b;
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.gb$f */
    /* JADX INFO: compiled from: MessageHandler.java */
    public static class f {

        /* JADX INFO: renamed from: a */
        public GeocodeResult f1089a;

        /* JADX INFO: renamed from: b */
        public GeocodeSearch.OnGeocodeSearchListener f1090b;
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.gb$g */
    /* JADX INFO: compiled from: MessageHandler.java */
    public static class g {

        /* JADX INFO: renamed from: a */
        public List<NearbySearch.NearbyListener> f1091a;

        /* JADX INFO: renamed from: b */
        public NearbySearchResult f1092b;
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.gb$h */
    /* JADX INFO: compiled from: MessageHandler.java */
    public static class h {

        /* JADX INFO: renamed from: a */
        public PoiItem f1093a;

        /* JADX INFO: renamed from: b */
        public PoiSearch.OnPoiSearchListener f1094b;
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.gb$i */
    /* JADX INFO: compiled from: MessageHandler.java */
    public static class i {

        /* JADX INFO: renamed from: a */
        public PoiItemV2 f1095a;

        /* JADX INFO: renamed from: b */
        public PoiSearchV2.OnPoiSearchListener f1096b;
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.gb$j */
    /* JADX INFO: compiled from: MessageHandler.java */
    public static class j {

        /* JADX INFO: renamed from: a */
        public PoiResult f1097a;

        /* JADX INFO: renamed from: b */
        public PoiSearch.OnPoiSearchListener f1098b;
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.gb$k */
    /* JADX INFO: compiled from: MessageHandler.java */
    public static class k {

        /* JADX INFO: renamed from: a */
        public PoiResultV2 f1099a;

        /* JADX INFO: renamed from: b */
        public PoiSearchV2.OnPoiSearchListener f1100b;
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.gb$l */
    /* JADX INFO: compiled from: MessageHandler.java */
    public static class l {

        /* JADX INFO: renamed from: a */
        public RegeocodeResult f1101a;

        /* JADX INFO: renamed from: b */
        public GeocodeSearch.OnGeocodeSearchListener f1102b;
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.gb$m */
    /* JADX INFO: compiled from: MessageHandler.java */
    public static class m {

        /* JADX INFO: renamed from: a */
        public RoutePOISearchResult f1103a;

        /* JADX INFO: renamed from: b */
        public RoutePOISearch.OnRoutePOISearchListener f1104b;
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.gb$n */
    /* JADX INFO: compiled from: MessageHandler.java */
    public static class n {

        /* JADX INFO: renamed from: a */
        public LocalWeatherForecastResult f1105a;

        /* JADX INFO: renamed from: b */
        public WeatherSearch.OnWeatherSearchListener f1106b;
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.gb$o */
    /* JADX INFO: compiled from: MessageHandler.java */
    public static class o {

        /* JADX INFO: renamed from: a */
        public LocalWeatherLiveResult f1107a;

        /* JADX INFO: renamed from: b */
        public WeatherSearch.OnWeatherSearchListener f1108b;
    }

    /* JADX INFO: renamed from: a */
    public static synchronized HandlerC0656gb m2070a() {
        if (f1078a == null) {
            if (Looper.myLooper() == null || Looper.myLooper() != Looper.getMainLooper()) {
                f1078a = new HandlerC0656gb(Looper.getMainLooper());
            } else {
                f1078a = new HandlerC0656gb();
            }
        }
        return f1078a;
    }

    HandlerC0656gb() {
    }

    private HandlerC0656gb(Looper looper) {
        super(looper);
    }

    @Override // android.os.Handler
    public final void handleMessage(Message message) {
        try {
            int i2 = message.arg1;
            if (i2 != 101) {
                switch (i2) {
                    case 1:
                        m2083m(message);
                        break;
                    case 2:
                        m2080j(message);
                        break;
                    case 3:
                        m2082l(message);
                        break;
                    case 4:
                        m2081k(message);
                        break;
                    case 5:
                        m2079i(message);
                        break;
                    case 6:
                        m2076f(message);
                        break;
                    case 7:
                        m2075e(message);
                        break;
                    case 8:
                        m2074d(message);
                        break;
                    case 9:
                        m2073c(message);
                        break;
                    case 10:
                        m2072b(message);
                        break;
                    case 11:
                        m2071a(message);
                        break;
                    case 12:
                        m2087q(message);
                        break;
                    case 13:
                        m2088r(message);
                        break;
                    case 14:
                        m2089s(message);
                        break;
                    default:
                        switch (i2) {
                            case 16:
                                m2090t(message);
                                break;
                            case 17:
                                m2085o(message);
                                break;
                            case 18:
                                m2086p(message);
                                break;
                            case 19:
                                m2077g(message);
                                break;
                            case 20:
                                m2078h(message);
                                break;
                        }
                        break;
                }
                return;
            }
            m2084n(message);
        } catch (Throwable th) {
            C0644fq.m1911a(th, "MessageHandler", "handleMessage");
        }
    }

    /* JADX INFO: renamed from: a */
    private static void m2071a(Message message) {
        int i2 = message.arg2;
        ShareSearch.OnShareSearchListener onShareSearchListener = (ShareSearch.OnShareSearchListener) message.obj;
        String string = message.getData().getString("shareurlkey");
        if (onShareSearchListener == null) {
        }
        switch (message.what) {
            case 1100:
                onShareSearchListener.onPoiShareUrlSearched(string, i2);
                break;
            case AMapException.CODE_AMAP_ENGINE_RESPONSE_DATA_ERROR /* 1101 */:
                onShareSearchListener.onLocationShareUrlSearched(string, i2);
                break;
            case AMapException.CODE_AMAP_ENGINE_CONNECT_TIMEOUT /* 1102 */:
                onShareSearchListener.onNaviShareUrlSearched(string, i2);
                break;
            case AMapException.CODE_AMAP_ENGINE_RETURN_TIMEOUT /* 1103 */:
                onShareSearchListener.onBusRouteShareUrlSearched(string, i2);
                break;
            case 1104:
                onShareSearchListener.onDrivingRouteShareUrlSearched(string, i2);
                break;
            case 1105:
                onShareSearchListener.onWalkRouteShareUrlSearched(string, i2);
                break;
        }
    }

    /* JADX INFO: renamed from: b */
    private static void m2072b(Message message) {
        List list = (List) message.obj;
        if (list == null || list.size() == 0) {
            return;
        }
        Iterator it = list.iterator();
        while (it.hasNext()) {
            ((NearbySearch.NearbyListener) it.next()).onNearbyInfoUploaded(message.what);
        }
    }

    /* JADX INFO: renamed from: c */
    private static void m2073c(Message message) {
        List<NearbySearch.NearbyListener> list;
        g gVar = (g) message.obj;
        if (gVar == null || (list = gVar.f1091a) == null || list.size() == 0) {
            return;
        }
        NearbySearchResult nearbySearchResult = message.what == 1000 ? gVar.f1092b : null;
        Iterator<NearbySearch.NearbyListener> it = list.iterator();
        while (it.hasNext()) {
            it.next().onNearbyInfoSearched(nearbySearchResult, message.what);
        }
    }

    /* JADX INFO: renamed from: d */
    private static void m2074d(Message message) {
        List list = (List) message.obj;
        if (list == null || list.size() == 0) {
            return;
        }
        Iterator it = list.iterator();
        while (it.hasNext()) {
            ((NearbySearch.NearbyListener) it.next()).onUserInfoCleared(message.what);
        }
    }

    /* JADX INFO: renamed from: e */
    private static void m2075e(Message message) {
        BusStationSearch.OnBusStationSearchListener onBusStationSearchListener;
        c cVar = (c) message.obj;
        if (cVar == null || (onBusStationSearchListener = cVar.f1084b) == null) {
            return;
        }
        onBusStationSearchListener.onBusStationSearched(message.what == 1000 ? cVar.f1083a : null, message.what);
    }

    /* JADX INFO: renamed from: f */
    private static void m2076f(Message message) {
        h hVar;
        PoiSearch.OnPoiSearchListener onPoiSearchListener;
        Bundle data;
        if (message.what == 600) {
            j jVar = (j) message.obj;
            if (jVar == null || (onPoiSearchListener = jVar.f1098b) == null || (data = message.getData()) == null) {
                return;
            }
            onPoiSearchListener.onPoiSearched(jVar.f1097a, data.getInt(MyLocationStyle.ERROR_CODE));
            return;
        }
        if (message.what != 602 || (hVar = (h) message.obj) == null) {
            return;
        }
        PoiSearch.OnPoiSearchListener onPoiSearchListener2 = hVar.f1094b;
        Bundle data2 = message.getData();
        if (data2 != null) {
            onPoiSearchListener2.onPoiItemSearched(hVar.f1093a, data2.getInt(MyLocationStyle.ERROR_CODE));
        }
    }

    /* JADX INFO: renamed from: g */
    private static void m2077g(Message message) {
        i iVar;
        PoiSearchV2.OnPoiSearchListener onPoiSearchListener;
        Bundle data;
        if (message.what == 603) {
            k kVar = (k) message.obj;
            if (kVar == null || (onPoiSearchListener = kVar.f1100b) == null || (data = message.getData()) == null) {
                return;
            }
            onPoiSearchListener.onPoiSearched(kVar.f1099a, data.getInt(MyLocationStyle.ERROR_CODE));
            return;
        }
        if (message.what != 604 || (iVar = (i) message.obj) == null) {
            return;
        }
        PoiSearchV2.OnPoiSearchListener onPoiSearchListener2 = iVar.f1096b;
        Bundle data2 = message.getData();
        if (data2 != null) {
            onPoiSearchListener2.onPoiItemSearched(iVar.f1095a, data2.getInt(MyLocationStyle.ERROR_CODE));
        }
    }

    /* JADX INFO: renamed from: h */
    private static void m2078h(Message message) {
        a aVar;
        if (message.what != 600 || (aVar = (a) message.obj) == null) {
            return;
        }
        AutoTSearch.OnChargeStationListener onChargeStationListener = aVar.f1080b;
        Bundle data = message.getData();
        if (data != null) {
            int i2 = data.getInt(MyLocationStyle.ERROR_CODE);
            if (onChargeStationListener != null) {
                onChargeStationListener.onChargeStationSearched(aVar.f1079a, i2);
            }
        }
    }

    /* JADX INFO: renamed from: i */
    private static void m2079i(Message message) {
        Inputtips.InputtipsListener inputtipsListener = (Inputtips.InputtipsListener) message.obj;
        if (inputtipsListener == null) {
            return;
        }
        inputtipsListener.onGetInputtips(message.what == 1000 ? message.getData().getParcelableArrayList("result") : null, message.what);
    }

    /* JADX INFO: renamed from: j */
    private static void m2080j(Message message) {
        f fVar;
        GeocodeSearch.OnGeocodeSearchListener onGeocodeSearchListener;
        GeocodeSearch.OnGeocodeSearchListener onGeocodeSearchListener2;
        if (message.what == 201) {
            l lVar = (l) message.obj;
            if (lVar == null || (onGeocodeSearchListener2 = lVar.f1102b) == null) {
                return;
            }
            onGeocodeSearchListener2.onRegeocodeSearched(lVar.f1101a, message.arg2);
            return;
        }
        if (message.what != 200 || (fVar = (f) message.obj) == null || (onGeocodeSearchListener = fVar.f1090b) == null) {
            return;
        }
        onGeocodeSearchListener.onGeocodeSearched(fVar.f1089a, message.arg2);
    }

    /* JADX INFO: renamed from: k */
    private static void m2081k(Message message) {
        DistrictSearch.OnDistrictSearchListener onDistrictSearchListener = (DistrictSearch.OnDistrictSearchListener) message.obj;
        if (onDistrictSearchListener == null) {
            return;
        }
        onDistrictSearchListener.onDistrictSearched((DistrictResult) message.getData().getParcelable("result"));
    }

    /* JADX INFO: renamed from: l */
    private static void m2082l(Message message) {
        BusLineSearch.OnBusLineSearchListener onBusLineSearchListener;
        b bVar = (b) message.obj;
        if (bVar == null || (onBusLineSearchListener = bVar.f1082b) == null) {
            return;
        }
        onBusLineSearchListener.onBusLineSearched(message.what == 1000 ? bVar.f1081a : null, message.what);
    }

    /* JADX INFO: renamed from: m */
    private static void m2083m(Message message) {
        Bundle data;
        RouteSearch.OnRouteSearchListener onRouteSearchListener = (RouteSearch.OnRouteSearchListener) message.obj;
        if (onRouteSearchListener == null) {
            return;
        }
        if (message.what == 100) {
            Bundle data2 = message.getData();
            if (data2 != null) {
                onRouteSearchListener.onBusRouteSearched((BusRouteResult) message.getData().getParcelable("result"), data2.getInt(MyLocationStyle.ERROR_CODE));
                return;
            }
            return;
        }
        if (message.what == 101) {
            Bundle data3 = message.getData();
            if (data3 != null) {
                onRouteSearchListener.onDriveRouteSearched((DriveRouteResult) message.getData().getParcelable("result"), data3.getInt(MyLocationStyle.ERROR_CODE));
                return;
            }
            return;
        }
        if (message.what == 102) {
            Bundle data4 = message.getData();
            if (data4 != null) {
                onRouteSearchListener.onWalkRouteSearched((WalkRouteResult) message.getData().getParcelable("result"), data4.getInt(MyLocationStyle.ERROR_CODE));
                return;
            }
            return;
        }
        if (message.what == 103) {
            Bundle data5 = message.getData();
            if (data5 != null) {
                onRouteSearchListener.onRideRouteSearched((RideRouteResult) message.getData().getParcelable("result"), data5.getInt(MyLocationStyle.ERROR_CODE));
                return;
            }
            return;
        }
        if (message.what != 104 || (data = message.getData()) == null) {
            return;
        }
        onRouteSearchListener.onRideRouteSearched((RideRouteResult) message.getData().getParcelable("result"), data.getInt(MyLocationStyle.ERROR_CODE));
    }

    /* JADX INFO: renamed from: n */
    private static void m2084n(Message message) {
        Bundle data;
        RouteSearchV2.OnRouteSearchListener onRouteSearchListener = (RouteSearchV2.OnRouteSearchListener) message.obj;
        if (onRouteSearchListener == null) {
            return;
        }
        if (message.what == 101) {
            Bundle data2 = message.getData();
            if (data2 != null) {
                onRouteSearchListener.onDriveRouteSearched((DriveRouteResultV2) message.getData().getParcelable("result"), data2.getInt(MyLocationStyle.ERROR_CODE));
                return;
            }
            return;
        }
        if (message.what == 100) {
            Bundle data3 = message.getData();
            if (data3 != null) {
                onRouteSearchListener.onBusRouteSearched((BusRouteResultV2) message.getData().getParcelable("result"), data3.getInt(MyLocationStyle.ERROR_CODE));
                return;
            }
            return;
        }
        if (message.what == 102) {
            Bundle data4 = message.getData();
            if (data4 != null) {
                onRouteSearchListener.onWalkRouteSearched((WalkRouteResultV2) message.getData().getParcelable("result"), data4.getInt(MyLocationStyle.ERROR_CODE));
                return;
            }
            return;
        }
        if (message.what != 103 || (data = message.getData()) == null) {
            return;
        }
        onRouteSearchListener.onRideRouteSearched((RideRouteResultV2) message.getData().getParcelable("result"), data.getInt(MyLocationStyle.ERROR_CODE));
    }

    /* JADX INFO: renamed from: o */
    private static void m2085o(Message message) {
        Bundle data;
        RouteSearch.OnTruckRouteSearchListener onTruckRouteSearchListener = (RouteSearch.OnTruckRouteSearchListener) message.obj;
        if (onTruckRouteSearchListener == null || message.what != 104 || (data = message.getData()) == null) {
            return;
        }
        onTruckRouteSearchListener.onTruckRouteSearched((TruckRouteRestult) message.getData().getParcelable("result"), data.getInt(MyLocationStyle.ERROR_CODE));
    }

    /* JADX INFO: renamed from: p */
    private static void m2086p(Message message) {
        Bundle data;
        RouteSearch.OnRoutePlanSearchListener onRoutePlanSearchListener = (RouteSearch.OnRoutePlanSearchListener) message.obj;
        if (onRoutePlanSearchListener == null || message.what != 105 || (data = message.getData()) == null) {
            return;
        }
        int i2 = data.getInt(MyLocationStyle.ERROR_CODE);
        DriveRoutePlanResult driveRoutePlanResult = (DriveRoutePlanResult) message.getData().getParcelable("result");
        if (onRoutePlanSearchListener != null) {
            onRoutePlanSearchListener.onDriveRoutePlanSearched(driveRoutePlanResult, i2);
        }
    }

    /* JADX INFO: renamed from: q */
    private static void m2087q(Message message) {
        d dVar;
        if (message.what == 700) {
            e eVar = (e) message.obj;
            if (eVar == null) {
                return;
            }
            eVar.f1088b.onCloudSearched(eVar.f1087a, message.arg2);
            return;
        }
        if (message.what != 701 || (dVar = (d) message.obj) == null) {
            return;
        }
        dVar.f1086b.onCloudItemDetailSearched(dVar.f1085a, message.arg2);
    }

    /* JADX INFO: renamed from: r */
    private static void m2088r(Message message) {
        n nVar;
        WeatherSearch.OnWeatherSearchListener onWeatherSearchListener;
        Bundle data;
        WeatherSearch.OnWeatherSearchListener onWeatherSearchListener2;
        Bundle data2;
        if (message.what == 1301) {
            o oVar = (o) message.obj;
            if (oVar == null || (onWeatherSearchListener2 = oVar.f1108b) == null || (data2 = message.getData()) == null) {
                return;
            }
            onWeatherSearchListener2.onWeatherLiveSearched(oVar.f1107a, data2.getInt(MyLocationStyle.ERROR_CODE));
            return;
        }
        if (message.what != 1302 || (nVar = (n) message.obj) == null || (onWeatherSearchListener = nVar.f1106b) == null || (data = message.getData()) == null) {
            return;
        }
        onWeatherSearchListener.onWeatherForecastSearched(nVar.f1105a, data.getInt(MyLocationStyle.ERROR_CODE));
    }

    /* JADX INFO: renamed from: s */
    private static void m2089s(Message message) {
        RoutePOISearch.OnRoutePOISearchListener onRoutePOISearchListener;
        Bundle data;
        m mVar = (m) message.obj;
        if (mVar == null || (onRoutePOISearchListener = mVar.f1104b) == null || (data = message.getData()) == null) {
            return;
        }
        onRoutePOISearchListener.onRoutePoiSearched(mVar.f1103a, data.getInt(MyLocationStyle.ERROR_CODE));
    }

    /* JADX INFO: renamed from: t */
    private static void m2090t(Message message) {
        Bundle data;
        DistanceSearch.OnDistanceSearchListener onDistanceSearchListener = (DistanceSearch.OnDistanceSearchListener) message.obj;
        if (onDistanceSearchListener == null || message.what != 400 || (data = message.getData()) == null) {
            return;
        }
        onDistanceSearchListener.onDistanceSearched((DistanceResult) message.getData().getParcelable("result"), data.getInt(MyLocationStyle.ERROR_CODE));
    }
}
