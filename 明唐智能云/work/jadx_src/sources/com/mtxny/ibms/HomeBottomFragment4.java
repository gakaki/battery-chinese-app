package com.mtxny.ibms;

import android.animation.ValueAnimator;
import android.bluetooth.BluetoothAdapter;
import android.bluetooth.BluetoothDevice;
import android.bluetooth.le.BluetoothLeScanner;
import android.bluetooth.le.ScanCallback;
import android.bluetooth.le.ScanFilter;
import android.bluetooth.le.ScanResult;
import android.bluetooth.le.ScanSettings;
import android.content.Intent;
import android.content.IntentFilter;
import android.graphics.Rect;
import android.os.Bundle;
import android.provider.Settings;
import android.text.Editable;
import android.text.TextUtils;
import android.text.TextWatcher;
import android.view.LayoutInflater;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.animation.AccelerateDecelerateInterpolator;
import android.widget.AdapterView;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.ListAdapter;
import android.widget.ListView;
import android.widget.TextView;
import android.widget.Toast;
import anetwork.channel.util.RequestConstant;
import com.amap.api.maps.utils.SpatialRelationUtil;
import com.amap.api.services.geocoder.GeocodeSearch;
import com.heytap.mcssdk.constant.a;
import com.mtxny.ibms.base.BaseFragment;
import com.mtxny.ibms.bean.BmsInfo;
import com.mtxny.ibms.bean.UpdateBtStateEventBean;
import com.mtxny.ibms.bluetooth.BleUtil;
import com.mtxny.ibms.bluetooth.BlueListAdapter;
import com.mtxny.ibms.bluetooth.BluetoothReceiver;
import com.mtxny.ibms.bluetooth.BluetoothUtil;
import com.mtxny.ibms.bluetooth.ChatClient;
import com.mtxny.ibms.bluetooth.SocketThread;
import com.mtxny.ibms.constant.SPConstant;
import com.mtxny.ibms.util.BlueBaseCommandUtil;
import com.mtxny.ibms.util.CommonUtils;
import com.mtxny.ibms.util.LogUtil;
import com.mtxny.ibms.util.PreferenceUtil;
import com.mtxny.ibms.util.StringUtil;
import com.mtxny.ibms.util.ToastUtil;
import com.mtxny.ibms.widget.DispatchLinearLayout;
import com.mtxny.ibms.widget.IosDialog;
import java.util.ArrayList;
import java.util.List;
import java.util.Timer;
import java.util.TimerTask;
import org.greenrobot.eventbus.EventBus;
import org.greenrobot.eventbus.Subscribe;
import org.greenrobot.eventbus.ThreadMode;

/* JADX INFO: loaded from: classes2.dex */
public class HomeBottomFragment4 extends BaseFragment {
    private static String TAG = "bletest";
    private BlueListAdapter adapter;
    private ValueAnimator anim;
    private BluetoothAdapter bluetoothAdapter;
    private ImageView btn_connect;
    private ChatClient client;
    private BluetoothDevice curConnectDevice;
    private EditText etSearch;
    private boolean hasConnecting;
    private volatile boolean isDiscovering;
    private ListView lv_bluetooth;
    public BleUtil mBleUtil;
    private BluetoothReceiver receiver;
    private FrameLayout rl_bluetooth;
    ScanCallback scanCallback;
    private ListView searchResult;
    private Timer timer;
    private Timer timerScan;
    private TextView tv_discovery;
    public BmsInfo mBmsInfo = BmsInfo.getInstance();
    boolean isBleScaning = false;
    public String[] twoGPro = {"B101N", "B104N", "B105N", "B108N", "B109N", "B121", "B128N", "B201N", "B202N", "B203N", "B205N", "B301N", "B302N", "B303N", "B312N", "B321N", "B501N", "B506N", "B507N", "B508N", "B516N", "B518N", "B526N", "B528N", "B529N", "B530N", "B534N", "B536N", "B556N", "B558N"};
    public int count = 0;
    public boolean showTip = false;

