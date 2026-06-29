package io.dcloud.feature.weex_amap.adapter.circle;

import com.alibaba.fastjson.JSONArray;
import com.alibaba.fastjson.JSONObject;
import com.amap.api.maps.model.Circle;
import com.amap.api.maps.model.CircleOptions;
import com.amap.api.maps.model.LatLng;
import com.taobao.weex.WXSDKInstance;
import com.taobao.weex.utils.WXViewUtils;
import io.dcloud.feature.uniapp.utils.UniUtils;
import io.dcloud.feature.weex_amap.adapter.Constant;
import io.dcloud.feature.weex_amap.adapter.MapAbsMgr;
import io.dcloud.feature.weex_amap.adapter.MapResourceUtils;
import io.dcloud.feature.weex_amap.adapter.WXMapView;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes2.dex */
public class CircleMgr extends MapAbsMgr {
    ArrayList<Circle> mCircleCaches;

    public CircleMgr(WXSDKInstance instance, WXMapView map) {
        super(instance, map);
        this.mCircleCaches = new ArrayList<>();
    }

    public void setCircles(JSONArray circles) {
        clearCircles();
        if (circles != null) {
            for (int i = 0; i < circles.size(); i++) {
                CircleOptions circleOptionsCreateCircleOptions = createCircleOptions(circles.getJSONObject(i));
                if (circleOptionsCreateCircleOptions != null) {
                    this.mCircleCaches.add(this.mMap.getMap().addCircle(circleOptionsCreateCircleOptions));
                }
            }
        }
    }

    private CircleOptions createCircleOptions(JSONObject item) {
        CircleOptions circleOptions = null;
        if (item != null && item.containsKey(Constant.JSONKEY.LATITUDE)) {
            circleOptions = new CircleOptions();
            circleOptions.center(new LatLng(UniUtils.getDouble(item.get(Constant.JSONKEY.LATITUDE)), UniUtils.getDouble(item.get(Constant.JSONKEY.LONGITUDE))));
            if (item.containsKey("color")) {
                circleOptions.strokeColor(MapResourceUtils.getColor(item.getString("color")));
            }
            if (item.containsKey(Constant.Name.FILL_COLOR)) {
                circleOptions.fillColor(MapResourceUtils.getColor(item.getString(Constant.Name.FILL_COLOR)));
            }
            if (item.containsKey(Constant.Name.RADIUS)) {
                circleOptions.radius(UniUtils.parseFloat(item.get(Constant.Name.RADIUS)));
            }
            if (item.containsKey(Constant.Name.STROKE_WIDTH)) {
                circleOptions.strokeWidth(WXViewUtils.getRealPxByWidth2(UniUtils.parseFloat(item.get(Constant.Name.STROKE_WIDTH)), this.mInstance.getInstanceViewPortWidthWithFloat()));
            }
        }
        return circleOptions;
    }

    public void clearCircles() {
        ArrayList<Circle> arrayList = this.mCircleCaches;
        if (arrayList != null) {
            for (Circle circle : arrayList) {
                if (circle != null) {
                    circle.remove();
                }
            }
        }
    }
}
