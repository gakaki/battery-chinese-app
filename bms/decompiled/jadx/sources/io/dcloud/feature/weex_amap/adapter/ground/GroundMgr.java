package io.dcloud.feature.weex_amap.adapter.ground;

import android.graphics.Bitmap;
import android.net.Uri;
import android.text.TextUtils;
import androidx.core.app.NotificationCompat;
import com.alibaba.fastjson.JSONObject;
import com.amap.api.maps.model.BitmapDescriptor;
import com.amap.api.maps.model.BitmapDescriptorFactory;
import com.amap.api.maps.model.GroundOverlay;
import com.amap.api.maps.model.GroundOverlayOptions;
import com.amap.api.maps.model.LatLng;
import com.amap.api.maps.model.LatLngBounds;
import com.taobao.weex.WXSDKInstance;
import com.taobao.weex.common.Constants;
import com.taobao.weex.p024ui.component.WXImage;
import io.dcloud.application.DCLoudApplicationImpl;
import io.dcloud.feature.uniapp.bridge.UniJSCallback;
import io.dcloud.feature.uniapp.utils.UniUtils;
import io.dcloud.feature.uniapp.utils.bitmap.BitmapLoadCallback;
import io.dcloud.feature.weex.adapter.FrescoLoadUtil;
import io.dcloud.feature.weex_amap.C2381R;
import io.dcloud.feature.weex_amap.adapter.Constant;
import io.dcloud.feature.weex_amap.adapter.MapAbsMgr;
import io.dcloud.feature.weex_amap.adapter.WXMapView;
import java.util.HashMap;
import java.util.Iterator;

/* JADX INFO: loaded from: classes2.dex */
public class GroundMgr extends MapAbsMgr {
    HashMap<String, GroundOverlay> mGroundCaches;

    public GroundMgr(WXSDKInstance instance, WXMapView map) {
        super(instance, map);
        this.mGroundCaches = new HashMap<>();
    }

    public void addGroundOverlay(JSONObject ops, UniJSCallback callback) {
        editGroundOverlay(ops, callback);
    }

    public void updateGroundOverlay(JSONObject ops, UniJSCallback callback) {
        editGroundOverlay(ops, callback);
    }

    private void editGroundOverlay(JSONObject ops, UniJSCallback callback) {
        HashMap map = new HashMap();
        try {
            if (ops.containsKey("id") && ops.containsKey("src") && ops.containsKey("bounds")) {
                String string = ops.getString("id");
                boolean z = !this.mGroundCaches.containsKey(string);
                String string2 = ops.getString("src");
                JSONObject jSONObject = ops.getJSONObject("bounds");
                boolean booleanValue = ops.containsKey("visible") ? ops.getBooleanValue("visible") : true;
                int iIntValue = UniUtils.getInteger(ops.get(Constant.JSONKEY.ZINDEX), 1).intValue();
                float f = 0.0f;
                if (ops.containsKey("opacity")) {
                    float floatValue = ops.getFloatValue("opacity");
                    if (floatValue < 1.0f) {
                        f = floatValue <= 0.0f ? 1.0f : 1.0f - floatValue;
                    }
                }
                LatLngBounds bounds = getBounds(jSONObject);
                if (bounds == null) {
                    map.put("type", Constants.Event.FAIL);
                    map.put(NotificationCompat.CATEGORY_MESSAGE, DCLoudApplicationImpl.self().getContext().getString(C2381R.string.dcloud_feature_weex_amap_msg_bounds_create_fail));
                    callback.invoke(map);
                    return;
                } else {
                    if (z) {
                        GroundOverlayOptions groundOverlayOptions = new GroundOverlayOptions();
                        groundOverlayOptions.visible(booleanValue);
                        groundOverlayOptions.transparency(f);
                        groundOverlayOptions.zIndex(iIntValue);
                        groundOverlayOptions.positionFromBounds(bounds);
                        loadImageToIcon(string, string2, groundOverlayOptions, null, callback);
                        return;
                    }
                    GroundOverlay groundOverlay = this.mGroundCaches.get(string);
                    groundOverlay.setVisible(booleanValue);
                    groundOverlay.setTransparency(f);
                    groundOverlay.setZIndex(iIntValue);
                    groundOverlay.setPositionFromBounds(bounds);
                    loadImageToIcon(string, string2, null, groundOverlay, callback);
                    return;
                }
            }
            map.put("type", Constants.Event.FAIL);
            map.put(NotificationCompat.CATEGORY_MESSAGE, DCLoudApplicationImpl.self().getContext().getString(C2381R.string.dcloud_feature_weex_amap_msg_bounds_cannot_null));
            callback.invoke(map);
        } catch (Exception e) {
            e.printStackTrace();
            map.put("type", Constants.Event.FAIL);
            map.put(NotificationCompat.CATEGORY_MESSAGE, e.getMessage());
            callback.invoke(map);
        }
    }

