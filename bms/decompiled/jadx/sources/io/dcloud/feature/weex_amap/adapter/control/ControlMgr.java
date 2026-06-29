package io.dcloud.feature.weex_amap.adapter.control;

import android.widget.FrameLayout;
import com.alibaba.fastjson.JSONArray;
import com.alibaba.fastjson.JSONObject;
import com.taobao.weex.WXSDKInstance;
import io.dcloud.feature.weex_amap.adapter.MapAbsMgr;
import io.dcloud.feature.weex_amap.adapter.WXMapView;
import java.util.HashMap;
import java.util.concurrent.ConcurrentHashMap;

/* JADX INFO: loaded from: classes2.dex */
public class ControlMgr extends MapAbsMgr {
    private ConcurrentHashMap<String, ControlView> mConcurrentCaches;
    private FrameLayout mControlRootView;
    private String mRef;

    public ControlMgr(WXSDKInstance instance, String ref, WXMapView map, FrameLayout container) {
        super(instance, map);
        this.mRef = ref;
        this.mConcurrentCaches = new ConcurrentHashMap<>();
        FrameLayout frameLayout = new FrameLayout(instance.getContext());
        this.mControlRootView = frameLayout;
        container.addView(frameLayout, 1, new FrameLayout.LayoutParams(-1, -1));
    }

    public void setControls(JSONArray array) {
        if (array == null || array.size() <= 0) {
            return;
        }
        HashMap map = new HashMap();
        for (int i = 0; i < array.size(); i++) {
            JSONObject jSONObject = array.getJSONObject(i);
            String strValueOf = String.valueOf(jSONObject.hashCode());
            if (jSONObject.containsKey("id")) {
                strValueOf = jSONObject.getString("id");
            }
            if (this.mConcurrentCaches.containsKey(strValueOf)) {
                ControlView controlViewRemove = this.mConcurrentCaches.remove(strValueOf);
                controlViewRemove.update(jSONObject);
                map.put(strValueOf, controlViewRemove);
            } else {
                map.put(strValueOf, new ControlView(this.mInstance, this.mRef, strValueOf, jSONObject, this.mControlRootView));
            }
        }
        removeDiscardControl(this.mConcurrentCaches);
        this.mConcurrentCaches.putAll(map);
    }

    private void removeDiscardControl(ConcurrentHashMap<String, ControlView> caches) {
        for (int i = 0; i < caches.size(); i++) {
            caches.get(Integer.valueOf(i)).destroy();
        }
        this.mConcurrentCaches.clear();
    }
}
