package com.mtxny.ibms;

import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.graphics.BitmapFactory;
import android.graphics.Color;
import android.graphics.drawable.BitmapDrawable;
import android.os.Bundle;
import android.os.Handler;
import android.os.Message;
import android.text.TextUtils;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.RelativeLayout;
import android.widget.SlidingDrawer;
import android.widget.TextView;
import androidx.core.internal.view.SupportMenu;
import androidx.core.view.ViewCompat;
import androidx.exifinterface.media.ExifInterface;
import anetwork.channel.util.RequestConstant;
import butterknife.BindView;
import butterknife.ButterKnife;
import butterknife.OnClick;
import butterknife.Unbinder;
import com.amap.api.location.AMapLocation;
import com.amap.api.location.AMapLocationClient;
import com.amap.api.location.AMapLocationClientOption;
import com.amap.api.location.AMapLocationListener;
import com.amap.api.maps.AMap;
import com.amap.api.maps.CameraUpdateFactory;
import com.amap.api.maps.CoordinateConverter;
import com.amap.api.maps.MapView;
import com.amap.api.maps.MapsInitializer;
import com.amap.api.maps.model.BitmapDescriptorFactory;
import com.amap.api.maps.model.CameraPosition;
import com.amap.api.maps.model.LatLng;
import com.amap.api.maps.model.Marker;
import com.amap.api.maps.model.MarkerOptions;
import com.amap.api.maps.model.MyLocationStyle;
import com.amap.api.services.core.LatLonPoint;
import com.amap.api.services.geocoder.GeocodeResult;
import com.amap.api.services.geocoder.GeocodeSearch;
import com.amap.api.services.geocoder.RegeocodeAddress;
import com.amap.api.services.geocoder.RegeocodeQuery;
import com.amap.api.services.geocoder.RegeocodeResult;
import com.google.android.material.bottomsheet.BottomSheetDialog;
import com.mtxny.ibms.base.BaseFragment;
import com.mtxny.ibms.bean.ApplistBeanForList;
import com.mtxny.ibms.bean.DeviceInfoBean;
import com.mtxny.ibms.bean.DeviceInfoEvent;
import com.mtxny.ibms.bean.OverduInfoBean;
import com.mtxny.ibms.constant.OtherConstant;
import com.mtxny.ibms.constant.SPKeyGlobal;
import com.mtxny.ibms.constant.URLConstant;
import com.mtxny.ibms.loading.LoadingDialog;
import com.mtxny.ibms.okhttp.CallBackUtil;
import com.mtxny.ibms.okhttp.OkhttpUtil;
import com.mtxny.ibms.util.CommonUtils;
import com.mtxny.ibms.util.DensityUtil;
import com.mtxny.ibms.util.GPSTransformer;
import com.mtxny.ibms.util.GoogleNavigateUtil;
import com.mtxny.ibms.util.GsonUtil;
import com.mtxny.ibms.util.LogUtil;
import com.mtxny.ibms.util.PreferenceUtil;
import com.mtxny.ibms.util.StringUtil;
import com.mtxny.ibms.util.ToastUtil;
import com.mtxny.ibms.widget.IosDialog;
import java.util.HashMap;
import java.util.Timer;
import java.util.TimerTask;
import okhttp3.Call;
import org.android.agoo.message.MessageService;
import org.greenrobot.eventbus.EventBus;
import org.greenrobot.eventbus.Subscribe;
import org.greenrobot.eventbus.ThreadMode;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes2.dex */
public class HomeBottomFragment1 extends BaseFragment implements AMap.OnMarkerClickListener, AMap.InfoWindowAdapter, AMap.OnMapClickListener {
    public AMap aMap;
    public int bannerId;
    public boolean bannerShow;
    private Marker clickMaker;
    private double deviceLat;
    private double deviceLng;
    private ImageView ivSingnal;

    @BindView(R.id.iv_banner_close)
    ImageView iv_banner_close;

    @BindView(R.id.ll_banner)
    LinearLayout ll_banner;
    private LinearLayout ll_infowindow_soc;
    public DeviceInfoBean mDeviceInfoBean;
    private IosDialog mIosDialog;
    public AMapLocationListener mLocationListener;
    public AMapLocationClientOption mLocationOption;
    private Unbinder mUnbinder;
    public MapView mapView;
    public AMapLocationClient mlocationClient;
    public SlidingDrawer myslidingDrawer;

    @BindView(R.id.tvDeviceNo)
    TextView tvDeviceNo;

    @BindView(R.id.tv_banner)
    TextView tv_banner;
    private TextView tv_device_area;
    private TextView tv_device_voltage;
    private TextView tv_gps;
    private TextView tv_iccid;
    private TextView tv_info_soc;
    private TextView tv_info_state;
    private TextView tv_locatetime;
    private TextView tv_name;
    private TextView tv_status;
    private TextView tv_theftproof_status;
    private Timer upTimer;
    private TimerTask upTimerTask;
    private String divice_id = "";
    private String sid = "";
    private String number = "";
    private String localArea = "";
    private String is_soft = "";
    private String chargeCurrent = "";
    private String disChargeCurrent = "";
    private View infoWindow = null;
    private int login_identity = -1;
    private boolean bindPhoneFlag = true;
    private long refreshClickedTime = 0;
    private long overDueStamp = 0;
    boolean isFirst = true;
    boolean zoomFlag = true;
    private final String ALERTMAP = "alertmap";
    private Handler mHandler = new Handler() { // from class: com.mtxny.ibms.HomeBottomFragment1.10
        @Override // android.os.Handler
        public void handleMessage(Message message) {
            super.handleMessage(message);
            if (message.what != 0) {
                return;
            }
            HomeBottomFragment1.this.postGetAppDeviceInfo();
        }
    };
    public String bannerText = "";
    private IosDialog bindPhoneDialog = null;

    @Override // com.amap.api.maps.AMap.InfoWindowAdapter
    public View getInfoContents(Marker marker) {
        return null;
    }