    @Override // androidx.fragment.app.Fragment
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
    }

    @Override // com.mtxny.ibms.base.BaseFragment, androidx.fragment.app.Fragment
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        CommonUtils.switchLanguage(getActivity());
        View viewInflate = layoutInflater.inflate(R.layout.home_bottom_fragment4, viewGroup, false);
        EventBus.getDefault().register(this);
        return viewInflate;
    }

    @Override // androidx.fragment.app.Fragment
    public void onViewCreated(View view, Bundle bundle) {
        super.onViewCreated(view, bundle);
        this.rl_bluetooth = (FrameLayout) view.findViewById(R.id.rl_bluetooth);
        this.tv_discovery = (TextView) view.findViewById(R.id.connect_info);
        this.lv_bluetooth = (ListView) view.findViewById(R.id.lv_bluetooth);
        this.btn_connect = (ImageView) view.findViewById(R.id.btn_connect);
        this.searchResult = (ListView) view.findViewById(R.id.searchResult);
        DispatchLinearLayout dispatchLinearLayout = (DispatchLinearLayout) view.findViewById(R.id.mainRoot);
        this.mBleUtil = BleUtil.getInstance(getContext());
        this.scanCallback = new ScanCallback() { // from class: com.mtxny.ibms.HomeBottomFragment4.1
            @Override // android.bluetooth.le.ScanCallback
            public void onScanResult(int i, ScanResult scanResult) {
                BluetoothDevice device = scanResult.getDevice();
                String name = device.getName();
                if (name == null || !name.matches("(B)\\d{3}[A-Z]{1}\\d{7}")) {
                    return;
                }
                HomeBottomFragment4.this.addAdapDevice(new BlueListAdapter.BlueToothWapper(name, device));
            }

            @Override // android.bluetooth.le.ScanCallback
            public void onScanFailed(int i) {
                LogUtil.e("bletest", "Scan failed with error code " + i);
            }
        };
        EditText editText = (EditText) view.findViewById(R.id.etSearch);
        this.etSearch = editText;
        editText.addTextChangedListener(new TextWatcher() { // from class: com.mtxny.ibms.HomeBottomFragment4.2
            @Override // android.text.TextWatcher
            public void afterTextChanged(Editable editable) {
            }

            @Override // android.text.TextWatcher
            public void beforeTextChanged(CharSequence charSequence, int i, int i2, int i3) {
            }

            @Override // android.text.TextWatcher
            public void onTextChanged(CharSequence charSequence, int i, int i2, int i3) {
                if (i2 > 0 && charSequence.length() == 0) {
                    HomeBottomFragment4.this.searchResult.setVisibility(8);
                    HomeBottomFragment4.this.lv_bluetooth.setVisibility(0);
                }
                if (charSequence.length() > 0) {
                    HomeBottomFragment4.this.searchResult.setVisibility(0);
                    HomeBottomFragment4.this.lv_bluetooth.setVisibility(8);
                }
                HomeBottomFragment4.this.filterSearchList(charSequence.toString());
            }
        });
        display();
        addBroadcast();
        this.rl_bluetooth.setOnClickListener(new View.OnClickListener() { // from class: com.mtxny.ibms.-$$Lambda$HomeBottomFragment4$AUkggqWsDO5wzNz9YeHvHA68hsc
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                this.f$0.lambda$onViewCreated$0$HomeBottomFragment4(view2);
            }
        });
        dispatchLinearLayout.addDispatchTouchListener(new DispatchLinearLayout.DispatchTouchListener() { // from class: com.mtxny.ibms.-$$Lambda$HomeBottomFragment4$ZdUHWhoNXwjj4FFbmoy6QYVaCeQ
            @Override // com.mtxny.ibms.widget.DispatchLinearLayout.DispatchTouchListener
            public final void call(MotionEvent motionEvent) {
                this.f$0.lambda$onViewCreated$1$HomeBottomFragment4(motionEvent);
            }
        });
    }

    public /* synthetic */ void lambda$onViewCreated$0$HomeBottomFragment4(View view) {
        if (BluetoothUtil.getBlueToothStatus(getActivity())) {
            if (this.isDiscovering) {
                this.bluetoothAdapter.cancelDiscovery();
                closeBlueAfter();
                stopBleScan();
                return;
            } else {
                initAdapter();
                openBlueAfter();
                this.count = 0;
                startBluetooth();
                return;
            }
        }
        BluetoothUtil.setBlueToothStatus(getActivity(), true);
    }

    public /* synthetic */ void lambda$onViewCreated$1$HomeBottomFragment4(MotionEvent motionEvent) {
        int rawX = (int) motionEvent.getRawX();
        int rawY = (int) motionEvent.getRawY();
        Rect rect = new Rect();
        this.etSearch.getGlobalVisibleRect(rect);
        if (rect.contains(rawX, rawY)) {
            return;
        }
        this.etSearch.clearFocus();
    }

    private boolean isGPSEnable() {
        String string = Settings.Secure.getString(getContext().getContentResolver(), "location_providers_allowed");
        if (string != null) {
            return string.contains(GeocodeSearch.GPS);
        }
        return false;
    }

    private void showGpsDialog() {
        final IosDialog iosDialog = new IosDialog(getActivity(), R.style.iosDialog);
        iosDialog.setTv("请打开位置信息");
        iosDialog.setCanceledOnTouchOutside(false);
        iosDialog.setCancelable(false);
        iosDialog.findViewById(R.id.btn_cancel).setVisibility(0);
        iosDialog.findViewById(R.id.divider).setVisibility(0);
        iosDialog.setButton_cancel("取消");
        iosDialog.setButton_confirm("打开");
        iosDialog.setOnCancelListener(new View.OnClickListener() { // from class: com.mtxny.ibms.HomeBottomFragment4.3
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                iosDialog.dismiss();
            }
        });
        iosDialog.setOnConfirmListener(new View.OnClickListener() { // from class: com.mtxny.ibms.HomeBottomFragment4.4
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                iosDialog.dismiss();
                HomeBottomFragment4.this.startActivityForResult(new Intent("android.settings.LOCATION_SOURCE_SETTINGS"), 0);
            }
        });
        iosDialog.show();
    }

    public void display() {
        if (BluetoothUtil.getBlueToothStatus(getActivity())) {
            openBlueAfter();
            Init();
            this.count = 0;
            startBluetooth();
            return;
        }
        closeBlueAfter();
    }

    public void clearList() {
        BlueListAdapter blueListAdapter = this.adapter;
        if (blueListAdapter != null) {
            blueListAdapter.clearList();
        }
        if (this.searchResult.getAdapter() != null) {
            ((BlueListAdapter) this.searchResult.getAdapter()).clearList();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void closeBlueAfter() {
        LogUtil.e(RequestConstant.ENV_TEST, "-----closeBlueAfter----");
        ValueAnimator valueAnimator = this.anim;
        if (valueAnimator != null) {
            valueAnimator.cancel();
        }
        this.rl_bluetooth.setBackgroundResource(R.drawable.icon_round_big);
        this.btn_connect.setImageResource(R.drawable.icon_blue_close);
        this.tv_discovery.setText(R.string.bluetooth_open_discovery);
        Timer timer = this.timer;
        if (timer != null) {
            timer.cancel();
        }
        this.isDiscovering = false;
        Timer timer2 = this.timerScan;
        if (timer2 != null) {
            timer2.cancel();
        }
    }

    private void openBlueAfter() {
        this.rl_bluetooth.setBackgroundResource(R.drawable.icon_round_move);
        this.btn_connect.setImageResource(R.drawable.icon_blue_teeth);
        startAnim();
        this.tv_discovery.setText(R.string.searching);
    }

    private void startAnim() {
        ValueAnimator duration = ValueAnimator.ofInt(0, SpatialRelationUtil.A_CIRCLE_DEGREE).setDuration(3000L);
        this.anim = duration;
        duration.setRepeatCount(-1);
        this.anim.setInterpolator(new AccelerateDecelerateInterpolator());
        this.anim.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: com.mtxny.ibms.-$$Lambda$HomeBottomFragment4$7XnDCJY5ncQVFg2ssUZL6zEi__U
            @Override // android.animation.ValueAnimator.AnimatorUpdateListener
            public final void onAnimationUpdate(ValueAnimator valueAnimator) {
                this.f$0.lambda$startAnim$2$HomeBottomFragment4(valueAnimator);
            }
        });
        this.anim.start();
    }

    public /* synthetic */ void lambda$startAnim$2$HomeBottomFragment4(ValueAnimator valueAnimator) {
        this.rl_bluetooth.setRotation(((Integer) valueAnimator.getAnimatedValue()).intValue());
    }

    public void Init() {
        BluetoothAdapter defaultAdapter = BluetoothAdapter.getDefaultAdapter();
        this.bluetoothAdapter = defaultAdapter;
        if (defaultAdapter == null) {
            Toast.makeText(getContext(), "本设备没有蓝牙模块", 0).show();
        } else {
            initAdapter();
        }
    }

    private void initAdapter() {
        ArrayList<BluetoothDevice> arrayList = new ArrayList(this.bluetoothAdapter.getBondedDevices());
        for (BluetoothDevice bluetoothDevice : arrayList) {
            if (bluetoothDevice.getName() != null && bluetoothDevice.getName().matches("(B)\\d{3}[A-Z]{1}\\d{7}")) {
                BluetoothUtil.removeBond(bluetoothDevice);
            }
        }
        arrayList.clear();
        BlueListAdapter blueListAdapter = new BlueListAdapter(getContext(), (ArrayList<BlueListAdapter.BlueToothWapper>) new ArrayList());
        this.adapter = blueListAdapter;
        this.lv_bluetooth.setAdapter((ListAdapter) blueListAdapter);
        this.lv_bluetooth.setOnItemClickListener(new AdapListener(this.adapter));
    }

    public class AdapListener implements AdapterView.OnItemClickListener {
        private BlueListAdapter innerAdapter;

        AdapListener(BlueListAdapter blueListAdapter) {
            this.innerAdapter = blueListAdapter;
        }

        @Override // android.widget.AdapterView.OnItemClickListener
        public void onItemClick(AdapterView<?> adapterView, View view, int i, long j) {
            if (!HomeBottomFragment4.this.hasConnecting) {
                HomeBottomFragment4.this.client = null;
                BlueListAdapter.BlueToothWapper blueToothWapper = (BlueListAdapter.BlueToothWapper) this.innerAdapter.getItem(i);
                HomeBottomFragment4.this.curConnectDevice = blueToothWapper.getDevice();
                String str = blueToothWapper.name;
                Boolean bool = false;
                if (str != null && blueToothWapper.getDevice().getAddress() != null) {
                    if (str != null) {
                        HomeBottomFragment4 homeBottomFragment4 = HomeBottomFragment4.this;
                        if (homeBottomFragment4.deviceNameInArry(str, homeBottomFragment4.twoGPro)) {
                            bool = true;
                        }
                    }
                    if (bool.booleanValue()) {
                        HomeBottomFragment4.this.hasConnecting = true;
                        HomeBottomFragment4.this.mBleUtil.bleDestory();
                        HomeBottomFragment4.this.connect(blueToothWapper.getDevice());
                    } else if (HomeBottomFragment4.this.mBleUtil.bleConnectDevice != null) {
                        String name = HomeBottomFragment4.this.mBleUtil.bleConnectDevice.getName();
                        if (HomeBottomFragment4.this.mBleUtil.bleConnecting) {
                            if (name != null && name.equals(str)) {
                                LogUtil.e("bttest", "-------itemclick  error");
                                return;
                            } else {
                                ToastUtil.showMsg(HomeBottomFragment4.this.getActivity(), "设备连接中...");
                                return;
                            }
                        }
                        LogUtil.e("bttest", "-------itemclick  ok 222");
                        HomeBottomFragment4.this.stopBleScan();
                        HomeBottomFragment4.this.mBleUtil.connect(HomeBottomFragment4.this.curConnectDevice, str);
                    } else {
                        LogUtil.e("bttest", "-------itemclick  ok");
                        HomeBottomFragment4.this.stopBleScan();
                        HomeBottomFragment4.this.mBleUtil.connect(HomeBottomFragment4.this.curConnectDevice, str);
                    }
                    this.innerAdapter.updateConnectState(i, HomeBottomFragment4.this.getString(R.string.device_connecting));
                    return;
                }
                ToastUtil.showMsg(HomeBottomFragment4.this.getString(R.string.str_invalid_device));
                return;
            }
            Toast.makeText(HomeBottomFragment4.this.getContext(), HomeBottomFragment4.this.getString(R.string.has_connecting_device), 0).show();
        }
    }

    public void addAdapDevice(BlueListAdapter.BlueToothWapper blueToothWapper) {
        this.adapter.add(blueToothWapper.getDevice());
        filterSearchList(this.etSearch.getText().toString());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void filterSearchList(String str) {
        List<BlueListAdapter.BlueToothWapper> filterList;
        if (StringUtil.isEmpty(str) || (filterList = getFilterList(str)) == null) {
            return;
        }
        BlueListAdapter blueListAdapter = new BlueListAdapter((ArrayList<BlueListAdapter.BlueToothWapper>) filterList, getContext());
        this.searchResult.setAdapter((ListAdapter) blueListAdapter);
        this.searchResult.setOnItemClickListener(new AdapListener(blueListAdapter));
    }

    private List<BlueListAdapter.BlueToothWapper> getFilterList(String str) {
        if (StringUtil.isEmpty(str)) {
            return null;
        }
        ArrayList arrayList = new ArrayList();
        if (this.adapter == null) {
            return null;
        }
        for (int i = 0; i < this.adapter.getmBlueList().size(); i++) {
            BlueListAdapter.BlueToothWapper blueToothWapper = this.adapter.getmBlueList().get(i);
            if (blueToothWapper.getDevice() != null) {
                str = str.toLowerCase();
                String name = blueToothWapper.getDevice().getName();
                if (name == null) {
                    break;
                }
                if (name != null && name.toLowerCase().contains(str)) {
                    arrayList.add(blueToothWapper);
                }
            }
        }
        return arrayList;
    }

    private void startBluetooth() {
        HomeBottom homeBottom = (HomeBottom) getActivity();
        if (!CommonUtils.isLocationEnabled(getContext()) && homeBottom != null && homeBottom.getCurrIndex() == 3) {
            ToastUtil.showMsg(getActivity(), "请打开位置信息");
        }
        if (this.bluetoothAdapter.isDiscovering()) {
            this.bluetoothAdapter.cancelDiscovery();
        }
        BlueListAdapter blueListAdapter = this.adapter;
        if (blueListAdapter != null) {
            blueListAdapter.clearList();
        }
        LogUtil.e("bletest", "--startBluetooth--");
        this.mBleUtil.bleDestory();
        this.bluetoothAdapter.startDiscovery();
        this.isDiscovering = true;
        this.hasConnecting = false;
        new SocketThread().start();
        startBleScan();
        delayCancel();
        Timer timer = new Timer();
        this.timerScan = timer;
        timer.schedule(new TimerTask() { // from class: com.mtxny.ibms.HomeBottomFragment4.5
            @Override // java.util.TimerTask, java.lang.Runnable
            public void run() {
                if (HomeBottomFragment4.this.isDiscovering && !HomeBottomFragment4.this.bluetoothAdapter.isDiscovering()) {
                    HomeBottomFragment4.this.bluetoothAdapter.startDiscovery();
                }
                HomeBottomFragment4.this.showBtTips();
            }
        }, 0L, a.q);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void showBtTips() {
        int i = this.count + 1;
        this.count = i;
        if (i >= 3) {
            LogUtil.e(RequestConstant.ENV_TEST, "-----showBtTips---" + isVisible());
            if (this.showTip && this.adapter.getmBlueList().size() == 0) {
                getActivity().runOnUiThread(new Runnable() { // from class: com.mtxny.ibms.HomeBottomFragment4.6
                    @Override // java.lang.Runnable
                    public void run() {
                        ToastUtil.showMsg(HomeBottomFragment4.this.getActivity(), HomeBottomFragment4.this.getString(R.string.str_bt_tip));
                    }
                });
            }
            this.count = 0;
        }
    }

    /* JADX INFO: renamed from: com.mtxny.ibms.HomeBottomFragment4$7, reason: invalid class name */
    class AnonymousClass7 extends TimerTask {
        AnonymousClass7() {
        }

        @Override // java.util.TimerTask, java.lang.Runnable
        public void run() {
            LogUtil.e(RequestConstant.ENV_TEST, "-----delayCancel----");
            HomeBottomFragment4.this.bluetoothAdapter.cancelDiscovery();
            HomeBottomFragment4.this.lv_bluetooth.post(new Runnable() { // from class: com.mtxny.ibms.-$$Lambda$HomeBottomFragment4$7$SBQDecpQ0byMebqDZsiL9RRVpl0
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.lambda$run$0$HomeBottomFragment4$7();
                }
            });
            HomeBottomFragment4.this.stopBleScan();
        }

        public /* synthetic */ void lambda$run$0$HomeBottomFragment4$7() {
            HomeBottomFragment4.this.closeBlueAfter();
        }
    }

    private void delayCancel() {
        Timer timer = new Timer();
        this.timer = timer;
        timer.schedule(new AnonymousClass7(), 120000L);
    }

    private void addBroadcast() {
        this.receiver = new BluetoothReceiver(this);
        IntentFilter intentFilter = new IntentFilter("android.bluetooth.device.action.FOUND");
        intentFilter.addAction("android.bluetooth.device.action.BOND_STATE_CHANGED");
        intentFilter.addAction("android.bluetooth.adapter.action.STATE_CHANGED");
        intentFilter.addAction("android.bluetooth.adapter.action.CONNECTION_STATE_CHANGED");
        intentFilter.addAction("android.bluetooth.device.action.PAIRING_REQUEST");
        getContext().registerReceiver(this.receiver, intentFilter);
    }

    @Override // androidx.fragment.app.Fragment
    public void onDestroy() {
        super.onDestroy();
        LogUtil.e("bttest", "----fragment4  onDestroy-----");
        EventBus.getDefault().unregister(this);
        if (this.receiver != null) {
            getContext().unregisterReceiver(this.receiver);
        }
        Timer timer = this.timer;
        if (timer != null) {
            timer.cancel();
        }
        this.isDiscovering = false;
        Timer timer2 = this.timerScan;
        if (timer2 != null) {
            timer2.cancel();
        }
    }

    @Subscribe(threadMode = ThreadMode.MAIN)
    public void onUpdateBtStateEvent(UpdateBtStateEventBean updateBtStateEventBean) {
        LogUtil.e("bletest", "---UpdateBtStateEventBean-----" + updateBtStateEventBean.what);
        int i = updateBtStateEventBean.what;
        if (i == 0) {
            upldateCnnectionStateInfo(getString(R.string.connected), this.mBleUtil.bleConnectDevice);
        } else {
            if (i != 1) {
                return;
            }
            upldateCnnectionStateInfo(getString(R.string.connect_overtime), this.mBleUtil.bleConnectDevice);
            this.mBleUtil.bleDestory();
        }
    }

    public void connect(final BluetoothDevice bluetoothDevice) {
        SocketThread.getClient(bluetoothDevice, new SocketThread.CallObj() { // from class: com.mtxny.ibms.-$$Lambda$HomeBottomFragment4$J7nPNpI97UshzQSPvcjLUkg1eCE
            @Override // com.mtxny.ibms.bluetooth.SocketThread.CallObj
            public final void call(Object obj) {
                this.f$0.lambda$connect$4$HomeBottomFragment4(bluetoothDevice, obj);
            }
        });
    }

    public /* synthetic */ void lambda$connect$4$HomeBottomFragment4(final BluetoothDevice bluetoothDevice, Object obj) {
        this.client = (ChatClient) obj;
        this.rl_bluetooth.postDelayed(new Runnable() { // from class: com.mtxny.ibms.-$$Lambda$HomeBottomFragment4$764qKbolyaM7UadZc8k2J3ItuV4
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.lambda$connect$3$HomeBottomFragment4(bluetoothDevice);
            }
        }, 200L);
    }

    public /* synthetic */ void lambda$connect$3$HomeBottomFragment4(BluetoothDevice bluetoothDevice) {
        if (BluetoothUtil.getBlueToothStatus(getActivity())) {
            ChatClient chatClient = this.client;
            if (chatClient != null && chatClient.getDevice() != null) {
                this.adapter.updateConnectState(bluetoothDevice, getString(R.string.connected));
                if (this.searchResult.getAdapter() != null) {
                    ((BlueListAdapter) this.searchResult.getAdapter()).updateConnectState(bluetoothDevice, getString(R.string.connected));
                }
                BlueBaseCommandUtil.getInstance(this.client).init();
                itentnWeb(bluetoothDevice);
                return;
            }
            upldateCnnectionStateInfo(getString(R.string.connect_overtime), bluetoothDevice);
            this.hasConnecting = false;
        }
    }

    private void itentnWeb(BluetoothDevice bluetoothDevice) {
        this.hasConnecting = false;
        Intent intent = new Intent(getActivity(), (Class<?>) Web.class);
        intent.setFlags(536870912);
        intent.putExtra("title", bluetoothDevice.getName());
        intent.putExtra("url", "https://app.mtbms.com:883/front/battery_h5_android/dist/index.html#/BMSWrapper?isBlueTooth=true");
        intent.putExtra("righttitle", getString(R.string.bluetooth));
        startActivity(intent);
    }

    @Override // androidx.fragment.app.Fragment
    public void onStop() {
        super.onStop();
        LogUtil.e("bletest", "-----onStop---" + this.mBleUtil.bleConnecting);
        this.mBleUtil.bleConnecting = false;
        stopBleScan();
    }

    @Override // androidx.fragment.app.Fragment
    public void onResume() {
        super.onResume();
        LogUtil.e("bletest", "-----onResume---");
        if (this.isDiscovering) {
            startBleScan();
        }
        if (PreferenceUtil.getBoolean(SPConstant.KEY_BLUE_FLUSH, false).booleanValue()) {
            PreferenceUtil.commitBoolean(SPConstant.KEY_BLUE_FLUSH, false);
            if (this.curConnectDevice != null) {
                if (this.client != null) {
                    LogUtil.d(RequestConstant.ENV_TEST, "onResume: ===" + this.client.isConnected());
                    if (this.client.isConnected()) {
                        syncSetStatus(R.string.connected);
                        return;
                    } else {
                        syncSetStatus(-1);
                        return;
                    }
                }
                syncSetStatus(-1);
            }
        }
    }

    private void syncSetStatus(int i) {
        String string = i != -1 ? getString(i) : null;
        this.adapter.updateConnectState(this.curConnectDevice, string);
        if (this.searchResult.getAdapter() != null) {
            ((BlueListAdapter) this.searchResult.getAdapter()).updateConnectState(this.curConnectDevice, string);
        }
    }

    public void upldateCnnectionStateInfo(String str, BluetoothDevice bluetoothDevice) {
        this.adapter.updateSingleConnectState(bluetoothDevice, str);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean deviceNameInArry(String str, String[] strArr) {
        if (strArr.length != 0 && !TextUtils.isEmpty(str)) {
            for (String str2 : strArr) {
                if (str.contains(str2)) {
                    return true;
                }
            }
        }
        return false;
    }

    @Override // androidx.fragment.app.Fragment
    public void setUserVisibleHint(boolean z) {
        super.setUserVisibleHint(z);
        if (getUserVisibleHint()) {
            LogUtil.d(RequestConstant.ENV_TEST, "fragment4-------true");
            this.showTip = true;
            startBleScan();
        } else {
            this.showTip = false;
            stopBleScan();
            LogUtil.d(RequestConstant.ENV_TEST, "fragment4-------false");
        }
    }

    public void startBleScan() {
        if (!this.isBleScaning) {
            LogUtil.e("bletest", "----startBleScan----");
            BluetoothLeScanner bluetoothLeScanner = BluetoothAdapter.getDefaultAdapter().getBluetoothLeScanner();
            ScanSettings scanSettingsBuild = new ScanSettings.Builder().setScanMode(2).build();
            if (bluetoothLeScanner != null) {
                bluetoothLeScanner.startScan((List<ScanFilter>) null, scanSettingsBuild, this.scanCallback);
                this.isBleScaning = true;
                return;
            }
            return;
        }
        LogUtil.e("bletest", "----startBleScan   fail----");
    }

    public void stopBleScan() {
        LogUtil.e("bletest", "----stopBleScan----");
        BluetoothLeScanner bluetoothLeScanner = BluetoothAdapter.getDefaultAdapter().getBluetoothLeScanner();
        if (bluetoothLeScanner != null) {
            bluetoothLeScanner.stopScan(this.scanCallback);
            this.isBleScaning = false;
        }
    }
}
