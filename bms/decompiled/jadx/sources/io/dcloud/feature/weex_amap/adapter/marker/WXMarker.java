package io.dcloud.feature.weex_amap.adapter.marker;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.net.Uri;
import android.text.TextUtils;
import android.widget.ImageView;
import android.widget.LinearLayout;
import com.alibaba.fastjson.JSONArray;
import com.alibaba.fastjson.JSONObject;
import com.amap.api.maps.model.BitmapDescriptor;
import com.amap.api.maps.model.BitmapDescriptorFactory;
import com.amap.api.maps.model.LatLng;
import com.amap.api.maps.model.Marker;
import com.amap.api.maps.model.MarkerOptions;
import com.amap.api.maps.model.animation.Animation;
import com.amap.api.maps.model.animation.AnimationSet;
import com.amap.api.maps.model.animation.RotateAnimation;
import com.amap.api.maps.model.animation.TranslateAnimation;
import com.amap.api.maps.utils.overlay.MovingPointOverlay;
import com.taobao.weex.WXSDKInstance;
import com.taobao.weex.bridge.JSCallback;
import com.taobao.weex.common.Constants;
import com.taobao.weex.p024ui.component.WXImage;
import com.taobao.weex.utils.WXViewUtils;
import io.dcloud.feature.uniapp.utils.UniUtils;
import io.dcloud.feature.uniapp.utils.bitmap.BitmapLoadCallback;
import io.dcloud.feature.weex.adapter.FrescoLoadUtil;
import io.dcloud.feature.weex_amap.C2381R;
import io.dcloud.feature.weex_amap.adapter.Constant;
import io.dcloud.feature.weex_amap.adapter.MapResourceUtils;
import io.dcloud.feature.weex_amap.adapter.WXMapView;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public class WXMarker implements IUniMarker {
    private MarkerCallout mCallout;
    private WXSDKInstance mInstance;
    private MarkerLabel mLabel;
    private Marker mMarker;
    private String mid;
    private int mWidth = -1;
    private int mHeight = -1;
    private boolean mJoinCluster = false;
    MovingPointOverlay mSmoothMarker = null;

    public MarkerCallout getCallout() {
        return this.mCallout;
    }

    public int getHeight() {
        return this.mHeight;
    }

    public String getId() {
        return this.mid;
    }

    @Override // io.dcloud.feature.weex_amap.adapter.marker.IUniMarker
    public Marker getInstance() {
        return this.mMarker;
    }

    public MarkerLabel getLabel() {
        return this.mLabel;
    }

    public int getWidth() {
        return this.mWidth;
    }

    public boolean isJoinCluster() {
        return this.mJoinCluster;
    }

    public void setCallout(MarkerCallout mCallout) {
        this.mCallout = mCallout;
    }

    public WXMarker(WXSDKInstance instance, WXMapView mapView, JSONObject data, String id) {
        this.mInstance = instance;
        this.mid = id;
        this.mMarker = mapView.getMap().addMarker(createMarkerOptions(data));
        initCalloutAndLabel(this.mInstance.getContext(), mapView, data);
    }

    public void isShowInfoWindow() {
        MarkerCallout markerCallout = this.mCallout;
        if (markerCallout == null || !markerCallout.isAlwaysDisPlay()) {
            return;
        }
        this.mCallout.setVisible(true);
    }

    private MarkerOptions createMarkerOptions(JSONObject m) {
        MarkerOptions markerOptions = new MarkerOptions();
        setPosition(m, markerOptions);
        setTitle(m, markerOptions);
        setZIndex(m, markerOptions);
        setIconInfo(m, markerOptions);
        setRotate(m, markerOptions);
        setAlphe(m, markerOptions);
        setAnchor(m, markerOptions);
        setSnippet(m, markerOptions);
        if (m.containsKey(Constant.JSONKEY.JOIN_CLUSTER)) {
            this.mJoinCluster = m.getBooleanValue(Constant.JSONKEY.JOIN_CLUSTER);
        }
        return markerOptions;
    }

    public void updateMarkerOptions(JSONObject m) {
        if (getInstance() != null) {
            setPosition(m, null);
            setTitle(m, null);
            setZIndex(m, null);
            setIconInfo(m, null);
            setRotate(m, null);
            setAlphe(m, null);
            setAnchor(m, null);
            setSnippet(m, null);
            if (m.containsKey(Constant.JSONKEY.JOIN_CLUSTER)) {
                this.mJoinCluster = m.getBooleanValue(Constant.JSONKEY.JOIN_CLUSTER);
            }
        }
    }

    private void setPosition(JSONObject m, MarkerOptions options) {
        LatLng latLng = new LatLng(m.getDouble(Constant.JSONKEY.LATITUDE).doubleValue(), m.getDouble(Constant.JSONKEY.LONGITUDE).doubleValue());
        if (getInstance() == null) {
            if (options != null) {
                options.position(latLng);
                return;
            }
            return;
        }
        try {
            getInstance().setPosition(latLng);
            MarkerCallout markerCallout = this.mCallout;
            if (markerCallout != null) {
                markerCallout.setPosition(latLng);
            }
            MarkerLabel markerLabel = this.mLabel;
            if (markerLabel != null) {
                markerLabel.setPosition(latLng);
            }
        } catch (Exception unused) {
        }
    }

    private void setTitle(JSONObject m, MarkerOptions options) {
        if (m.containsKey("title")) {
            String string = m.getString("title");
            if (getInstance() != null && !TextUtils.isEmpty(getInstance().getTitle()) && !getInstance().getTitle().equals(string)) {
                getInstance().setTitle(string);
            } else if (options != null) {
                options.title(string);
            }
        }
    }

    private void setZIndex(JSONObject m, MarkerOptions options) {
        if (m.containsKey(Constant.JSONKEY.ZINDEX)) {
            float fFloatValue = m.getFloat(Constant.JSONKEY.ZINDEX).floatValue();
            if (getInstance() != null && fFloatValue != getInstance().getZIndex()) {
                getInstance().setZIndex(fFloatValue);
            } else if (options != null) {
                options.zIndex(fFloatValue);
            }
            if (getCallout() != null) {
                getCallout().getInstance().setZIndex(fFloatValue + 1.0f);
            }
            if (getLabel() != null) {
                getLabel().getInstance().setZIndex(fFloatValue + 1.0f);
            }
        }
    }

    private void setIconInfo(JSONObject m, MarkerOptions options) {
        if (m.containsKey("width")) {
            this.mWidth = (int) WXViewUtils.getRealSubPxByWidth(UniUtils.getInt(m.get("width")), this.mInstance.getInstanceViewPortWidthWithFloat());
        }
        if (m.containsKey("height")) {
            this.mHeight = (int) WXViewUtils.getRealSubPxByWidth(UniUtils.getInt(m.get("height")), this.mInstance.getInstanceViewPortWidthWithFloat());
        }
        if (this.mHeight == 0 || this.mWidth == 0) {
            loadImageViewIcon(null, 1, 1, options);
            return;
        }
        if (m.containsKey(Constant.JSONKEY.ICONPATH)) {
            String string = m.getString(Constant.JSONKEY.ICONPATH);
            if (Constant.TRANSPARENT.equals(string)) {
                return;
            }
            loadImageToIcon(this.mInstance.rewriteUri(Uri.parse(string), "image"), this.mWidth, this.mHeight, options, m);
            return;
        }
        loadImageViewIcon(BitmapFactory.decodeResource(this.mInstance.getContext().getResources(), C2381R.drawable.dcloud_map_marker_ic), this.mWidth, this.mHeight, options);
    }

    private void setRotate(JSONObject m, MarkerOptions options) {
        if (m.containsKey("rotate")) {
            float f = -m.getFloat("rotate").floatValue();
            if (getInstance() == null || getInstance().getRotateAngle() == f) {
                if (options != null) {
                    options.rotateAngle(f);
                    return;
                }
                return;
            }
            getInstance().setRotateAngle(f);
            MarkerLabel markerLabel = this.mLabel;
            if (markerLabel != null) {
                markerLabel.setRotateAngle(f);
            }
            MarkerCallout markerCallout = this.mCallout;
            if (markerCallout != null) {
                markerCallout.setRotateAngle(f);
            }
        }
    }

    private void setAlphe(JSONObject m, MarkerOptions options) {
        if (m.containsKey(Constant.JSONKEY.ALPHE)) {
            float fFloatValue = m.getFloat(Constant.JSONKEY.ALPHE).floatValue();
            if (getInstance() != null && getInstance().getAlpha() != fFloatValue) {
                getInstance().setAlpha(fFloatValue);
            } else if (options != null) {
                options.alpha(fFloatValue);
            }
        }
    }

    private void setAnchor(JSONObject m, MarkerOptions options) {
        JSONObject jSONObject;
        if (!m.containsKey("anchor") || (jSONObject = m.getJSONObject("anchor")) == null) {
            return;
        }
        if (getInstance() != null) {
            getInstance().setAnchor(jSONObject.getFloat(Constants.Name.f4645X).floatValue(), jSONObject.getFloat(Constants.Name.f4646Y).floatValue());
        } else {
            options.anchor(jSONObject.getFloat(Constants.Name.f4645X).floatValue(), jSONObject.getFloat(Constants.Name.f4646Y).floatValue());
        }
    }

    private void setSnippet(JSONObject m, MarkerOptions options) {
        if (m.containsKey(Constant.JSONKEY.ARIA_LABEL)) {
            String string = m.getString(Constant.JSONKEY.ARIA_LABEL);
            if (getInstance() != null) {
                getInstance().setSnippet(string);
            } else {
                options.snippet(string);
            }
        }
    }

    private void loadImageToIcon(Uri uri, int width, int height, final MarkerOptions options, final JSONObject m) {
        FrescoLoadUtil.getInstance().loadImageBitmap(this.mInstance.getContext(), uri.toString(), width, height, new BitmapLoadCallback<Bitmap>() { // from class: io.dcloud.feature.weex_amap.adapter.marker.WXMarker.1
            @Override // io.dcloud.feature.uniapp.utils.bitmap.BitmapLoadCallback
            public void onFailure(String url, Throwable throwable) {
            }

            @Override // io.dcloud.feature.uniapp.utils.bitmap.BitmapLoadCallback
            public void onSuccess(String url, Bitmap result) {
                WXMarker.this.loadIcon(result, options, m);
            }
        });
    }

    private void loadImageViewIcon(Bitmap bitmap, int width, int height, MarkerOptions options) {
        ImageView imageView = new ImageView(this.mInstance.getContext());
        imageView.setScaleType(ImageView.ScaleType.FIT_XY);
        imageView.setLayoutParams(new LinearLayout.LayoutParams(width, height));
        if (bitmap != null) {
            imageView.setImageBitmap(bitmap);
        }
        BitmapDescriptor bitmapDescriptorFromView = BitmapDescriptorFactory.fromView(imageView);
        if (getInstance() != null) {
            getInstance().setIcon(bitmapDescriptorFromView);
        } else if (options != null) {
            options.icon(bitmapDescriptorFromView);
        }
        if (getCallout() != null) {
            getCallout().update();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void loadIcon(Bitmap bitmap, MarkerOptions options, JSONObject m) {
        BitmapDescriptor bitmapDescriptorFromBitmap = BitmapDescriptorFactory.fromBitmap(bitmap);
        if (getInstance() != null) {
            getInstance().setIcon(bitmapDescriptorFromBitmap);
        } else if (options != null) {
            options.icon(bitmapDescriptorFromBitmap);
        }
        if (getCallout() == null || m == null) {
            return;
        }
        getCallout().update();
    }

    @Override // io.dcloud.feature.weex_amap.adapter.marker.IUniMarker
    public void destroy() {
        MovingPointOverlay movingPointOverlay = this.mSmoothMarker;
        if (movingPointOverlay != null) {
            movingPointOverlay.setMoveListener(null);
            this.mSmoothMarker.destroy();
        }
        Marker marker = this.mMarker;
        if (marker != null) {
            marker.destroy();
        }
        MarkerCallout markerCallout = this.mCallout;
        if (markerCallout != null) {
            markerCallout.destroy();
        }
        MarkerLabel markerLabel = this.mLabel;
        if (markerLabel != null) {
            markerLabel.destroy();
        }
    }

    public void initCalloutAndLabel(Context context, WXMapView mapView, JSONObject item) {
        if (getCallout() != null) {
            if (item.containsKey(Constant.JSONKEY.CALLOUT)) {
                getCallout().update(item.getJSONObject(Constant.JSONKEY.CALLOUT));
            } else {
                getCallout().destroy();
                this.mCallout = null;
            }
        } else {
            setCallout(createMarkerCallout(context, mapView, item));
        }
        isShowInfoWindow();
        if (item.containsKey(Constant.JSONKEY.LABEL)) {
            MarkerLabel markerLabel = this.mLabel;
            if (markerLabel != null) {
                markerLabel.update(item.getJSONObject(Constant.JSONKEY.LABEL));
            } else {
                this.mLabel = new MarkerLabel(context, this.mMarker, item.getJSONObject(Constant.JSONKEY.LABEL), mapView, this.mInstance.getInstanceViewPortWidthWithFloat());
            }
            this.mLabel.getInstance().setZIndex(getInstance().getZIndex() + 1.0f);
        }
    }

    private MarkerCallout createMarkerCallout(Context context, WXMapView mapView, JSONObject m) {
        if (m.containsKey(Constant.JSONKEY.CUSTOM_CALLOUT)) {
            MarkerCustomCallout markerCustomCallout = new MarkerCustomCallout(context, this, m.getJSONObject(Constant.JSONKEY.CUSTOM_CALLOUT), mapView, this.mInstance.getInstanceViewPortWidthWithFloat());
            markerCustomCallout.getInstance().setZIndex(getInstance().getZIndex() + 1.0f);
            return markerCustomCallout;
        }
        if (!m.containsKey(Constant.JSONKEY.CALLOUT)) {
            return null;
        }
        MarkerCallout markerCallout = new MarkerCallout(context, this, m.getJSONObject(Constant.JSONKEY.CALLOUT), mapView, this.mInstance.getInstanceViewPortWidthWithFloat());
        markerCallout.getInstance().setZIndex(getInstance().getZIndex() + 1.0f);
        return markerCallout;
    }

    public void moveAlongMarker(WXMapView mapView, JSONObject data, final JSCallback callback) {
        List<LatLng> movePoints;
        JSONArray jSONArray;
        int iIntValue = UniUtils.getInteger(data.get("duration"), 0).intValue();
        if (iIntValue < 1000) {
            iIntValue = 1000;
        }
        final HashMap map = new HashMap();
        if (iIntValue > 0) {
            if (this.mSmoothMarker == null) {
                this.mSmoothMarker = new MovingPointOverlay(mapView.getMap(), getInstance());
            }
            this.mSmoothMarker.stopMove();
            if (!data.containsKey("path") || (jSONArray = data.getJSONArray("path")) == null) {
                movePoints = null;
            } else {
                movePoints = getMovePoints(jSONArray);
                if (movePoints != null && movePoints.size() > 0) {
                    this.mSmoothMarker.setPoints(movePoints);
                }
            }
            if (movePoints != null) {
                this.mSmoothMarker.setTotalDuration(iIntValue / 1000);
                this.mSmoothMarker.setMoveListener(new MovingPointOverlay.MoveListener() { // from class: io.dcloud.feature.weex_amap.adapter.marker.WXMarker.2
                    @Override // com.amap.api.maps.utils.overlay.MovingPointOverlay.MoveListener
                    public void move(double v) {
                        if (v <= 0.0d) {
                            if (callback != null) {
                                map.put("type", WXImage.SUCCEED);
                                callback.invoke(map);
                            }
                            WXMarker.this.mSmoothMarker.setMoveListener(null);
                        }
                    }
                });
                MarkerLabel markerLabel = this.mLabel;
                if (markerLabel != null) {
                    markerLabel.moveAlongMarker(mapView, iIntValue, movePoints);
                }
                MarkerCallout markerCallout = this.mCallout;
                if (markerCallout != null) {
                    markerCallout.moveAlongMarker(mapView, iIntValue, movePoints);
                }
                this.mSmoothMarker.startSmoothMove();
                return;
            }
        }
        map.put("type", Constants.Event.FAIL);
        if (callback != null) {
            callback.invoke(map);
        }
    }

    public void translateMarker(JSONObject data, final JSCallback callback) {
        LatLng latLngCrateLatLng = MapResourceUtils.crateLatLng(data.getJSONObject("destination"));
        boolean zBooleanValue = data.containsKey("moveWithRotate") ? data.getBoolean("moveWithRotate").booleanValue() : false;
        long j = data.containsKey("duration") ? UniUtils.getLong(data.get("duration")) : 1000L;
        Marker wXMarker = getInstance();
        if (data.containsKey("rotate")) {
            float f = -UniUtils.parseFloat(data.get("rotate"));
            rotateToTranslateAnimation(wXMarker, f, j, latLngCrateLatLng, zBooleanValue, callback);
            MarkerLabel markerLabel = this.mLabel;
            if (markerLabel != null) {
                rotateToTranslateAnimation(markerLabel.getInstance(), f, j, latLngCrateLatLng, zBooleanValue, null);
            }
            MarkerCallout markerCallout = this.mCallout;
            if (markerCallout != null) {
                rotateToTranslateAnimation(markerCallout.getInstance(), this.mCallout.getInstance().getRotateAngle(), j, latLngCrateLatLng, zBooleanValue, null);
            }
        } else {
            translateAnimation(latLngCrateLatLng, j, wXMarker, callback);
            MarkerLabel markerLabel2 = this.mLabel;
            if (markerLabel2 != null) {
                translateAnimation(latLngCrateLatLng, j, markerLabel2.getInstance(), null);
            }
            MarkerCallout markerCallout2 = this.mCallout;
            if (markerCallout2 != null) {
                translateAnimation(latLngCrateLatLng, j, markerCallout2.getInstance(), null);
            }
        }
        if (callback != null) {
            HashMap map = new HashMap();
            map.put("type", WXImage.SUCCEED);
            callback.invokeAndKeepAlive(map);
        }
    }

    private void rotateToTranslateAnimation(final Marker m, float rotate, final long duration, final LatLng d, boolean moveWithRotate, final JSCallback callback) {
        if (moveWithRotate) {
            RotateAnimation rotateAnimation = new RotateAnimation(m.getRotateAngle(), rotate);
            rotateAnimation.setDuration(duration);
            TranslateAnimation translateAnimation = new TranslateAnimation(d);
            translateAnimation.setDuration(duration);
            AnimationSet animationSet = new AnimationSet(true);
            animationSet.addAnimation(rotateAnimation);
            animationSet.addAnimation(translateAnimation);
            animationSet.setAnimationListener(new Animation.AnimationListener() { // from class: io.dcloud.feature.weex_amap.adapter.marker.WXMarker.3
                @Override // com.amap.api.maps.model.animation.Animation.AnimationListener
                public void onAnimationStart() {
                }

                @Override // com.amap.api.maps.model.animation.Animation.AnimationListener
                public void onAnimationEnd() {
                    if (callback != null) {
                        HashMap map = new HashMap();
                        map.put("type", "animationEnd");
                        callback.invokeAndKeepAlive(map);
                    }
                }
            });
            m.setAnimation(animationSet);
            m.startAnimation();
            return;
        }
        double d2 = duration;
        Double.isNaN(d2);
        long j = (long) (d2 * 0.3d);
        final long j2 = duration - j;
        Animation rotateAnimation2 = new RotateAnimation(m.getRotateAngle(), rotate);
        rotateAnimation2.setDuration(j);
        rotateAnimation2.setAnimationListener(new Animation.AnimationListener() { // from class: io.dcloud.feature.weex_amap.adapter.marker.WXMarker.4
            @Override // com.amap.api.maps.model.animation.Animation.AnimationListener
            public void onAnimationStart() {
            }

            @Override // com.amap.api.maps.model.animation.Animation.AnimationListener
            public void onAnimationEnd() {
                WXMarker.this.translateAnimation(d, j2, m, callback);
            }
        });
        m.setAnimation(rotateAnimation2);
        m.startAnimation();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void translateAnimation(LatLng d, long duration, Marker m, final JSCallback callback) {
        TranslateAnimation translateAnimation = new TranslateAnimation(d);
        translateAnimation.setDuration(duration);
        translateAnimation.setAnimationListener(new Animation.AnimationListener() { // from class: io.dcloud.feature.weex_amap.adapter.marker.WXMarker.5
            @Override // com.amap.api.maps.model.animation.Animation.AnimationListener
            public void onAnimationStart() {
            }

            @Override // com.amap.api.maps.model.animation.Animation.AnimationListener
            public void onAnimationEnd() {
                if (callback != null) {
                    HashMap map = new HashMap();
                    map.put("type", "animationEnd");
                    callback.invokeAndKeepAlive(map);
                }
            }
        });
        m.setAnimation(translateAnimation);
        m.startAnimation();
    }

    public boolean isCalloutShown() {
        if (getCallout() != null) {
            return getCallout().getInstance().isVisible();
        }
        return false;
    }

    public void showCallout() {
        if (getCallout() == null || getCallout().isAlwaysDisPlay()) {
            return;
        }
        getCallout().setVisible(true);
    }

    public void hideCallout() {
        if (getCallout() == null || getCallout().isAlwaysDisPlay()) {
            return;
        }
        getCallout().setVisible(false);
    }

    private List<LatLng> getMovePoints(JSONArray points) {
        ArrayList arrayList = new ArrayList();
        if (points.size() > 0) {
            for (int i = 0; i < points.size(); i++) {
                JSONObject jSONObject = points.getJSONObject(i);
                if (jSONObject != null) {
                    arrayList.add(new LatLng(Double.valueOf(jSONObject.getDoubleValue(Constant.JSONKEY.LATITUDE)).doubleValue(), Double.valueOf(jSONObject.getDoubleValue(Constant.JSONKEY.LONGITUDE)).doubleValue()));
                }
            }
        }
        return arrayList;
    }

    public void setToTop() {
        MarkerLabel markerLabel = this.mLabel;
        if (markerLabel != null) {
            markerLabel.getInstance().setToTop();
        }
        MarkerCallout markerCallout = this.mCallout;
        if (markerCallout == null || !markerCallout.isVisible()) {
            return;
        }
        this.mCallout.getInstance().setToTop();
    }
}