    @Override // androidx.fragment.app.Fragment
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        this.login_identity = PreferenceUtil.getInt(SPKeyGlobal.KEY_LOGIN_IDENTITY, 0);
    }

    @Override // com.mtxny.ibms.base.BaseFragment, androidx.fragment.app.Fragment
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        EventBus.getDefault().register(this);
        View viewInflate = layoutInflater.inflate(R.layout.home_bottom_fragment1, viewGroup, false);
        this.mUnbinder = ButterKnife.bind(this, viewInflate);
        this.sid = PreferenceUtil.getString(SPKeyGlobal.KEY_USER_SID, "");
        return viewInflate;
    }

    @Override // androidx.fragment.app.Fragment
    public void onDestroyView() {
        this.mUnbinder.unbind();
        EventBus.getDefault().unregister(this);
        super.onDestroyView();
    }

    @Override // androidx.fragment.app.Fragment
    public void setUserVisibleHint(boolean z) {
        super.setUserVisibleHint(z);
        LogUtil.d(RequestConstant.ENV_TEST, "---setUserVisibleHint----isAdded=" + isAdded());
        if (z && isAdded()) {
            startUpTimer();
        } else {
            stopUpTimer();
        }
    }

    @OnClick({R.id.ll_bms, R.id.ll_instructions, R.id.ll_navigation, R.id.ll_trajectory, R.id.ll_fence, R.id.ll_orders, R.id.ll_statistics, R.id.ll_details, R.id.ll_cancel_defense, R.id.ll_defense})
    public void onViewClick(View view) {
        DeviceInfoBean deviceInfoBean = this.mDeviceInfoBean;
        if (deviceInfoBean == null || deviceInfoBean.getData() == null) {
            LogUtil.e("apitest", "---postGetAppDeviceInfo 222");
            postGetAppDeviceInfo();
            return;
        }
        int id = view.getId();
        if (id == R.id.ll_orders && this.login_identity == 4) {
        }
        if (id == R.id.ll_orders || id == R.id.ll_bms || id == R.id.ll_instructions || id == R.id.ll_navigation || id == R.id.ll_trajectory || id == R.id.ll_fence || id == R.id.ll_statistics || id == R.id.ll_details) {
            long timeStamp = CommonUtils.getTimeStamp(this.mDeviceInfoBean.getData().getExpire(), "yyyy-MM-dd") / 1000;
            long timeStamp2 = CommonUtils.getTimeStamp(CommonUtils.getCurDate("yyyy-MM-dd"), "yyyy-MM-dd") / 1000;
            int i = PreferenceUtil.getInt(SPKeyGlobal.KEY_LOGIN_IDENTITY, 0);
            if (timeStamp < timeStamp2 && i != 0 && !this.mDeviceInfoBean.getData().getIs_soft().equals("3")) {
                ToastUtil.showMsg(getString(R.string.str_device_expire));
                return;
            }
        }
        String str = this.divice_id;
        if (str == null) {
            str = "";
        }
        this.divice_id = str;
        switch (id) {
            case R.id.ll_bms /* 2131296684 */:
                Intent intent = new Intent(getActivity(), (Class<?>) Web.class);
                intent.putExtra("title", this.number);
                intent.putExtra("url", "https://app.mtbms.com:883/front/battery_h5_android/dist/index.html#/BMSWrapper?sid=" + this.sid + "&device_id=" + this.divice_id + "&is_soft=" + this.mDeviceInfoBean.getData().getIs_soft());
                startActivity(intent);
                break;
            case R.id.ll_details /* 2131296688 */:
                Intent intent2 = new Intent(getActivity(), (Class<?>) Web.class);
                intent2.putExtra("title", getString(R.string.details));
                intent2.putExtra("url", "https://app.mtbms.com:883/front/battery_h5_android/dist/index.html#/details?sid=" + this.sid + "&number=" + this.number);
                startActivity(intent2);
                break;
            case R.id.ll_fence /* 2131296689 */:
                if (PreferenceUtil.getInt(SPKeyGlobal.KEY_LOGIN_IDENTITY, 0) == 1) {
                    ToastUtil.showMsg(getString(R.string.no_permission));
                } else {
                    Intent intent3 = new Intent(getActivity(), (Class<?>) ElectronicFence.class);
                    CoordinateConverter coordinateConverter = new CoordinateConverter(getContext());
                    coordinateConverter.from(CoordinateConverter.CoordType.GPS);
                    coordinateConverter.coord(new LatLng(Double.parseDouble(this.mDeviceInfoBean.getData().getLat()), Double.parseDouble(this.mDeviceInfoBean.getData().getLng())));
                    LatLng latLngConvert = coordinateConverter.convert();
                    double d = this.mDeviceInfoBean == null ? -1.0d : latLngConvert.latitude;
                    double d2 = this.mDeviceInfoBean != null ? latLngConvert.longitude : -1.0d;
                    DeviceInfoBean deviceInfoBean2 = this.mDeviceInfoBean;
                    String number = deviceInfoBean2 != null ? deviceInfoBean2.getData().getNumber() : "";
                    intent3.putExtra("divice_id", this.divice_id);
                    intent3.putExtra("device_no", number);
                    intent3.putExtra("curLat", d);
                    intent3.putExtra("curLng", d2);
                    startActivity(intent3);
                }
                break;
            case R.id.ll_instructions /* 2131296691 */:
                Intent intent4 = new Intent(getActivity(), (Class<?>) Web.class);
                intent4.putExtra("title", getString(R.string.instructions));
                intent4.putExtra("url", "https://app.mtbms.com:883/front/battery_h5_android/dist/index.html#/instructions?sid=" + this.sid + "&device_id=" + this.divice_id + "&number=" + this.number);
                intent4.putExtra("ruleUrl", "https://app.mtbms.com:883/front/battery_h5_android/dist/index.html#/instructionsHistory?sid=" + this.sid + "&number=" + this.number + "&is_soft=" + this.mDeviceInfoBean.getData().getIs_soft());
                startActivity(intent4);
                break;
            case R.id.ll_navigation /* 2131296694 */:
                show();
                break;
            case R.id.ll_orders /* 2131296695 */:
                Intent intent5 = new Intent(getActivity(), (Class<?>) Web.class);
                intent5.putExtra("title", getString(R.string.str_diagram));
                intent5.putExtra("url", "https://app.mtbms.com:883/front/battery_h5_android/dist/index.html#/diagram?sid=" + this.sid + "&device_id=" + this.number);
                startActivity(intent5);
                break;
            case R.id.ll_statistics /* 2131296696 */:
                Intent intent6 = new Intent(getActivity(), (Class<?>) MileageStatistics.class);
                intent6.putExtra("device_id", this.divice_id);
                startActivity(intent6);
                break;
            case R.id.ll_trajectory /* 2131296698 */:
                Intent intent7 = new Intent(getActivity(), (Class<?>) Trajectory.class);
                intent7.putExtra("device_id", this.divice_id);
                intent7.putExtra("number", this.number);
                DeviceInfoBean deviceInfoBean3 = this.mDeviceInfoBean;
                intent7.putExtra("area", deviceInfoBean3 == null ? "" : deviceInfoBean3.getData().getArea());
                DeviceInfoBean deviceInfoBean4 = this.mDeviceInfoBean;
                intent7.putExtra("time", deviceInfoBean4 != null ? deviceInfoBean4.getData().getActive_time() : "");
                startActivity(intent7);
                break;
        }
    }

    @Override // androidx.fragment.app.Fragment
    public void onActivityCreated(Bundle bundle) {
        super.onActivityCreated(bundle);
        SlidingDrawer slidingDrawer = (SlidingDrawer) getActivity().findViewById(R.id.myslidingdrawer);
        this.myslidingDrawer = slidingDrawer;
        slidingDrawer.open();
        drawOpenIndicator();
        this.myslidingDrawer.setOnDrawerOpenListener(new SlidingDrawer.OnDrawerOpenListener() { // from class: com.mtxny.ibms.HomeBottomFragment1.1
            @Override // android.widget.SlidingDrawer.OnDrawerOpenListener
            public void onDrawerOpened() {
                HomeBottomFragment1.this.drawOpenIndicator();
            }
        });
        this.myslidingDrawer.setOnDrawerCloseListener(new SlidingDrawer.OnDrawerCloseListener() { // from class: com.mtxny.ibms.HomeBottomFragment1.2
            @Override // android.widget.SlidingDrawer.OnDrawerCloseListener
            public void onDrawerClosed() {
                HomeBottomFragment1.this.drawCloseIndicator();
            }
        });
        MapsInitializer.updatePrivacyShow(getContext(), true, true);
        MapsInitializer.updatePrivacyAgree(getContext(), true);
        MapView mapView = (MapView) getActivity().findViewById(R.id.map);
        this.mapView = mapView;
        mapView.onCreate(bundle);
        init();
        initBanner();
        ((ImageView) getActivity().findViewById(R.id.image1)).setOnClickListener(new View.OnClickListener() { // from class: com.mtxny.ibms.HomeBottomFragment1.3
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                HomeBottomFragment1.this.aMap.setMyLocationType(1);
                HomeBottomFragment1.this.mLocationOption = new AMapLocationClientOption();
                try {
                    HomeBottomFragment1.this.mlocationClient = new AMapLocationClient(HomeBottomFragment1.this.getContext());
                    HomeBottomFragment1.this.mlocationClient.setLocationListener(HomeBottomFragment1.this.mLocationListener);
                    HomeBottomFragment1.this.mLocationOption.setLocationMode(AMapLocationClientOption.AMapLocationMode.Hight_Accuracy);
                    HomeBottomFragment1.this.mLocationOption.setOnceLocation(true);
                    HomeBottomFragment1.this.mLocationOption.setOnceLocationLatest(true);
                    HomeBottomFragment1.this.mLocationOption.setNeedAddress(true);
                    HomeBottomFragment1.this.mLocationOption.setLocationCacheEnable(false);
                    HomeBottomFragment1.this.mlocationClient.setLocationOption(HomeBottomFragment1.this.mLocationOption);
                    HomeBottomFragment1.this.mlocationClient.startLocation();
                } catch (Exception e) {
                    e.printStackTrace();
                }
            }
        });
        ((ImageView) getActivity().findViewById(R.id.image3)).setOnClickListener(new View.OnClickListener() { // from class: com.mtxny.ibms.HomeBottomFragment1.4
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                long jCurrentTimeMillis = System.currentTimeMillis();
                if (jCurrentTimeMillis - HomeBottomFragment1.this.refreshClickedTime > 3000) {
                    HomeBottomFragment1.this.refreshClickedTime = jCurrentTimeMillis;
                    HomeBottomFragment1.this.postGetAppDeviceInfo();
                }
            }
        });
        ImageView imageView = (ImageView) getActivity().findViewById(R.id.iv_ll_orders);
        TextView textView = (TextView) getActivity().findViewById(R.id.textView53);
        if (this.login_identity == 4) {
            imageView.setBackgroundColor(-1);
            textView.setTextColor(-1);
        } else {
            imageView.setImageResource(R.mipmap.icon_order2_3x);
            textView.setTextColor(-7500403);
        }
        showOverdueInfo();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void drawOpenIndicator() {
        TextView textView = (TextView) getActivity().findViewById(R.id.text_sliding);
        LinearLayout linearLayout = (LinearLayout) getActivity().findViewById(R.id.linearLayout1);
        LinearLayout linearLayout2 = (LinearLayout) getActivity().findViewById(R.id.linearLayout2);
        textView.setBackgroundResource(R.drawable.shape10_1);
        ViewGroup.LayoutParams layoutParams = linearLayout.getLayoutParams();
        layoutParams.width = -1;
        layoutParams.height = CommonUtils.dp2px(20, getActivity());
        linearLayout.setLayoutParams(layoutParams);
        linearLayout2.setBackgroundColor(Color.parseColor("#FFFFFF"));
        linearLayout2.setPadding(0, 20, 0, 10);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void drawCloseIndicator() {
        TextView textView = (TextView) getActivity().findViewById(R.id.text_sliding);
        LinearLayout linearLayout = (LinearLayout) getActivity().findViewById(R.id.linearLayout1);
        textView.setBackgroundResource(R.drawable.icon_up_arrow3x);
        ViewGroup.LayoutParams layoutParams = linearLayout.getLayoutParams();
        layoutParams.width = CommonUtils.dp2px(50, getActivity());
        layoutParams.height = CommonUtils.dp2px(20, getActivity());
        linearLayout.setLayoutParams(layoutParams);
    }

    private void deviceDefense(String str) {
        LoadingDialog.show((Context) getActivity(), R.string.loadingFromInternet, false, (DialogInterface.OnClickListener) null);
        HashMap map = new HashMap();
        map.put("number", this.number);
        map.put("operation", str);
        map.putAll(CommonUtils.getCommonParams());
        map.put("token", CommonUtils.getToken(map));
        OkhttpUtil.okHttpPost(URLConstant.DEVICE_DEFENSE, map, new CallBackUtil.CallBackString() { // from class: com.mtxny.ibms.HomeBottomFragment1.5
            @Override // com.mtxny.ibms.okhttp.CallBackUtil
            public void onFailure(Call call, Exception exc) {
                LoadingDialog.gone();
                ToastUtil.showMsg(HomeBottomFragment1.this.getActivity(), R.string.internetWrong);
            }

            @Override // com.mtxny.ibms.okhttp.CallBackUtil
            public void onResponse(String str2) {
                try {
                    LoadingDialog.gone();
                    ToastUtil.showMsg(HomeBottomFragment1.this.getActivity(), new JSONObject(str2).getString("message"));
                } catch (Exception e) {
                    e.printStackTrace();
                }
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public synchronized void postGetAppDeviceInfo() {
        resetDeviceInfo();
        if (!((HomeBottom) getActivity()).isUpdateDialogShowing()) {
            LoadingDialog.show((Context) getActivity(), R.string.loadingFromInternet, false, (DialogInterface.OnClickListener) null);
        }
        if (TextUtils.isEmpty(this.number)) {
            if (LoadingDialog.isShow()) {
                LoadingDialog.gone();
            }
            return;
        }
        HashMap map = new HashMap();
        map.put("number", this.number);
        map.putAll(CommonUtils.getCommonParams());
        map.put("token", CommonUtils.getToken(map));
        OkhttpUtil.okHttpPost(URLConstant.APP_DEVICE_INFO, map, new CallBackUtil.CallBackString() { // from class: com.mtxny.ibms.HomeBottomFragment1.6
            @Override // com.mtxny.ibms.okhttp.CallBackUtil
            public void onFailure(Call call, Exception exc) {
                LoadingDialog.gone();
                ToastUtil.showMsg(HomeBottomFragment1.this.getActivity(), R.string.internetWrong);
            }

            @Override // com.mtxny.ibms.okhttp.CallBackUtil
            public void onResponse(String str) {
                try {
                    DeviceInfoBean deviceInfoBean = (DeviceInfoBean) GsonUtil.GsonToBean(str, DeviceInfoBean.class);
                    if (deviceInfoBean == null) {
                        LoadingDialog.gone();
                        ToastUtil.showMsg(HomeBottomFragment1.this.getActivity(), R.string.internetWrong);
                        return;
                    }
                    if (deviceInfoBean.getResult().equals("1")) {
                        LoadingDialog.gone();
                        HomeBottomFragment1.this.mDeviceInfoBean = deviceInfoBean;
                        HomeBottomFragment1.this.divice_id = deviceInfoBean.getData().getId();
                        HomeBottomFragment1.this.addMaker(HomeBottomFragment1.this.mDeviceInfoBean.getData());
                        CoordinateConverter coordinateConverter = new CoordinateConverter(HomeBottomFragment1.this.getContext());
                        coordinateConverter.from(CoordinateConverter.CoordType.GPS);
                        coordinateConverter.coord(new LatLng(Double.parseDouble(HomeBottomFragment1.this.mDeviceInfoBean.getData().getLat()), Double.parseDouble(HomeBottomFragment1.this.mDeviceInfoBean.getData().getLng())));
                        LatLng latLngConvert = coordinateConverter.convert();
                        HomeBottomFragment1.this.initAddress(latLngConvert.latitude, latLngConvert.longitude);
                        if (HomeBottomFragment1.this.clickMaker.getObject() != null) {
                            HomeBottomFragment1.this.clickMaker.showInfoWindow();
                            HomeBottomFragment1.this.showOfflineToast();
                        }
                        HomeBottomFragment1.this.tvDeviceNo.setText(HomeBottomFragment1.this.mDeviceInfoBean.getData().getNumber());
                        HomeBottomFragment1.this.showBindPhoneDialog();
                        return;
                    }
                    LoadingDialog.gone();
                    ToastUtil.showMsg(deviceInfoBean.getMessage());
                } catch (Exception e) {
                    e.printStackTrace();
                }
            }
        });
    }

    private void resetDeviceInfo() {
        this.mDeviceInfoBean = null;
        this.localArea = "";
    }

    @Override // com.mtxny.ibms.base.BaseFragment, androidx.fragment.app.Fragment
    public void onStart() {
        super.onStart();
    }

    private void init() {
        if (this.aMap == null) {
            this.aMap = this.mapView.getMap();
            if (CommonUtils.getLanguage().equals(OtherConstant.EN_US)) {
                this.aMap.setMapLanguage("en");
            } else {
                this.aMap.setMapLanguage("zh_cn");
            }
            setUpMap();
            this.aMap.setOnMarkerClickListener(this);
            this.aMap.setInfoWindowAdapter(this);
            this.aMap.setOnMapClickListener(this);
        }
    }

    private void setUpMap() {
        this.aMap.getUiSettings().setMyLocationButtonEnabled(false);
        this.aMap.setMyLocationEnabled(true);
        this.aMap.setMyLocationType(1);
        this.mLocationListener = new AMapLocationListener() { // from class: com.mtxny.ibms.HomeBottomFragment1.7
            @Override // com.amap.api.location.AMapLocationListener
            public void onLocationChanged(AMapLocation aMapLocation) {
                LogUtil.e("maptest", "----onLocationChanged--");
                if (aMapLocation != null) {
                    LogUtil.e("maptest", "----onLocationChanged 111--");
                    if (aMapLocation != null && aMapLocation.getErrorCode() == 0) {
                        MyLocationStyle myLocationStyle = new MyLocationStyle();
                        myLocationStyle.myLocationType(1);
                        HomeBottomFragment1.this.aMap.setMyLocationStyle(myLocationStyle);
                        HomeBottomFragment1.this.aMap.setMyLocationEnabled(true);
                    } else {
                        LogUtil.e("AmapErr", "定位失败," + aMapLocation.getErrorCode() + ": " + aMapLocation.getErrorInfo());
                    }
                }
                HomeBottomFragment1.this.moveAMap(aMapLocation.getLatitude(), aMapLocation.getLongitude());
            }
        };
    }

    public void checkOverDue() {
        long jCurrentTimeMillis = System.currentTimeMillis();
        long j = PreferenceUtil.getLong("overDueStamp", 0L);
        this.overDueStamp = j;
        if (j == 0) {
            this.overDueStamp = jCurrentTimeMillis;
            PreferenceUtil.commitLong("overDueStamp", jCurrentTimeMillis);
        }
        LogUtil.e("overdue", "------overDueStamp=" + this.overDueStamp);
        LogUtil.e("overdue", "------currStamp=" + jCurrentTimeMillis);
        if (Math.abs(jCurrentTimeMillis - this.overDueStamp) / 1000 > 86400) {
            this.overDueStamp = jCurrentTimeMillis;
            PreferenceUtil.commitLong("overDueStamp", jCurrentTimeMillis);
            showOverdueInfo();
        }
    }

    @Override // androidx.fragment.app.Fragment
    public void onResume() {
        super.onResume();
        this.mapView.onResume();
        if (((HomeBottom) getActivity()).getCurrIndex() == 0) {
            postGetAppDeviceInfo();
            startUpTimer();
            checkOverDue();
            getBanner();
        }
    }

    @Override // androidx.fragment.app.Fragment
    public void onPause() {
        super.onPause();
        this.mapView.onPause();
        stopUpTimer();
        ToastUtil.dismiss();
    }

    @Override // androidx.fragment.app.Fragment
    public void onSaveInstanceState(Bundle bundle) {
        super.onSaveInstanceState(bundle);
        this.mapView.onSaveInstanceState(bundle);
    }

    @Override // androidx.fragment.app.Fragment
    public void onDestroy() {
        super.onDestroy();
        this.mapView.onDestroy();
        AMapLocationClient aMapLocationClient = this.mlocationClient;
        if (aMapLocationClient != null) {
            aMapLocationClient.stopLocation();
            this.mlocationClient.onDestroy();
            this.mLocationOption = null;
        }
        stopUpTimer();
    }

    public void show() {
        View viewInflate = getLayoutInflater().inflate(R.layout.login_selectplatform2222222, (ViewGroup) null);
        BottomSheetDialog bottomSheetDialog = new BottomSheetDialog(getContext());
        bottomSheetDialog.setContentView(viewInflate);
        bottomSheetDialog.getWindow().setBackgroundDrawable(new BitmapDrawable());
        bottomSheetDialog.show();
        TextView textView = (TextView) viewInflate.findViewById(R.id.toast_text1);
        TextView textView2 = (TextView) viewInflate.findViewById(R.id.toast_text2);
        TextView textView3 = (TextView) viewInflate.findViewById(R.id.toast_text3);
        textView.setOnClickListener(new MineOnClick(bottomSheetDialog));
        textView2.setOnClickListener(new MineOnClick(bottomSheetDialog));
        textView3.setOnClickListener(new MineOnClick(bottomSheetDialog));
    }

    @Override // com.amap.api.maps.AMap.InfoWindowAdapter
    public View getInfoWindow(Marker marker) {
        if (this.infoWindow == null) {
            this.infoWindow = LayoutInflater.from(getActivity()).inflate(R.layout.layout_home_infowindow, (ViewGroup) null);
        }
        initDeviceData(this.infoWindow);
        return this.infoWindow;
    }

    private void initDeviceData(View view) {
        if (this.mDeviceInfoBean != null) {
            this.ll_infowindow_soc = (LinearLayout) view.findViewById(R.id.ll_infowindow_soc);
            if (this.mDeviceInfoBean.getData().getApp_show_soc().equals(MessageService.MSG_DB_READY_REPORT)) {
                view.setBackgroundResource(R.mipmap.img_home_bg2);
                this.ll_infowindow_soc.setVisibility(8);
            } else {
                view.setBackgroundResource(R.mipmap.img_home_bg);
                this.ll_infowindow_soc.setVisibility(0);
            }
            TextView textView = (TextView) view.findViewById(R.id.tv_name);
            this.tv_name = textView;
            textView.setText(this.mDeviceInfoBean.getData().getName());
            this.tv_status = (TextView) view.findViewById(R.id.tv_status);
            String status_title = this.mDeviceInfoBean.getData().getStatus_title();
            this.tv_status.setText(status_title);
            if (status_title.contains(getString(R.string.res_offline)) || status_title.contains(getString(R.string.res_overdue)) || status_title.contains(getString(R.string.res_not_enabled))) {
                this.tv_status.setTextColor(SupportMenu.CATEGORY_MASK);
            } else {
                this.tv_status.setTextColor(ViewCompat.MEASURED_STATE_MASK);
            }
            ((TextView) view.findViewById(R.id.tv_upload_time)).setText(this.mDeviceInfoBean.getData().getLive());
            TextView textView2 = (TextView) view.findViewById(R.id.tv_locatetime);
            this.tv_locatetime = textView2;
            textView2.setText(this.mDeviceInfoBean.getData().getLocatetime());
            this.tv_iccid = (TextView) view.findViewById(R.id.tv_iccid);
            if (TextUtils.isEmpty(this.mDeviceInfoBean.getData().getIccid())) {
                this.tv_iccid.setText(R.string.unknown);
            } else {
                this.tv_iccid.setText(this.mDeviceInfoBean.getData().getIccid());
            }
            TextView textView3 = (TextView) view.findViewById(R.id.tv_gps);
            this.tv_gps = textView3;
            textView3.setText(this.mDeviceInfoBean.getData().getGnss());
            this.tv_theftproof_status = (TextView) view.findViewById(R.id.tv_theftproof_status);
            if (this.mDeviceInfoBean.getData().getTheftState() == null) {
                this.tv_theftproof_status.setText(R.string.data_error);
            } else {
                String theftState = this.mDeviceInfoBean.getData().getTheftState();
                byte b = -1;
                int iHashCode = theftState.hashCode();
                if (iHashCode != 49) {
                    if (iHashCode == 50 && theftState.equals("2")) {
                        b = 1;
                    }
                } else if (theftState.equals("1")) {
                    b = 0;
                }
                if (b == 0) {
                    this.tv_theftproof_status.setText(R.string.set_up_defences);
                } else if (b == 1) {
                    this.tv_theftproof_status.setText(R.string.no_fortification);
                } else {
                    this.tv_theftproof_status.setText(R.string.unknown);
                }
            }
            this.tv_device_voltage = (TextView) view.findViewById(R.id.tv_device_voltage);
            if (TextUtils.isEmpty(this.mDeviceInfoBean.getData().getVolt())) {
                this.tv_device_voltage.setText(R.string.unknown);
            } else {
                this.tv_device_voltage.setText(this.mDeviceInfoBean.getData().getVolt() + ExifInterface.GPS_MEASUREMENT_INTERRUPTED);
            }
            this.tv_device_area = (TextView) view.findViewById(R.id.tv_device_area);
            if (TextUtils.isEmpty(this.localArea)) {
                this.tv_device_area.setText(R.string.unknown);
            } else {
                this.tv_device_area.setText(this.localArea);
            }
            this.tv_info_soc = (TextView) view.findViewById(R.id.tv_infowindow_soc);
            if (TextUtils.isEmpty(this.mDeviceInfoBean.getData().getSoc())) {
                this.tv_info_soc.setText(R.string.unknown);
            } else {
                this.tv_info_soc.setText(this.mDeviceInfoBean.getData().getSoc() + "%");
            }
            this.tv_info_state = (TextView) view.findViewById(R.id.tv_infowindow_bms_state);
            int i = StringUtil.isEmpty(this.mDeviceInfoBean.getData().getWorkState()) ? 0 : Integer.parseInt(this.mDeviceInfoBean.getData().getWorkState());
            if (i == 0) {
                this.tv_info_state.setText(getString(R.string.str_work_discharge));
            } else if (i == 1) {
                this.tv_info_state.setText(getString(R.string.str_work_charge));
            } else if (i == 2) {
                this.tv_info_state.setText(getString(R.string.str_work_idle));
            } else {
                this.tv_info_state.setText(getString(R.string.str_work_unknown));
            }
            this.ivSingnal = (ImageView) view.findViewById(R.id.ivSingnal);
            int i2 = Integer.parseInt(this.mDeviceInfoBean.getData().getRssi());
            if (i2 >= 81) {
                this.ivSingnal.setBackgroundResource(R.mipmap.icon_signal_05);
                return;
            }
            if (i2 >= 61) {
                this.ivSingnal.setBackgroundResource(R.mipmap.icon_signal_04);
                return;
            }
            if (i2 >= 41) {
                this.ivSingnal.setBackgroundResource(R.mipmap.icon_signal_03);
                return;
            }
            if (i2 >= 21) {
                this.ivSingnal.setBackgroundResource(R.mipmap.icon_signal_02);
            } else if (i2 > 0) {
                this.ivSingnal.setBackgroundResource(R.mipmap.icon_signal_01);
            } else {
                this.ivSingnal.setBackgroundResource(R.mipmap.icon_signal_00);
            }
        }
    }

    public void initAddress(double d, double d2) {
        RegeocodeQuery regeocodeQuery = new RegeocodeQuery(new LatLonPoint(d, d2), 10.0f, GeocodeSearch.AMAP);
        try {
            GeocodeSearch geocodeSearch = new GeocodeSearch(getActivity());
            geocodeSearch.getFromLocationAsyn(regeocodeQuery);
            geocodeSearch.setOnGeocodeSearchListener(new GeocodeSearch.OnGeocodeSearchListener() { // from class: com.mtxny.ibms.HomeBottomFragment1.8
                @Override // com.amap.api.services.geocoder.GeocodeSearch.OnGeocodeSearchListener
                public void onGeocodeSearched(GeocodeResult geocodeResult, int i) {
                }

                @Override // com.amap.api.services.geocoder.GeocodeSearch.OnGeocodeSearchListener
                public void onRegeocodeSearched(RegeocodeResult regeocodeResult, int i) {
                    if (i == 1000) {
                        RegeocodeAddress regeocodeAddress = regeocodeResult.getRegeocodeAddress();
                        HomeBottomFragment1.this.localArea = regeocodeAddress.getFormatAddress();
                    }
                    HomeBottomFragment1.this.clickMaker.hideInfoWindow();
                    if (HomeBottomFragment1.this.clickMaker.getObject() != null) {
                        HomeBottomFragment1.this.clickMaker.showInfoWindow();
                    }
                }
            });
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    @Override // com.amap.api.maps.AMap.OnMapClickListener
    public void onMapClick(LatLng latLng) {
        Marker marker = this.clickMaker;
        if (marker == null || !marker.isInfoWindowShown()) {
            return;
        }
        this.clickMaker.hideInfoWindow();
    }

    @Override // com.amap.api.maps.AMap.OnMarkerClickListener
    public boolean onMarkerClick(Marker marker) {
        if (marker.getObject() == null) {
            if (this.clickMaker.isInfoWindowShown()) {
                this.clickMaker.hideInfoWindow();
            }
            this.clickMaker = marker;
            return true;
        }
        this.clickMaker = marker;
        marker.showInfoWindow();
        return true;
    }

    class MineOnClick implements View.OnClickListener {
        private BottomSheetDialog dialog;

        public MineOnClick(BottomSheetDialog bottomSheetDialog) {
            this.dialog = bottomSheetDialog;
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            if (StringUtil.isEmpty(HomeBottomFragment1.this.localArea) && (view.getId() == R.id.toast_text1 || view.getId() == R.id.toast_text2)) {
                ToastUtil.showMsg("未知的地址");
                return;
            }
            switch (view.getId()) {
                case R.id.toast_text1 /* 2131297040 */:
                    if (HomeBottomFragment1.this.mDeviceInfoBean != null) {
                        Double dValueOf = Double.valueOf(Double.parseDouble(HomeBottomFragment1.this.mDeviceInfoBean.getData().getLat()));
                        Double dValueOf2 = Double.valueOf(Double.parseDouble(HomeBottomFragment1.this.mDeviceInfoBean.getData().getLng()));
                        GPSTransformer.GPSPoint gPSPoint = new GPSTransformer.GPSPoint();
                        gPSPoint.lat = dValueOf.doubleValue();
                        gPSPoint.lng = dValueOf2.doubleValue();
                        GPSTransformer.GPSPoint gPSPointWgs84tobd09 = GPSTransformer.wgs84tobd09(gPSPoint);
                        GoogleNavigateUtil.startBaiduNavigate(HomeBottomFragment1.this.getActivity(), new LatLng(gPSPointWgs84tobd09.lat, gPSPointWgs84tobd09.lng));
                    }
                    break;
                case R.id.toast_text2 /* 2131297041 */:
                    if (HomeBottomFragment1.this.mDeviceInfoBean != null) {
                        GoogleNavigateUtil.startGaodeNavigate(HomeBottomFragment1.this.getActivity(), new LatLng(HomeBottomFragment1.this.deviceLat, HomeBottomFragment1.this.deviceLng));
                    }
                    break;
            }
            this.dialog.dismiss();
        }
    }

    @Subscribe(threadMode = ThreadMode.MAIN)
    public void onReceiveDeviceInfoEvent(DeviceInfoEvent deviceInfoEvent) {
        if (deviceInfoEvent != null) {
            String number = deviceInfoEvent.getData().getNumber();
            this.number = number;
            this.tvDeviceNo.setText(number);
            if (deviceInfoEvent.getType() == 2) {
                HomeBottom homeBottom = (HomeBottom) getActivity();
                homeBottom.mViewPager.setCurrentItem(0);
                HomeBottomFragment2 homeBottomFragment2 = (HomeBottomFragment2) homeBottom.getFragmentList().get(1);
                homeBottomFragment2.setSelectNumber(deviceInfoEvent.getData().getNumber());
                homeBottomFragment2.scrollFlag = true;
                changeFragment2LeftMenu(deviceInfoEvent.getData(), homeBottomFragment2);
            }
            postGetAppDeviceInfo();
            init();
        }
    }

    public void addMaker(DeviceInfoBean.DeviceInfoData deviceInfoData) {
        CoordinateConverter coordinateConverter = new CoordinateConverter(getContext());
        coordinateConverter.from(CoordinateConverter.CoordType.GPS);
        coordinateConverter.coord(new LatLng(Double.parseDouble(deviceInfoData.getLat()), Double.parseDouble(deviceInfoData.getLng())));
        LatLng latLngConvert = coordinateConverter.convert();
        this.deviceLat = latLngConvert.latitude;
        double d = latLngConvert.longitude;
        this.deviceLng = d;
        moveAMap(this.deviceLat, d);
        LogUtil.e("maptest", "--------lat=" + this.deviceLat + "-----lng=" + this.deviceLng);
        Marker marker = this.clickMaker;
        if (marker != null) {
            marker.remove();
        }
        String status_title = this.mDeviceInfoBean.getData().getStatus_title();
        if (status_title.contains(getString(R.string.res_offline)) || status_title.contains(getString(R.string.res_overdue)) || status_title.contains(getString(R.string.res_not_enabled))) {
            this.clickMaker = this.aMap.addMarker(new MarkerOptions().position(new LatLng(this.deviceLat, this.deviceLng)).draggable(false).icon(BitmapDescriptorFactory.fromBitmap(BitmapFactory.decodeResource(getResources(), R.mipmap.icon_store_position_3x_offline))));
        } else {
            this.clickMaker = this.aMap.addMarker(new MarkerOptions().position(new LatLng(this.deviceLat, this.deviceLng)).draggable(false).icon(BitmapDescriptorFactory.fromBitmap(BitmapFactory.decodeResource(getResources(), R.mipmap.icon_store_position_3x))));
        }
        this.clickMaker.setObject(deviceInfoData);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void moveAMap(double d, double d2) {
        if (this.zoomFlag) {
            this.zoomFlag = false;
            this.aMap.moveCamera(CameraUpdateFactory.newCameraPosition(new CameraPosition(new LatLng(d, d2), 15.0f, 0.0f, 0.0f)));
        } else {
            this.aMap.moveCamera(CameraUpdateFactory.newLatLng(new LatLng(d, d2)));
        }
        this.aMap.setPointToCenter(CommonUtils.getScreenWidth(getContext()) / 2, CommonUtils.getScreenHeight(getContext()) / 2);
    }

    public void changeFragment2LeftMenu(ApplistBeanForList.RowsData rowsData, HomeBottomFragment2 homeBottomFragment2) {
        String str;
        String operator_id = rowsData.getOperator_id();
        String manufacturer_id = rowsData.getManufacturer_id();
        String store_id = rowsData.getStore_id();
        if (!store_id.equals(MessageService.MSG_DB_READY_REPORT)) {
            str = "store";
        } else if (!operator_id.equals(MessageService.MSG_DB_READY_REPORT)) {
            str = "operator";
            store_id = operator_id;
        } else {
            if (manufacturer_id.equals(MessageService.MSG_DB_READY_REPORT)) {
                return;
            }
            str = "manufacturer";
            store_id = manufacturer_id;
        }
        homeBottomFragment2.changeLeftMenu(str, store_id);
        homeBottomFragment2.clearSearch();
    }

    public void showOverdueInfo() {
        IosDialog iosDialog = this.mIosDialog;
        if (iosDialog == null || !iosDialog.isShowing()) {
            int i = PreferenceUtil.getInt(SPKeyGlobal.KEY_LOGIN_IDENTITY, -1);
            int i2 = PreferenceUtil.getInt(SPKeyGlobal.KEY_LOGIN_COMPANY_ID, 0);
            String string = PreferenceUtil.getString(SPKeyGlobal.LOGIN_SPECIALAUTH, "");
            if (i == 2 || i == 3 || i == 4) {
                new Thread(new AnonymousClass9(i, i2, string)).start();
            }
        }
    }

    /* JADX INFO: renamed from: com.mtxny.ibms.HomeBottomFragment1$9, reason: invalid class name */
    class AnonymousClass9 implements Runnable {
        final /* synthetic */ int val$loginType;
        final /* synthetic */ int val$mLoginId;
        final /* synthetic */ String val$specialAuth;

        AnonymousClass9(int i, int i2, String str) {
            this.val$loginType = i;
            this.val$mLoginId = i2;
            this.val$specialAuth = str;
        }

        @Override // java.lang.Runnable
        public void run() {
            HashMap map = new HashMap();
            map.putAll(CommonUtils.getCommonParams());
            map.put("token", CommonUtils.getToken(map));
            OkhttpUtil.okHttpPost(URLConstant.EXPIRE_INFO, map, new CallBackUtil.CallBackString() { // from class: com.mtxny.ibms.HomeBottomFragment1.9.1
                @Override // com.mtxny.ibms.okhttp.CallBackUtil
                public void onFailure(Call call, Exception exc) {
                }

                @Override // com.mtxny.ibms.okhttp.CallBackUtil
                public void onResponse(String str) {
                    LogUtil.e(RequestConstant.ENV_TEST, "------onResponse------" + str);
                    try {
                        OverduInfoBean overduInfoBean = (OverduInfoBean) GsonUtil.GsonToBean(str, OverduInfoBean.class);
                        if (overduInfoBean == null || ((HomeBottom) HomeBottomFragment1.this.getActivity()).isUpdateDialogShowing() || !overduInfoBean.getResult().equals("1")) {
                            return;
                        }
                        int i = Integer.parseInt(overduInfoBean.getData().getTotal());
                        int i2 = Integer.parseInt(overduInfoBean.getData().getPopFlag());
                        if (i <= 0 || i2 != 1) {
                            return;
                        }
                        HomeBottomFragment1.this.mIosDialog = new IosDialog(HomeBottomFragment1.this.getActivity(), R.style.iosDialog);
                        HomeBottomFragment1.this.mIosDialog.setTv(HomeBottomFragment1.this.getString(R.string.str_overdu_toast1) + i + HomeBottomFragment1.this.getString(R.string.str_overdu_toast3));
                        HomeBottomFragment1.this.mIosDialog.setCanceledOnTouchOutside(true);
                        HomeBottomFragment1.this.mIosDialog.setCancelable(true);
                        TextView textView = HomeBottomFragment1.this.mIosDialog.getTextView();
                        textView.setGravity(3);
                        textView.setTextSize(14.0f);
                        RelativeLayout.LayoutParams layoutParams = new RelativeLayout.LayoutParams(textView.getLayoutParams());
                        ((ViewGroup.MarginLayoutParams) layoutParams).leftMargin = DensityUtil.dip2px(HomeBottomFragment1.this.getContext(), 10.0f);
                        ((ViewGroup.MarginLayoutParams) layoutParams).rightMargin = DensityUtil.dip2px(HomeBottomFragment1.this.getContext(), 10.0f);
                        ((ViewGroup.MarginLayoutParams) layoutParams).topMargin = DensityUtil.dip2px(HomeBottomFragment1.this.getContext(), 10.0f);
                        ((ViewGroup.MarginLayoutParams) layoutParams).bottomMargin = DensityUtil.dip2px(HomeBottomFragment1.this.getContext(), 10.0f);
                        textView.setLayoutParams(layoutParams);
                        Button button = (Button) HomeBottomFragment1.this.mIosDialog.findViewById(R.id.btn_cancel);
                        Button button2 = (Button) HomeBottomFragment1.this.mIosDialog.findViewById(R.id.btn_exit);
                        button.setVisibility(0);
                        button.setTextSize(16.0f);
                        button2.setTextSize(16.0f);
                        HomeBottomFragment1.this.mIosDialog.findViewById(R.id.divider).setVisibility(0);
                        HomeBottomFragment1.this.mIosDialog.setButton_cancel(HomeBottomFragment1.this.getString(R.string.str_iknow));
                        HomeBottomFragment1.this.mIosDialog.setButton_confirm(HomeBottomFragment1.this.getString(R.string.str_go_charge));
                        if (AnonymousClass9.this.val$loginType == 2 && AnonymousClass9.this.val$mLoginId != 1 && !AnonymousClass9.this.val$specialAuth.contains("renew")) {
                            button2.setVisibility(8);
                        }
                        HomeBottomFragment1.this.mIosDialog.setOnCancelListener(new View.OnClickListener() { // from class: com.mtxny.ibms.HomeBottomFragment1.9.1.1
                            @Override // android.view.View.OnClickListener
                            public void onClick(View view) {
                                if (HomeBottomFragment1.this.mIosDialog != null) {
                                    HomeBottomFragment1.this.mIosDialog.dismiss();
                                    HomeBottomFragment1.this.mIosDialog = null;
                                }
                            }
                        });
                        HomeBottomFragment1.this.mIosDialog.setOnConfirmListener(new View.OnClickListener() { // from class: com.mtxny.ibms.HomeBottomFragment1.9.1.2
                            @Override // android.view.View.OnClickListener
                            public void onClick(View view) {
                                if (HomeBottomFragment1.this.mIosDialog != null) {
                                    HomeBottomFragment1.this.mIosDialog.dismiss();
                                    HomeBottomFragment1.this.mIosDialog = null;
                                }
                                HomeBottomFragment1.this.gotoRecharge();
                            }
                        });
                        HomeBottomFragment1.this.mIosDialog.show();
                    } catch (Exception e) {
                        e.printStackTrace();
                    }
                }
            });
        }
    }

    public void gotoRecharge() {
        int i = PreferenceUtil.getInt(SPKeyGlobal.KEY_LOGIN_IDENTITY, -1);
        Intent intent = new Intent(getActivity(), (Class<?>) Web.class);
        intent.putExtra("title", getString(R.string.recharge));
        intent.putExtra("url", "https://app.mtbms.com:883/front/battery_h5_android/dist/index.html#/recharge?sid=" + this.sid + "&user_type=&user_id=&loginType=" + i);
        startActivity(intent);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void showOfflineToast() {
        DeviceInfoBean deviceInfoBean = this.mDeviceInfoBean;
        if (deviceInfoBean == null || deviceInfoBean.getData() == null) {
            return;
        }
        HomeBottom homeBottom = (HomeBottom) getActivity();
        if (homeBottom == null || homeBottom.mViewPager.getCurrentItem() == 0) {
            String live = this.mDeviceInfoBean.getData().getLive();
            if ((CommonUtils.getTimeStamp(CommonUtils.getCurDate("yyyy-MM-dd HH:mm:ss"), "yyyy-MM-dd HH:mm:ss") / 1000) - 1800 > CommonUtils.getTimeStamp(live, "yyyy-MM-dd HH:mm:ss") / 1000) {
                ToastUtil.showMsg(getString(R.string.str_offline_toast));
            }
        }
    }

    private void startUpTimer() {
        TimerTask timerTask;
        LogUtil.e("maptest", "----startUpTimer----");
        if (this.upTimer != null) {
            return;
        }
        this.upTimer = new Timer();
        this.upTimerTask = new TimerTask() { // from class: com.mtxny.ibms.HomeBottomFragment1.11
            @Override // java.util.TimerTask, java.lang.Runnable
            public void run() {
                LogUtil.e("maptest", "------upTimerTask-----");
                HomeBottomFragment1.this.mHandler.sendEmptyMessage(0);
            }
        };
        LogUtil.e("maptest", "----startUpTimer 222222222----");
        Timer timer = this.upTimer;
        if (timer == null || (timerTask = this.upTimerTask) == null) {
            return;
        }
        timer.schedule(timerTask, 30000L, 30000L);
    }

    private void stopUpTimer() {
        LogUtil.e("maptest", "----stopUpTimer----");
        Timer timer = this.upTimer;
        if (timer != null) {
            timer.cancel();
            this.upTimer = null;
        }
        TimerTask timerTask = this.upTimerTask;
        if (timerTask != null) {
            timerTask.cancel();
            this.upTimerTask = null;
        }
    }

    public void initBanner() {
        this.tv_banner.setOnClickListener(new View.OnClickListener() { // from class: com.mtxny.ibms.HomeBottomFragment1.12
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                HomeBottomFragment1.this.showBannerContent();
            }
        });
        this.iv_banner_close.setOnClickListener(new View.OnClickListener() { // from class: com.mtxny.ibms.HomeBottomFragment1.13
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                HomeBottomFragment1.this.ll_banner.setVisibility(8);
                PreferenceUtil.commitInt("banner", HomeBottomFragment1.this.bannerId);
            }
        });
        getBanner();
    }

    public void getBanner() {
        new Thread(new Runnable() { // from class: com.mtxny.ibms.HomeBottomFragment1.14
            /* JADX WARN: Multi-variable type inference failed */
            /* JADX WARN: Removed duplicated region for block: B:25:0x0055  */
            /* JADX WARN: Removed duplicated region for block: B:49:? A[RETURN, SYNTHETIC] */
            /* JADX WARN: Type inference failed for: r2v0 */
            /* JADX WARN: Type inference failed for: r2v1 */
            /* JADX WARN: Type inference failed for: r2v10 */
            /* JADX WARN: Type inference failed for: r2v2, types: [java.io.BufferedReader] */
            /* JADX WARN: Type inference failed for: r2v3 */
            @Override // java.lang.Runnable
            /*
                Code decompiled incorrectly, please refer to instructions dump.
                To view partially-correct add '--show-bad-code' argument
            */
            public void run() throws java.lang.Throwable {
                /*
                    Method dump skipped, instruction units count: 253
                    To view this dump add '--comments-level debug' option
                */
                throw new UnsupportedOperationException("Method not decompiled: com.mtxny.ibms.HomeBottomFragment1.AnonymousClass14.run():void");
            }
        }).start();
    }

    public void showBannerContent() {
        final IosDialog iosDialog = new IosDialog(getActivity(), R.style.iosDialog);
        iosDialog.setTv(this.tv_banner.getText().toString());
        iosDialog.setCanceledOnTouchOutside(false);
        iosDialog.setCancelable(false);
        TextView textView = iosDialog.getTextView();
        textView.setGravity(17);
        textView.setTextSize(14.0f);
        Button button = (Button) iosDialog.findViewById(R.id.btn_cancel);
        Button button2 = (Button) iosDialog.findViewById(R.id.btn_exit);
        button.setVisibility(8);
        button2.setTextSize(16.0f);
        iosDialog.setButton_confirm(getString(R.string.str_iknow));
        iosDialog.setOnConfirmListener(new View.OnClickListener() { // from class: com.mtxny.ibms.HomeBottomFragment1.15
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                iosDialog.dismiss();
            }
        });
        iosDialog.show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void showBindPhoneDialog() {
        String string = PreferenceUtil.getString(SPKeyGlobal.KEY_LOGIN_BIND_PHONE, "");
        if (this.login_identity == 4 && string.equals("") && this.bindPhoneDialog == null && this.bindPhoneFlag) {
            this.bindPhoneFlag = false;
            IosDialog iosDialog = new IosDialog(getContext(), R.style.iosDialog);
            this.bindPhoneDialog = iosDialog;
            iosDialog.setTv(getString(R.string.str_bindPhone_tips));
            this.bindPhoneDialog.findViewById(R.id.btn_cancel).setVisibility(0);
            this.bindPhoneDialog.findViewById(R.id.divider).setVisibility(0);
            this.bindPhoneDialog.setButton_confirm(getString(R.string.confirm));
            this.bindPhoneDialog.setOnConfirmListener(new View.OnClickListener() { // from class: com.mtxny.ibms.HomeBottomFragment1.16
                @Override // android.view.View.OnClickListener
                public void onClick(View view) {
                    HomeBottomFragment1.this.bindPhoneDialog.dismiss();
                    Intent intent = new Intent(HomeBottomFragment1.this.getActivity(), (Class<?>) Web.class);
                    intent.putExtra("title", HomeBottomFragment1.this.getString(R.string.details));
                    intent.putExtra("url", "https://app.mtbms.com:883/front/battery_h5_android/dist/index.html#/details?sid=" + HomeBottomFragment1.this.sid + "&number=" + HomeBottomFragment1.this.number);
                    HomeBottomFragment1.this.startActivity(intent);
                }
            });
            this.bindPhoneDialog.setButton_cancel(getString(R.string.str_btn_cancel));
            this.bindPhoneDialog.setOnCancelListener(new View.OnClickListener() { // from class: com.mtxny.ibms.HomeBottomFragment1.17
                @Override // android.view.View.OnClickListener
                public void onClick(View view) {
                    HomeBottomFragment1.this.bindPhoneDialog.dismiss();
                }
            });
            this.bindPhoneDialog.show();
        }
    }
}
