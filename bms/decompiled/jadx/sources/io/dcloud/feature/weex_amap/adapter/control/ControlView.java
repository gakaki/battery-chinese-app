package io.dcloud.feature.weex_amap.adapter.control;

import android.content.Context;
import android.graphics.Bitmap;
import android.net.Uri;
import android.view.View;
import android.widget.FrameLayout;
import android.widget.ImageView;
import com.alibaba.fastjson.JSONObject;
import com.taobao.weex.WXSDKInstance;
import com.taobao.weex.utils.WXViewUtils;
import io.dcloud.feature.uniapp.utils.UniUtils;
import io.dcloud.feature.uniapp.utils.bitmap.BitmapLoadCallback;
import io.dcloud.feature.weex.adapter.FrescoLoadUtil;
import io.dcloud.feature.weex_amap.adapter.Constant;
import io.dcloud.feature.weex_amap.adapter.MapResourceUtils;
import java.util.HashMap;

/* JADX INFO: loaded from: classes2.dex */
public class ControlView {
    public boolean clickable;
    public String iconPath;

    /* JADX INFO: renamed from: id */
    public String f6256id;
    private WXSDKInstance mInstance;
    private ImageView mView;
    public JSONObject position;
    private String ref;
    private FrameLayout rootView;

    public ControlView(WXSDKInstance instance, String ref, String id, JSONObject data, FrameLayout rootView) {
        this.clickable = false;
        if (data.containsKey(Constant.JSONKEY.ICONPATH) && data.containsKey("position")) {
            this.mInstance = instance;
            this.ref = ref;
            this.rootView = rootView;
            this.iconPath = data.getString(Constant.JSONKEY.ICONPATH);
            this.position = data.getJSONObject("position");
            this.f6256id = id;
            if (data.containsKey("clickable")) {
                this.clickable = UniUtils.getBoolean(data.get("clickable"), false).booleanValue();
            }
            createView(instance.getContext(), rootView);
        }
    }

    private void createView(Context context, FrameLayout rootView) {
        this.mView = new ImageView(context);
        loadIcon();
    }

    public void update(JSONObject data) {
        if (data.containsKey(Constant.JSONKEY.ICONPATH)) {
            this.iconPath = data.getString(Constant.JSONKEY.ICONPATH);
        }
        if (data.containsKey("position")) {
            this.position = data.getJSONObject("position");
        }
        if (data.containsKey("clickable")) {
            this.clickable = UniUtils.getBoolean(data.get("clickable"), false).booleanValue();
        }
    }

    private void loadIcon() {
        int i;
        int i2;
        int i3;
        JSONObject jSONObject = this.position;
        if (jSONObject != null) {
            int realPxByWidth2 = jSONObject.containsKey("width") ? WXViewUtils.getRealPxByWidth2(UniUtils.parseInt(this.position.get("width")), this.mInstance.getInstanceViewPortWidthWithFloat()) : -2;
            int realPxByWidth22 = this.position.containsKey("height") ? WXViewUtils.getRealPxByWidth2(UniUtils.parseInt(this.position.get("height")), this.mInstance.getInstanceViewPortWidthWithFloat()) : -2;
            i = this.position.containsKey("top") ? UniUtils.parseInt(this.position.get("top")) : 0;
            i = this.position.containsKey("left") ? UniUtils.parseInt(this.position.get("left")) : 0;
            i2 = realPxByWidth2;
            i3 = realPxByWidth22;
        } else {
            i = 0;
            i2 = -2;
            i3 = -2;
        }
        if (this.clickable) {
            this.mView.setOnClickListener(new View.OnClickListener() { // from class: io.dcloud.feature.weex_amap.adapter.control.ControlView.1
                @Override // android.view.View.OnClickListener
                public void onClick(View v) {
                    HashMap map = new HashMap();
                    JSONObject jSONObject2 = new JSONObject();
                    jSONObject2.put("controlId", MapResourceUtils.getId(ControlView.this.f6256id));
                    map.put("detail", jSONObject2);
                    ControlView.this.mInstance.fireEvent(ControlView.this.ref, Constant.EVENT.BIND_CONTROL_TAP, map);
                }
            });
        } else {
            this.mView.setOnClickListener(null);
        }
        FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(i2, i3);
        layoutParams.leftMargin = WXViewUtils.getRealPxByWidth2(i, this.mInstance.getInstanceViewPortWidthWithFloat());
        layoutParams.topMargin = WXViewUtils.getRealPxByWidth2(i, this.mInstance.getInstanceViewPortWidthWithFloat());
        this.rootView.addView(this.mView, layoutParams);
        FrescoLoadUtil.getInstance().loadImageBitmap(this.mInstance.getContext(), this.mInstance.rewriteUri(Uri.parse(this.iconPath), "image").toString(), i2, i3, new BitmapLoadCallback<Bitmap>() { // from class: io.dcloud.feature.weex_amap.adapter.control.ControlView.2
            @Override // io.dcloud.feature.uniapp.utils.bitmap.BitmapLoadCallback
            public void onFailure(String url, Throwable throwable) {
            }

            @Override // io.dcloud.feature.uniapp.utils.bitmap.BitmapLoadCallback
            public void onSuccess(String url, Bitmap result) {
                ControlView.this.mView.setImageBitmap(result);
            }
        });
    }

    public void destroy() {
        ImageView imageView = this.mView;
        if (imageView != null) {
            imageView.setImageBitmap(null);
        }
    }
}
