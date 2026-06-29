package io.dcloud.feature.weex_amap.adapter.polygon;

import com.alibaba.fastjson.JSONArray;
import com.alibaba.fastjson.JSONObject;
import com.amap.api.maps.model.Polygon;
import com.amap.api.maps.model.PolygonOptions;
import com.taobao.weex.WXSDKInstance;
import com.taobao.weex.utils.WXViewUtils;
import io.dcloud.feature.uniapp.utils.UniUtils;
import io.dcloud.feature.weex_amap.adapter.Constant;
import io.dcloud.feature.weex_amap.adapter.MapAbsMgr;
import io.dcloud.feature.weex_amap.adapter.MapResourceUtils;
import io.dcloud.feature.weex_amap.adapter.WXMapView;
import java.util.ArrayList;
import java.util.Iterator;

/* JADX INFO: loaded from: classes2.dex */
public class PolygonMgr extends MapAbsMgr {
    ArrayList<Polygon> mPolygonCaches;

    public PolygonMgr(WXSDKInstance instance, WXMapView map) {
        super(instance, map);
        this.mPolygonCaches = new ArrayList<>();
    }

    public void setPolygon(JSONArray polygons) {
        if (polygons != null && polygons.size() > 0) {
            ArrayList arrayList = new ArrayList();
            for (int i = 0; i < polygons.size(); i++) {
                PolygonOptions polygonOptionsCreatePolygonOptions = createPolygonOptions(polygons.getJSONObject(i));
                if (polygonOptionsCreatePolygonOptions != null) {
                    arrayList.add(this.mMap.getMap().addPolygon(polygonOptionsCreatePolygonOptions));
                }
            }
            clearPolygon();
            if (arrayList.size() > 0) {
                this.mPolygonCaches.addAll(arrayList);
                return;
            }
            return;
        }
        clearPolygon();
    }

    private PolygonOptions createPolygonOptions(JSONObject item) {
        PolygonOptions polygonOptions = null;
        if (item != null && item.containsKey("points")) {
            polygonOptions = new PolygonOptions();
            polygonOptions.addAll(MapResourceUtils.crateLatLngs(item.getJSONArray("points")));
            if (item.containsKey(Constant.Name.STROKE_WIDTH)) {
                polygonOptions.strokeWidth(WXViewUtils.getRealSubPxByWidth(UniUtils.getFloat(item.get(Constant.Name.STROKE_WIDTH)), this.mInstance.getInstanceViewPortWidthWithFloat()));
            }
            if (item.containsKey(Constant.Name.STROKE_COLOR)) {
                polygonOptions.strokeColor(MapResourceUtils.getColor(item.getString(Constant.Name.STROKE_COLOR)));
            }
            if (item.containsKey(Constant.Name.FILL_COLOR)) {
                polygonOptions.fillColor(MapResourceUtils.getColor(item.getString(Constant.Name.FILL_COLOR)));
            }
            if (item.containsKey(Constant.JSONKEY.ZINDEX)) {
                polygonOptions.zIndex(item.getFloat(Constant.JSONKEY.ZINDEX).floatValue());
            }
        }
        return polygonOptions;
    }

    public void clearPolygon() {
        ArrayList<Polygon> arrayList = this.mPolygonCaches;
        if (arrayList != null) {
            Iterator<Polygon> it = arrayList.iterator();
            while (it.hasNext()) {
                it.next().remove();
            }
            this.mPolygonCaches.clear();
        }
    }
}