    public void removeGroundOverlay(String id, UniJSCallback callback) {
        HashMap map = new HashMap();
        try {
            HashMap<String, GroundOverlay> map2 = this.mGroundCaches;
            if (map2 != null && map2.size() > 0 && !TextUtils.isEmpty(id) && this.mGroundCaches.containsKey(id)) {
                this.mGroundCaches.remove(id).remove();
            }
            map.put("type", WXImage.SUCCEED);
            callback.invoke(map);
        } catch (Exception e) {
            e.printStackTrace();
            map.put("type", Constants.Event.FAIL);
            map.put(NotificationCompat.CATEGORY_MESSAGE, e.getMessage());
            callback.invoke(map);
        }
    }

    private void loadImageToIcon(final String id, String src, final GroundOverlayOptions options, final GroundOverlay current, final UniJSCallback callback) {
        FrescoLoadUtil.getInstance().loadImageBitmap(this.mInstance.getContext(), this.mInstance.rewriteUri(Uri.parse(src), "image").toString(), new BitmapLoadCallback<Bitmap>() { // from class: io.dcloud.feature.weex_amap.adapter.ground.GroundMgr.1
            @Override // io.dcloud.feature.uniapp.utils.bitmap.BitmapLoadCallback
            public void onSuccess(String url, Bitmap result) {
                BitmapDescriptor bitmapDescriptorFromBitmap = BitmapDescriptorFactory.fromBitmap(result);
                GroundOverlay groundOverlay = current;
                if (groundOverlay != null) {
                    groundOverlay.setImage(bitmapDescriptorFromBitmap);
                    return;
                }
                GroundOverlayOptions groundOverlayOptions = options;
                if (groundOverlayOptions != null) {
                    groundOverlayOptions.image(bitmapDescriptorFromBitmap);
                    GroundOverlay groundOverlayAddGroundOverlay = GroundMgr.this.mMap.getMap().addGroundOverlay(options);
                    if (groundOverlayAddGroundOverlay != null) {
                        GroundMgr.this.mGroundCaches.put(id, groundOverlayAddGroundOverlay);
                        if (callback != null) {
                            HashMap map = new HashMap();
                            map.put("type", WXImage.SUCCEED);
                            callback.invoke(map);
                            return;
                        }
                        return;
                    }
                    HashMap map2 = new HashMap();
                    map2.put("type", Constants.Event.FAIL);
                    callback.invoke(map2);
                }
            }

            @Override // io.dcloud.feature.uniapp.utils.bitmap.BitmapLoadCallback
            public void onFailure(String url, Throwable throwable) {
                HashMap map = new HashMap();
                map.put("type", Constants.Event.FAIL);
                callback.invoke(map);
            }
        });
    }

    private LatLngBounds getBounds(JSONObject boundsJson) {
        if (boundsJson == null || !boundsJson.containsKey("southwest") || !boundsJson.containsKey("northeast")) {
            return null;
        }
        JSONObject jSONObject = boundsJson.getJSONObject("southwest");
        JSONObject jSONObject2 = boundsJson.getJSONObject("northeast");
        if (jSONObject != null && jSONObject2 != null && jSONObject.containsKey(Constant.JSONKEY.LATITUDE) && jSONObject.containsKey(Constant.JSONKEY.LONGITUDE) && jSONObject2.containsKey(Constant.JSONKEY.LATITUDE) && jSONObject2.containsKey(Constant.JSONKEY.LONGITUDE)) {
            return new LatLngBounds(new LatLng(jSONObject.getDoubleValue(Constant.JSONKEY.LATITUDE), jSONObject.getDoubleValue(Constant.JSONKEY.LONGITUDE)), new LatLng(jSONObject2.getDoubleValue(Constant.JSONKEY.LATITUDE), jSONObject2.getDoubleValue(Constant.JSONKEY.LONGITUDE)));
        }
        return null;
    }

    public void destroy() {
        HashMap<String, GroundOverlay> map = this.mGroundCaches;
        if (map != null && map.size() > 0) {
            Iterator<String> it = this.mGroundCaches.keySet().iterator();
            while (it.hasNext()) {
                GroundOverlay groundOverlay = this.mGroundCaches.get(it.next());
                if (groundOverlay != null && groundOverlay.isVisible()) {
                    groundOverlay.remove();
                }
            }
        }
        this.mGroundCaches.clear();
    }
}
