package io.dcloud.feature.weex_amap.adapter.cluster;

import android.content.Context;
import android.graphics.Bitmap;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.Looper;
import android.os.Message;
import android.util.LruCache;
import android.widget.LinearLayout;
import com.alibaba.fastjson.JSONArray;
import com.alibaba.fastjson.JSONObject;
import com.amap.api.maps.AMap;
import com.amap.api.maps.AMapUtils;
import com.amap.api.maps.CameraUpdateFactory;
import com.amap.api.maps.model.BitmapDescriptor;
import com.amap.api.maps.model.BitmapDescriptorFactory;
import com.amap.api.maps.model.CameraPosition;
import com.amap.api.maps.model.LatLng;
import com.amap.api.maps.model.LatLngBounds;
import com.amap.api.maps.model.Marker;
import com.amap.api.maps.model.animation.AlphaAnimation;
import com.amap.api.maps.model.animation.Animation;
import io.dcloud.feature.uniapp.UniSDKInstance;
import io.dcloud.feature.uniapp.utils.UniViewUtils;
import io.dcloud.feature.weex_amap.adapter.MapResourceUtils;
import io.dcloud.feature.weex_amap.adapter.WXMapView;
import io.dcloud.feature.weex_amap.adapter.marker.IUniMarker;
import io.dcloud.feature.weex_amap.adapter.marker.WXMarker;
import io.dcloud.feature.weex_amap.p056ui.ArrowTextView;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public class ClusterOverlay implements AMap.OnCameraChangeListener, AMap.OnMarkerClickListener {
    private boolean isEnableDefaultStyle;
    private boolean isZoomOnClick;
    private AlphaAnimation mADDAnimation;
    private List<IUniMarker> mAddMarkers;
    private OnClusterClickListener mClusterClickListener;
    private OnClusterCreateListener mClusterCreateListener;
    private double mClusterDistance;
    private LinkedHashMap<String, ClusterItem> mClusterItems;
    private int mClusterSize;
    private LinkedHashMap<String, Cluster> mClusters;
    private Context mContext;
    private int mDynamicID;
    private UniSDKInstance mInstance;
    private boolean mIsCanceled;
    private LruCache<Integer, BitmapDescriptor> mLruCache;
    private WXMapView mMap;
    private HandlerThread mMarkerHandlerThread;
    private Handler mMarkerhandler;
    private float mPXInMeters;
    private Handler mSignClusterHandler;
    private HandlerThread mSignClusterThread;

    /* JADX INFO: Access modifiers changed from: private */
    public void reycleBitmap(Bitmap bitmap) {
    }

    public List<IUniMarker> getClusterAddMarkers() {
        return this.mAddMarkers;
    }

    @Override // com.amap.api.maps.AMap.OnCameraChangeListener
    public void onCameraChange(CameraPosition arg0) {
    }

    public void setClusterCreateListener(OnClusterCreateListener clusterCreateListener) {
        this.mClusterCreateListener = clusterCreateListener;
    }

    public void setOnClusterClickListener(OnClusterClickListener clusterClickListener) {
        this.mClusterClickListener = clusterClickListener;
    }

    public ClusterOverlay(WXMapView amap, UniSDKInstance instance, int clusterSize, boolean enableDefaultStyle, boolean zoomOnClick, Context context) {
        this(amap, instance, null, clusterSize, enableDefaultStyle, zoomOnClick, context);
    }

    public ClusterOverlay(WXMapView amap, UniSDKInstance instance, LinkedHashMap<String, ClusterItem> clusterItems, int clusterSize, boolean enableDefaultStyle, boolean zoomOnClick, Context context) {
        this.mAddMarkers = Collections.synchronizedList(new ArrayList());
        this.mMarkerHandlerThread = new HandlerThread("addMarker");
        this.mSignClusterThread = new HandlerThread("calculateCluster");
        this.mIsCanceled = false;
        this.mDynamicID = 100;
        this.isEnableDefaultStyle = true;
        this.isZoomOnClick = true;
        this.mADDAnimation = new AlphaAnimation(0.0f, 1.0f);
        this.mLruCache = new LruCache<Integer, BitmapDescriptor>(80) { // from class: io.dcloud.feature.weex_amap.adapter.cluster.ClusterOverlay.1
            /* JADX INFO: Access modifiers changed from: protected */
            @Override // android.util.LruCache
            public void entryRemoved(boolean evicted, Integer key, BitmapDescriptor oldValue, BitmapDescriptor newValue) {
                ClusterOverlay.this.reycleBitmap(oldValue.getBitmap());
            }
        };
        this.mInstance = instance;
        if (clusterItems != null) {
            this.mClusterItems = clusterItems;
        } else {
            this.mClusterItems = new LinkedHashMap<>();
        }
        this.mContext = context;
        this.mClusters = new LinkedHashMap<>();
        this.mMap = amap;
        this.isEnableDefaultStyle = enableDefaultStyle;
        this.isZoomOnClick = zoomOnClick;
        this.mClusterSize = clusterSize;
        this.mPXInMeters = amap.getMap().getScalePerPixel();
        this.mClusterDistance = r4 * this.mClusterSize;
        this.mMap.addCameraChangeListener(this);
        this.mMap.addMarkerClickListener(this);
        initThreadHandler();
        assignClusters();
    }

    public void updateClusterOverlay(int clusterSize, boolean enableDefaultStyle, boolean zoomOnClick) {
        this.mClusterSize = clusterSize;
        this.mPXInMeters = this.mMap.getMap().getScalePerPixel();
        this.mClusterDistance = r3 * this.mClusterSize;
        this.isEnableDefaultStyle = enableDefaultStyle;
        this.isZoomOnClick = zoomOnClick;
    }

    public void addClusterItem(ClusterItem item) {
        Message messageObtain = Message.obtain();
        messageObtain.what = 1;
        messageObtain.obj = item;
        this.mSignClusterHandler.sendMessage(messageObtain);
    }

    public void removeClusterItem(ClusterItem item) {
        Message messageObtain = Message.obtain();
        messageObtain.what = 2;
        messageObtain.obj = item;
        this.mSignClusterHandler.sendMessage(messageObtain);
    }

    public void addClusterItems(ArrayList<ClusterItem> items) {
        Message messageObtain = Message.obtain();
        messageObtain.what = 1;
        messageObtain.obj = items;
        this.mSignClusterHandler.sendMessage(messageObtain);
    }

    public void removeClusterItems(JSONArray markerIds) {
        Message messageObtain = Message.obtain();
        messageObtain.what = 2;
        messageObtain.obj = markerIds;
        this.mSignClusterHandler.sendMessage(messageObtain);
    }

    public void setClusterRenderer(ClusterRender render) {
        if (this.mClusters.containsKey(render.getClusterId())) {
            Cluster cluster = this.mClusters.get(render.getClusterId());
            cluster.setClusterRender(render);
            Message messageObtain = Message.obtain();
            messageObtain.what = 3;
            messageObtain.obj = cluster;
            this.mMarkerhandler.sendMessageDelayed(messageObtain, 5L);
        }
    }

    public void onDestroy() {
        this.mIsCanceled = true;
        this.mSignClusterHandler.removeCallbacksAndMessages(null);
        this.mMarkerhandler.removeCallbacksAndMessages(null);
        this.mSignClusterThread.quit();
        this.mMarkerHandlerThread.quit();
        Iterator<IUniMarker> it = this.mAddMarkers.iterator();
        while (it.hasNext()) {
            it.next().destroy();
        }
        this.mDynamicID = 100;
        this.mAddMarkers.clear();
        this.mLruCache.evictAll();
        LinkedHashMap<String, ClusterItem> linkedHashMap = this.mClusterItems;
        if (linkedHashMap != null) {
            linkedHashMap.clear();
        }
        LinkedHashMap<String, Cluster> linkedHashMap2 = this.mClusters;
        if (linkedHashMap2 != null) {
            linkedHashMap2.clear();
        }
    }

    public void reset() {
        this.mIsCanceled = true;
        this.mSignClusterHandler.removeCallbacksAndMessages(null);
        this.mMarkerhandler.removeCallbacksAndMessages(null);
        Iterator<IUniMarker> it = this.mAddMarkers.iterator();
        while (it.hasNext()) {
            it.next().destroy();
        }
        this.mDynamicID = 100;
        this.mAddMarkers.clear();
        this.mLruCache.evictAll();
        LinkedHashMap<String, ClusterItem> linkedHashMap = this.mClusterItems;
        if (linkedHashMap != null) {
            linkedHashMap.clear();
        }
        LinkedHashMap<String, Cluster> linkedHashMap2 = this.mClusters;
        if (linkedHashMap2 != null) {
            linkedHashMap2.clear();
        }
    }

    private void initThreadHandler() {
        this.mMarkerHandlerThread.start();
        this.mSignClusterThread.start();
        this.mMarkerhandler = new MarkerHandler(this.mMarkerHandlerThread.getLooper());
        this.mSignClusterHandler = new SignClusterHandler(this.mSignClusterThread.getLooper());
    }

    @Override // com.amap.api.maps.AMap.OnCameraChangeListener
    public void onCameraChangeFinish(CameraPosition arg0) {
        this.mPXInMeters = this.mMap.getMap().getScalePerPixel();
        this.mClusterDistance = r3 * this.mClusterSize;
        assignClusters();
    }

    @Override // com.amap.api.maps.AMap.OnMarkerClickListener
    public boolean onMarkerClick(Marker arg0) {
        Cluster cluster = null;
        if (arg0.getObject() == null) {
            Iterator<Cluster> it = this.mClusters.values().iterator();
            while (true) {
                if (!it.hasNext()) {
                    break;
                }
                Cluster next = it.next();
                if (MapResourceUtils.equalsLatLng(arg0.getPosition(), next.getCenterLatLng())) {
                    cluster = next;
                    break;
                }
            }
        } else if (arg0.getObject() instanceof Cluster) {
            cluster = (Cluster) arg0.getObject();
        }
        if (cluster != null && (cluster.getMarker() instanceof ClusterMarker)) {
            if (this.isZoomOnClick && cluster.getClusterCount() > 1) {
                LatLngBounds.Builder builder = new LatLngBounds.Builder();
                Iterator<ClusterItem> it2 = cluster.getClusterItems().iterator();
                while (it2.hasNext()) {
                    builder.include(it2.next().getPosition());
                }
                this.mMap.getMap().animateCamera(CameraUpdateFactory.newLatLngBounds(builder.build(), 50));
            }
            OnClusterClickListener onClusterClickListener = this.mClusterClickListener;
            if (onClusterClickListener != null && cluster != null) {
                onClusterClickListener.onClick(arg0, cluster);
                return true;
            }
        }
        return false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void addClusterToMap(LinkedHashMap<String, Cluster> clusters) {
        if (clusters.size() == 0) {
            return;
        }
        ArrayList<IUniMarker> arrayList = new ArrayList();
        arrayList.addAll(this.mAddMarkers);
        ArrayList arrayList2 = new ArrayList();
        for (Cluster cluster : clusters.values()) {
            if (cluster.isMultiplexing()) {
                if (cluster.getClusterCount() > 1 && cluster.isContUpdate()) {
                    arrayList2.add(cluster);
                }
                arrayList.remove(cluster.getMarker());
            } else if (cluster.getClusterCount() > 1) {
                arrayList2.add(cluster);
            }
        }
        triggerCreateListener(arrayList2);
        arrayList2.clear();
        for (IUniMarker iUniMarker : arrayList) {
            if (iUniMarker != null) {
                iUniMarker.destroy();
            }
        }
        for (Cluster cluster2 : clusters.values()) {
            if (!cluster2.isMultiplexing()) {
                addSingleClusterToMap(cluster2);
            } else {
                int clusterCount = cluster2.getClusterCount();
                if (cluster2.getMarker() instanceof ClusterMarker) {
                    ClusterMarker clusterMarker = (ClusterMarker) cluster2.getMarker();
                    if (clusterCount == 1) {
                        cluster2.setMarker(null);
                        clusterMarker.destroy();
                        addSingleClusterToMap(cluster2);
                    } else if (clusterMarker.getMarkerCount() != cluster2.getClusterCount()) {
                        triggerCreateListener(cluster2);
                        clusterMarker.updateIcon(getBitmapDes(cluster2), cluster2.getClusterCount());
                    }
                } else if (clusterCount > 1) {
                    if (cluster2.getMarker() != null) {
                        cluster2.getMarker().destroy();
                    }
                    addSingleClusterToMap(cluster2);
                }
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public synchronized void triggerCreateListener(Object data) {
        List<Cluster> arrayList;
        if (!this.isEnableDefaultStyle && this.mClusterCreateListener != null) {
            if (data instanceof Cluster) {
                arrayList = new ArrayList<>();
                arrayList.add((Cluster) data);
            } else {
                arrayList = data instanceof ArrayList ? (List) data : null;
            }
            if (arrayList != null) {
                this.mClusterCreateListener.onClusterCreate(arrayList);
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void addSingleClusterToMap(Cluster cluster) {
        IUniMarker clusterMarker;
        ClusterItem clusterItem;
        String strValueOf;
        LatLng centerLatLng = cluster.getCenterLatLng();
        if (cluster.getClusterCount() != 1 || (clusterItem = cluster.getClusterItem(0)) == null || clusterItem.getData() == null) {
            clusterMarker = null;
        } else {
            if (clusterItem.getData().containsKey("id")) {
                strValueOf = clusterItem.getData().getString("id");
            } else {
                strValueOf = String.valueOf(clusterItem.hashCode());
            }
            clusterMarker = new WXMarker(this.mMap.getUniSDKInstance(), this.mMap, clusterItem.getData(), strValueOf);
        }
        if (clusterMarker == null) {
            clusterMarker = new ClusterMarker(this.mMap, getBitmapDes(cluster), centerLatLng, cluster.getClusterCount());
        }
        clusterMarker.getInstance().setAnimation(this.mADDAnimation);
        clusterMarker.getInstance().setObject(cluster);
        clusterMarker.getInstance().startAnimation();
        cluster.setMarker(clusterMarker);
        this.mAddMarkers.add(clusterMarker);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void calculateClusters() {
        this.mIsCanceled = false;
        LinkedHashMap<String, Cluster> linkedHashMap = new LinkedHashMap<>();
        linkedHashMap.putAll(this.mClusters);
        for (Cluster cluster : linkedHashMap.values()) {
            if (cluster != null) {
                cluster.clearClusterItems();
            }
        }
        this.mClusters.clear();
        LinkedHashMap<String, Cluster> linkedHashMap2 = new LinkedHashMap<>();
        LatLngBounds latLngBounds = this.mMap.getMap().getProjection().getVisibleRegion().latLngBounds;
        for (ClusterItem clusterItem : this.mClusterItems.values()) {
            if (this.mIsCanceled) {
                return;
            }
            LatLng position = clusterItem.getPosition();
            if (latLngBounds.contains(position)) {
                Cluster cluster2 = getCluster(position, linkedHashMap);
                if (cluster2 != null) {
                    linkedHashMap2.put(cluster2.getId(), cluster2);
                    cluster2.addClusterItem(clusterItem);
                    cluster2.setMultiplexing(true);
                } else {
                    Cluster cluster3 = getCluster(position, linkedHashMap2);
                    if (cluster3 == null) {
                        cluster3 = new Cluster(getClusterId(clusterItem), position);
                    }
                    linkedHashMap2.put(cluster3.getId(), cluster3);
                    cluster3.addClusterItem(clusterItem);
                }
            }
        }
        this.mClusters.putAll(linkedHashMap2);
        linkedHashMap.clear();
        Message messageObtain = Message.obtain();
        messageObtain.what = 0;
        messageObtain.obj = linkedHashMap2;
        if (this.mIsCanceled) {
            return;
        }
        this.mMarkerhandler.sendMessage(messageObtain);
    }

    private String getClusterId(ClusterItem clusterItem) {
        if (clusterItem.getData() != null && clusterItem.getData().containsKey("clusterId")) {
            return clusterItem.getData().getString("clusterId");
        }
        int i = this.mDynamicID + 1;
        this.mDynamicID = i;
        return String.valueOf(i);
    }

    private void assignClusters() {
        this.mIsCanceled = true;
        this.mSignClusterHandler.removeMessages(0);
        this.mSignClusterHandler.sendEmptyMessage(0);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void calculateSingleCluster(ArrayList<ClusterItem> list) {
        LatLngBounds latLngBounds = this.mMap.getMap().getProjection().getVisibleRegion().latLngBounds;
        for (ClusterItem clusterItem : list) {
            if (latLngBounds.contains(clusterItem.getPosition())) {
                this.mClusterItems.put(clusterItem.getId(), clusterItem);
            }
        }
        this.mSignClusterHandler.removeMessages(0);
        this.mSignClusterHandler.sendEmptyMessage(0);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void calculateRemoveSingleClusters(ArrayList<ClusterItem> list) {
        Iterator<ClusterItem> it = list.iterator();
        while (it.hasNext()) {
            calculateRemoveSingleCluster(it.next());
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void calculateRemoveSingleCluster(ClusterItem clusterItem) {
        Cluster cluster;
        LatLngBounds latLngBounds = this.mMap.getMap().getProjection().getVisibleRegion().latLngBounds;
        LatLng position = clusterItem.getPosition();
        if (latLngBounds.contains(position) && (cluster = getCluster(position, this.mClusters)) != null) {
            if (cluster.getClusterCount() == 1) {
                cluster.getMarker().destroy();
                return;
            }
            cluster.removeClusterItem(clusterItem);
            Message messageObtain = Message.obtain();
            messageObtain.what = 2;
            messageObtain.obj = cluster;
            this.mMarkerhandler.removeMessages(2);
            this.mMarkerhandler.sendMessageDelayed(messageObtain, 5L);
        }
    }

    private Cluster getCluster(LatLng latLng, LinkedHashMap<String, Cluster> clusters) {
        for (Cluster cluster : clusters.values()) {
            double dCalculateLineDistance = AMapUtils.calculateLineDistance(latLng, cluster.getCenterLatLng());
            if (dCalculateLineDistance <= 0.0d) {
                dCalculateLineDistance = 20.0d;
            }
            if (dCalculateLineDistance < this.mClusterDistance && this.mMap.getMap().getCameraPosition().zoom < 21.0f) {
                return cluster;
            }
        }
        return null;
    }

    private BitmapDescriptor getBitmapDes(Cluster cluster) {
        int clusterCount = cluster.getClusterCount();
        BitmapDescriptor bitmapDescriptor = this.mLruCache.get(Integer.valueOf(clusterCount));
        if (bitmapDescriptor != null) {
            return bitmapDescriptor;
        }
        ArrowTextView arrowTextView = new ArrowTextView(this.mContext, false);
        if (clusterCount > 1) {
            arrowTextView.setText(String.valueOf(clusterCount));
        }
        int iDip2px = UniViewUtils.dip2px(50.0f);
        arrowTextView.setRadius(iDip2px / 2);
        arrowTextView.setGravity(17);
        arrowTextView.setTextColor(-1);
        arrowTextView.setIncludeFontPadding(false);
        arrowTextView.setTextSize(2, 15.0f);
        arrowTextView.setBgColor(-16776961);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(iDip2px, iDip2px);
        layoutParams.setMargins(3, 3, 3, 3);
        LinearLayout linearLayout = new LinearLayout(this.mContext);
        linearLayout.addView(arrowTextView, layoutParams);
        BitmapDescriptor bitmapDescriptorFromView = BitmapDescriptorFactory.fromView(linearLayout);
        this.mLruCache.put(Integer.valueOf(clusterCount), bitmapDescriptorFromView);
        return bitmapDescriptorFromView;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void updateCluster(Cluster cluster) {
        IUniMarker marker = cluster.getMarker();
        if (marker != null) {
            if (marker instanceof ClusterMarker) {
                ((ClusterMarker) marker).updateIcon(getBitmapDes(cluster), cluster.getClusterCount());
                return;
            }
            if (marker instanceof WXMarker) {
                if (marker != null) {
                    marker.destroy();
                    this.mAddMarkers.remove(marker);
                }
                ClusterMarker clusterMarker = new ClusterMarker(this.mMap, getBitmapDes(cluster), cluster.getCenterLatLng(), cluster.getClusterCount());
                cluster.setMarker(clusterMarker);
                this.mAddMarkers.add(clusterMarker);
            }
        }
    }

    class MyAnimationListener implements Animation.AnimationListener {
        private List<IUniMarker> mRemoveMarkers;

        @Override // com.amap.api.maps.model.animation.Animation.AnimationListener
        public void onAnimationStart() {
        }

        MyAnimationListener(List<IUniMarker> removeMarkers) {
            this.mRemoveMarkers = removeMarkers;
        }

        @Override // com.amap.api.maps.model.animation.Animation.AnimationListener
        public void onAnimationEnd() {
            Iterator<IUniMarker> it = this.mRemoveMarkers.iterator();
            while (it.hasNext()) {
                it.next().destroy();
            }
            this.mRemoveMarkers.clear();
        }
    }

    class MarkerHandler extends Handler {
        static final int ADD_CLUSTER_LIST = 0;
        static final int ADD_SINGLE_CLUSTER = 1;
        static final int UPDATE_SINGLE_CLUSTER = 2;
        static final int UPDATE_SINGLE_CLUSTER_RENDER = 3;

        MarkerHandler(Looper looper) {
            super(looper);
        }

        @Override // android.os.Handler
        public void handleMessage(Message message) {
            int i = message.what;
            if (i == 0) {
                ClusterOverlay.this.addClusterToMap((LinkedHashMap) message.obj);
                return;
            }
            if (i == 1) {
                ClusterOverlay.this.addSingleClusterToMap((Cluster) message.obj);
                return;
            }
            if (i == 2) {
                Cluster cluster = (Cluster) message.obj;
                ClusterOverlay.this.updateCluster(cluster);
                ClusterOverlay.this.triggerCreateListener(cluster);
            } else {
                if (i != 3) {
                    return;
                }
                Cluster cluster2 = (Cluster) message.obj;
                ClusterOverlay.this.mAddMarkers.remove(cluster2.getMarker());
                cluster2.updateClusterForRender(ClusterOverlay.this.mMap, ClusterOverlay.this.mInstance);
                ClusterOverlay.this.mAddMarkers.add(cluster2.getMarker());
            }
        }
    }

    class SignClusterHandler extends Handler {
        static final int CALCULATE_CLUSTER = 0;
        static final int CALCULATE_REMOVE_SINGLE_CLUSTER = 2;
        static final int CALCULATE_SINGLE_CLUSTER = 1;

        SignClusterHandler(Looper looper) {
            super(looper);
        }

        @Override // android.os.Handler
        public void handleMessage(Message message) {
            ArrayList arrayList;
            int i = message.what;
            if (i == 0) {
                ClusterOverlay.this.calculateClusters();
                return;
            }
            int i2 = 0;
            if (i == 1) {
                if (message.obj instanceof ArrayList) {
                    arrayList = (ArrayList) message.obj;
                    while (i2 < arrayList.size()) {
                        ClusterItem clusterItem = (ClusterItem) arrayList.get(i2);
                        ClusterOverlay.this.mClusterItems.put(clusterItem.getId(), clusterItem);
                        i2++;
                    }
                } else if (message.obj instanceof ClusterItem) {
                    ClusterItem clusterItem2 = (ClusterItem) message.obj;
                    ClusterOverlay.this.mClusterItems.put(clusterItem2.getId(), clusterItem2);
                    ArrayList arrayList2 = new ArrayList();
                    arrayList2.add(clusterItem2);
                    arrayList = arrayList2;
                } else {
                    arrayList = null;
                }
                if (arrayList != null) {
                    ClusterOverlay.this.calculateSingleCluster(arrayList);
                    return;
                }
                return;
            }
            if (i != 2) {
                return;
            }
            if (message.obj instanceof JSONArray) {
                JSONArray jSONArray = (JSONArray) message.obj;
                ArrayList arrayList3 = new ArrayList();
                while (i2 < jSONArray.size()) {
                    ClusterItem clusterItem3 = (ClusterItem) ClusterOverlay.this.mClusterItems.remove(jSONArray.getString(i2));
                    if (clusterItem3 != null) {
                        arrayList3.add(clusterItem3);
                    }
                    i2++;
                }
                if (arrayList3.size() > 0) {
                    ClusterOverlay.this.calculateRemoveSingleClusters(arrayList3);
                    return;
                }
                return;
            }
            if (message.obj instanceof ClusterItem) {
                ClusterItem clusterItem4 = (ClusterItem) message.obj;
                ClusterOverlay.this.mClusterItems.remove(clusterItem4);
                ClusterOverlay.this.calculateRemoveSingleCluster(clusterItem4);
            }
        }
    }

    public JSONObject getClusterInfo(Cluster cluster) {
        JSONObject jSONObject = new JSONObject();
        jSONObject.put("clusterId", (Object) cluster.getId());
        jSONObject.put("center", (Object) MapResourceUtils.createJsLatLng(cluster.getCenterLatLng()));
        jSONObject.put("markerIds", (Object) cluster.getMarkerIds());
        return jSONObject;
    }
}
