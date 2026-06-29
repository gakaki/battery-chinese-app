package io.dcloud.feature.weex_amap.adapter.marker;

import android.content.Context;
import android.widget.LinearLayout;
import com.alibaba.fastjson.JSONObject;
import com.amap.api.maps.model.BitmapDescriptor;
import com.amap.api.maps.model.BitmapDescriptorFactory;
import com.amap.api.maps.model.LatLng;
import com.amap.api.maps.model.Marker;
import com.amap.api.maps.model.MarkerOptions;
import com.amap.api.maps.utils.overlay.MovingPointOverlay;
import com.taobao.weex.common.Constants;
import com.taobao.weex.utils.WXViewUtils;
import io.dcloud.feature.uniapp.utils.UniUtils;
import io.dcloud.feature.weex_amap.adapter.MapResourceUtils;
import io.dcloud.feature.weex_amap.adapter.WXMapView;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public class MarkerLabel extends AbsMarkerTextView {
    Context mContext;
    JSONObject mData;
    private int mHeight;
    MovingPointOverlay mLabelSmoothMarker;
    private Marker mMarker;
    private Marker mRootMarker;
    private float mViewProt;
    private int mWidth;

    /* JADX INFO: renamed from: x */
    private float f6257x;

    /* JADX INFO: renamed from: y */
    private float f6258y;

    public Marker getInstance() {
        return this.mMarker;
    }

    public void setRotateAngle(float var1) {
    }

    public MarkerLabel(Context context, Marker rootMarker, JSONObject data, WXMapView mapView, float viewPort) {
        super(data, viewPort);
        this.mWidth = -2;
        this.mHeight = -2;
        this.mLabelSmoothMarker = null;
        this.mContext = context;
        this.mRootMarker = rootMarker;
        this.mViewProt = viewPort;
        setData(data);
        createMarker(this.mRootMarker.getPosition(), mapView);
    }

    public void createMarker(LatLng point, WXMapView mapView) {
        MarkerOptions markerOptions = new MarkerOptions();
        markerOptions.icon(getIcon());
        if (this.mWidth == 0 || this.mHeight == 0) {
            return;
        }
        markerOptions.position(point);
        markerOptions.anchor(0.0f - (this.f6257x / this.mWidth), 0.0f - (this.f6258y / this.mHeight));
        this.mMarker = mapView.getMap().addMarker(markerOptions);
    }

    private void setData(JSONObject data) {
        this.mData = data;
        if (data.containsKey("anchorX")) {
            this.f6257x = WXViewUtils.getRealSubPxByWidth(MapResourceUtils.getJSONIntValue(data.getString("anchorX")), this.mViewProt);
        } else if (data.containsKey(Constants.Name.f4645X)) {
            this.f6257x = WXViewUtils.getRealSubPxByWidth(MapResourceUtils.getJSONIntValue(data.getString(Constants.Name.f4645X)), this.mViewProt);
        }
        if (data.containsKey("anchorY")) {
            this.f6258y = WXViewUtils.getRealSubPxByWidth(MapResourceUtils.getJSONIntValue(data.getString("anchorY")), this.mViewProt);
        } else if (data.containsKey(Constants.Name.f4646Y)) {
            this.f6258y = WXViewUtils.getRealSubPxByWidth(MapResourceUtils.getJSONIntValue(data.getString(Constants.Name.f4646Y)), this.mViewProt);
        }
        if (data.containsKey("width")) {
            this.mWidth = (int) WXViewUtils.getRealSubPxByWidth(UniUtils.getInt(data.get("width")), this.mViewProt);
        }
        if (data.containsKey("height")) {
            this.mHeight = (int) WXViewUtils.getRealSubPxByWidth(UniUtils.getInt(data.get("height")), this.mViewProt);
        }
    }

    @Override // io.dcloud.feature.weex_amap.adapter.marker.AbsMarkerTextView
    public void update(JSONObject data) {
        setData(data);
        Marker marker = this.mMarker;
        if (marker != null) {
            marker.setIcon(getIcon());
        }
    }

    private BitmapDescriptor getIcon() {
        LinearLayout linearLayout = new LinearLayout(this.mContext);
        linearLayout.addView(getTextView(this.mContext, false), new LinearLayout.LayoutParams(this.mWidth, this.mHeight));
        BitmapDescriptor bitmapDescriptorFromView = BitmapDescriptorFactory.fromView(linearLayout);
        if (bitmapDescriptorFromView != null) {
            this.mWidth = bitmapDescriptorFromView.getWidth();
            this.mHeight = bitmapDescriptorFromView.getHeight();
        }
        return bitmapDescriptorFromView;
    }

    @Override // io.dcloud.feature.weex_amap.adapter.marker.AbsMarkerTextView
    public void destroy() {
        Marker marker = this.mMarker;
        if (marker != null) {
            marker.remove();
        }
    }

    public void setPosition(LatLng latLng) {
        Marker marker = this.mMarker;
        if (marker != null) {
            marker.setPosition(latLng);
        }
    }

    public void moveAlongMarker(WXMapView mapView, int duration, List<LatLng> pos) {
        if (this.mMarker == null) {
            return;
        }
        if (this.mLabelSmoothMarker == null) {
            this.mLabelSmoothMarker = new MovingPointOverlay(mapView.getMap(), getInstance());
        }
        this.mLabelSmoothMarker.stopMove();
        this.mLabelSmoothMarker.setPoints(pos);
        this.mLabelSmoothMarker.setTotalDuration(duration / 1000);
        this.mLabelSmoothMarker.startSmoothMove();
    }
}
