package io.dcloud.feature.weex_amap.adapter.polyline;

import android.net.Uri;
import com.alibaba.fastjson.JSONArray;
import com.alibaba.fastjson.JSONObject;
import com.amap.api.maps.model.BitmapDescriptor;
import com.amap.api.maps.model.BitmapDescriptorFactory;
import com.amap.api.maps.model.Polyline;
import com.amap.api.maps.model.PolylineOptions;
import com.taobao.weex.WXSDKInstance;
import com.taobao.weex.utils.WXUtils;
import com.taobao.weex.utils.WXViewUtils;
import io.dcloud.feature.weex_amap.C2381R;
import io.dcloud.feature.weex_amap.adapter.MapAbsMgr;
import io.dcloud.feature.weex_amap.adapter.MapResourceUtils;
import io.dcloud.feature.weex_amap.adapter.WXMapView;
import java.util.ArrayList;
import java.util.Iterator;

/* JADX INFO: loaded from: classes2.dex */
public class PolylineMgr extends MapAbsMgr {
    ArrayList<Polyline> mPolylineCaches;

    public PolylineMgr(WXSDKInstance instance, WXMapView map) {
        super(instance, map);
        this.mPolylineCaches = new ArrayList<>();
    }

    public void setPolyline(JSONArray polylines) {
        Polyline polylineAddPolyline;
        if (polylines != null && polylines.size() > 0) {
            ArrayList arrayList = new ArrayList();
            for (int i = 0; i < polylines.size(); i++) {
                PolylineOptions polylineOptionsCreatePolylineOptions = createPolylineOptions(polylines.getJSONObject(i));
                if (polylineOptionsCreatePolylineOptions != null && (polylineAddPolyline = this.mMap.getMap().addPolyline(polylineOptionsCreatePolylineOptions)) != null) {
                    arrayList.add(polylineAddPolyline);
                }
            }
            clearPolylines();
            if (arrayList.size() > 0) {
                this.mPolylineCaches.addAll(arrayList);
                return;
            }
            return;
        }
        clearPolylines();
    }

    public PolylineOptions createPolylineOptions(JSONObject item) {
        PolylineOptions polylineOptions = null;
        if (item != null && item.containsKey("points")) {
            polylineOptions = new PolylineOptions();
            polylineOptions.setPoints(MapResourceUtils.crateLatLngs(item.getJSONArray("points")));
            if (item.containsKey("width")) {
                polylineOptions.width(WXViewUtils.getRealSubPxByWidth(WXUtils.getFloat(item.getString("width")), this.mInstance.getInstanceViewPortWidthWithFloat()));
            }
            if (item.containsKey("colorList")) {
                JSONArray jSONArray = item.getJSONArray("colorList");
                if (jSONArray != null && jSONArray.size() > 0) {
                    ArrayList arrayList = new ArrayList();
                    Iterator<Object> it = jSONArray.iterator();
                    while (it.hasNext()) {
                        arrayList.add(Integer.valueOf(MapResourceUtils.getColor(it.next().toString())));
                    }
                    polylineOptions.colorValues(arrayList).useGradient(true);
                }
            } else if (item.containsKey("color")) {
                polylineOptions.color(MapResourceUtils.getColor(item.getString("color")));
            }
            if (item.containsKey("dottedLine") && item.getBoolean("dottedLine").booleanValue()) {
                polylineOptions.setDottedLine(true);
                polylineOptions.setDottedLineType(0);
            } else {
                polylineOptions.setDottedLine(false);
            }
            if (item.containsKey("arrowLine") && item.getBoolean("arrowLine").booleanValue()) {
                polylineOptions.setUseTexture(true);
                if (item.containsKey("arrowIconPath")) {
                    BitmapDescriptor bitmapDescriptorFromPath = BitmapDescriptorFactory.fromPath(this.mInstance.rewriteUri(Uri.parse(item.getString("arrowIconPath")), "image").getPath());
                    if (bitmapDescriptorFromPath != null) {
                        polylineOptions.setCustomTexture(bitmapDescriptorFromPath);
                    }
                } else {
                    BitmapDescriptor bitmapDescriptorFromResource = BitmapDescriptorFactory.fromResource(C2381R.drawable.dcloud_traffic_texture_blue);
                    if (bitmapDescriptorFromResource != null) {
                        polylineOptions.setCustomTexture(bitmapDescriptorFromResource);
                    }
                }
            } else {
                polylineOptions.setUseTexture(false);
            }
        }
        return polylineOptions;
    }

    public void clearPolylines() {
        ArrayList<Polyline> arrayList = this.mPolylineCaches;
        if (arrayList != null) {
            Iterator<Polyline> it = arrayList.iterator();
            while (it.hasNext()) {
                it.next().remove();
            }
            this.mPolylineCaches.clear();
        }
    }
}
