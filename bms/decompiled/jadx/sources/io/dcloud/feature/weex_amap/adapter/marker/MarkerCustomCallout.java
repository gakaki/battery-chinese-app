package io.dcloud.feature.weex_amap.adapter.marker;

import android.content.Context;
import android.graphics.Bitmap;
import android.text.TextUtils;
import android.view.View;
import android.widget.ImageView;
import android.widget.LinearLayout;
import com.alibaba.fastjson.JSONObject;
import com.amap.api.maps.model.BitmapDescriptor;
import com.amap.api.maps.model.BitmapDescriptorFactory;
import com.taobao.weex.WXSDKManager;
import com.taobao.weex.p024ui.component.WXComponent;
import io.dcloud.feature.weex.extend.DCCoverViewComponent;
import io.dcloud.feature.weex_amap.adapter.WXMapView;
import java.util.HashMap;

/* JADX INFO: loaded from: classes2.dex */
public class MarkerCustomCallout extends MarkerCallout {
    WXMapView mMapView;

    public MarkerCustomCallout(Context context, WXMarker rootMarker, JSONObject c, WXMapView mapView, float viewPort) {
        super(context, rootMarker, c, mapView, viewPort);
        this.mMapView = mapView;
        this.mRootMarker = rootMarker;
    }

    @Override // io.dcloud.feature.weex_amap.adapter.marker.MarkerCallout
    protected BitmapDescriptor getIcon() {
        HashMap<String, String> calloutMarkerIds;
        WXComponent wXComponent;
        WXComponent wXComponent2 = WXSDKManager.getInstance().getWXRenderManager().getWXComponent(this.mMapView.getUniSDKInstance().getInstanceId(), this.mMapView.getCoverViewCalloutComponetRef());
        if (wXComponent2 != null && (wXComponent2 instanceof DCCoverViewComponent) && (calloutMarkerIds = ((DCCoverViewComponent) wXComponent2).getCalloutMarkerIds()) != null && calloutMarkerIds.size() > 0) {
            String str = calloutMarkerIds.get(this.mRootMarker.getId());
            if (!TextUtils.isEmpty(str) && (wXComponent = WXSDKManager.getInstance().getWXRenderManager().getWXComponent(this.mMapView.getUniSDKInstance().getInstanceId(), str)) != null) {
                Bitmap viewToBitmamp = getViewToBitmamp(wXComponent.getHostView());
                LinearLayout linearLayout = new LinearLayout(this.mContext);
                ImageView imageView = new ImageView(this.mContext);
                if (viewToBitmamp != null) {
                    imageView.setImageBitmap(viewToBitmamp);
                    initCalloutAnchor(viewToBitmamp.getWidth(), viewToBitmamp.getHeight());
                }
                linearLayout.addView(imageView, new LinearLayout.LayoutParams(-1, -1));
                return BitmapDescriptorFactory.fromView(linearLayout);
            }
        }
        return super.getIcon();
    }

    public Bitmap getViewToBitmamp(View view) {
        view.setDrawingCacheEnabled(true);
        Bitmap drawingCache = view.getDrawingCache();
        if (drawingCache != null) {
            drawingCache = Bitmap.createBitmap(drawingCache);
        }
        view.setDrawingCacheEnabled(false);
        return drawingCache;
    }
}
