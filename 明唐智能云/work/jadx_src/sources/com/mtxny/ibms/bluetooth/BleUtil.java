package com.mtxny.ibms.bluetooth;

import android.bluetooth.BluetoothDevice;
import android.bluetooth.BluetoothGatt;
import android.bluetooth.BluetoothGattCallback;
import android.bluetooth.BluetoothGattCharacteristic;
import android.bluetooth.BluetoothGattDescriptor;
import android.bluetooth.BluetoothGattService;
import android.content.Context;
import android.content.Intent;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import com.mtxny.ibms.R;
import com.mtxny.ibms.Web;
import com.mtxny.ibms.bean.BmsInfo;
import com.mtxny.ibms.bean.UpdateBtStateEventBean;
import com.mtxny.ibms.constant.SPKeyGlobal;
import com.mtxny.ibms.util.GsonUtil;
import com.mtxny.ibms.util.LogUtil;
import com.mtxny.ibms.util.PreferenceUtil;
import com.mtxny.ibms.util.StringUtil;
import com.mtxny.ibms.util.ToastUtil;
import com.umeng.analytics.pro.bz;
import com.xiaomi.mipush.sdk.Constants;
import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.Timer;
import java.util.TimerTask;
import java.util.UUID;
import org.android.agoo.message.MessageService;
import org.greenrobot.eventbus.EventBus;

/* JADX INFO: loaded from: classes2.dex */
public class BleUtil {
    private static int DEFAULT_MTU = 200;
    private static String TAG = "bletest";
    private static BluetoothGatt mBluetoothGatt;
    private static BleUtil sInstance;
    public BluetoothDevice bleConnectDevice;
    private Timer bleReConnectTimer;
    private TimerTask bleTimerTask;
    private UUID indicate_UUID_chara;
    private UUID indicate_UUID_service;
    private Context mContext;
    private GetMase mListener;
    private UUID notify_UUID_chara;
    private UUID notify_UUID_service;
    private UUID read_UUID_chara;
    private UUID read_UUID_service;
    private String sendMsg;
    private UUID write_UUID_chara;
    private UUID write_UUID_service;
    private String bleRecvString = "";
    private String bleRecvPackedStr = "";
    public boolean bleConnecting = false;
    public BmsInfo mBmsInfo = BmsInfo.getInstance();
    public String name = "";
    private BluetoothGattCallback gattCallback = new BluetoothGattCallback() { // from class: com.mtxny.ibms.bluetooth.BleUtil.2
        @Override // android.bluetooth.BluetoothGattCallback
        public void onMtuChanged(BluetoothGatt bluetoothGatt, int i, int i2) {
            super.onMtuChanged(bluetoothGatt, i, i2);
            LogUtil.e(BleUtil.TAG, "-------onMtuChanged-----mtu=" + i);
        }

        @Override // android.bluetooth.BluetoothGattCallback
        public void onConnectionStateChange(BluetoothGatt bluetoothGatt, int i, int i2) {
            super.onConnectionStateChange(bluetoothGatt, i, i2);
            LogUtil.e(BleUtil.TAG, "onConnectionStateChange()");
            if (i == 0) {
                LogUtil.e(BleUtil.TAG, "GATT_SUCCESS" + i + "---newState=" + i2);
                if (i2 == 2) {
                    LogUtil.e(BleUtil.TAG, "连接成功");
                    bluetoothGatt.discoverServices();
                    BleUtil.this.bleConnectDevice = bluetoothGatt.getDevice();
                    BleUtil.this.mBmsInfo.isBleConnect = true;
                    return;
                }
                return;
            }
            LogUtil.e(BleUtil.TAG, "失败==" + i + "---newState=" + i2);
            EventBus.getDefault().post(new UpdateBtStateEventBean(1));
        }

        @Override // android.bluetooth.BluetoothGattCallback
        public void onServicesDiscovered(BluetoothGatt bluetoothGatt, int i) {
            super.onServicesDiscovered(bluetoothGatt, i);
            LogUtil.e(BleUtil.TAG, "onServicesDiscovered()---建立连接");
            BleUtil.this.initServiceAndCharacter();
            BluetoothGattCharacteristic characteristic = BleUtil.mBluetoothGatt.getService(BleUtil.this.notify_UUID_service).getCharacteristic(BleUtil.this.notify_UUID_chara);
            if (BleUtil.mBluetoothGatt.setCharacteristicNotification(characteristic, true)) {
                List<BluetoothGattDescriptor> descriptors = characteristic.getDescriptors();
                LogUtil.e(BleUtil.TAG, "descriptorList===" + descriptors.toString());
                if (descriptors != null && descriptors.size() > 0) {
                    for (BluetoothGattDescriptor bluetoothGattDescriptor : descriptors) {
                        bluetoothGattDescriptor.setValue(BluetoothGattDescriptor.ENABLE_NOTIFICATION_VALUE);
                        boolean zWriteDescriptor = BleUtil.mBluetoothGatt.writeDescriptor(bluetoothGattDescriptor);
                        LogUtil.e(BleUtil.TAG, "res===" + zWriteDescriptor);
                    }
                }
            }
            EventBus.getDefault().post(new UpdateBtStateEventBean(0));
            new Thread(new Runnable() { // from class: com.mtxny.ibms.bluetooth.BleUtil.2.1
                @Override // java.lang.Runnable
                public void run() {
                    BleUtil.this.gotoWebView(BleUtil.this.bleConnectDevice);
                }
            }).start();
        }

        @Override // android.bluetooth.BluetoothGattCallback
        public void onDescriptorRead(BluetoothGatt bluetoothGatt, BluetoothGattDescriptor bluetoothGattDescriptor, int i) {
            super.onDescriptorRead(bluetoothGatt, bluetoothGattDescriptor, i);
            LogUtil.e(BleUtil.TAG, "onDescriptorRead");
        }

        @Override // android.bluetooth.BluetoothGattCallback
        public void onDescriptorWrite(BluetoothGatt bluetoothGatt, BluetoothGattDescriptor bluetoothGattDescriptor, int i) {
            super.onDescriptorWrite(bluetoothGatt, bluetoothGattDescriptor, i);
            LogUtil.e(BleUtil.TAG, "onDescriptorWrite");
            if (Build.VERSION.SDK_INT >= 21) {
                bluetoothGatt.requestMtu(BleUtil.DEFAULT_MTU);
            }
        }

        @Override // android.bluetooth.BluetoothGattCallback
        public void onCharacteristicRead(BluetoothGatt bluetoothGatt, BluetoothGattCharacteristic bluetoothGattCharacteristic, int i) {
            super.onCharacteristicRead(bluetoothGatt, bluetoothGattCharacteristic, i);
        }

        @Override // android.bluetooth.BluetoothGattCallback
        public void onCharacteristicWrite(BluetoothGatt bluetoothGatt, BluetoothGattCharacteristic bluetoothGattCharacteristic, int i) {
            super.onCharacteristicWrite(bluetoothGatt, bluetoothGattCharacteristic, i);
            if (i == 0) {
                LogUtil.e(BleUtil.TAG, "chrom  数据写入成功");
                LogUtil.saveLogToFile("数据写入成功 ", false);
            } else if (i == 257) {
                LogUtil.e(BleUtil.TAG, "chrom  数据写入失败");
            } else if (i == 3) {
                LogUtil.e(BleUtil.TAG, "没有写入权限");
            }
        }

        @Override // android.bluetooth.BluetoothGattCallback
        public void onCharacteristicChanged(BluetoothGatt bluetoothGatt, BluetoothGattCharacteristic bluetoothGattCharacteristic) {
            super.onCharacteristicChanged(bluetoothGatt, bluetoothGattCharacteristic);
            String strByte2HexStr = StringUtil.byte2HexStr(bluetoothGattCharacteristic.getValue());
            LogUtil.e("bletest", "onCharacteristicChanged()" + strByte2HexStr);
            if (BleUtil.this.bleRecvString.contains(strByte2HexStr) && strByte2HexStr.length() > 10) {
                LogUtil.e(BleUtil.TAG, "===收到重复的数据  hex===" + strByte2HexStr);
            } else {
                BleUtil.access$984(BleUtil.this, strByte2HexStr);
            }
            if (BleUtil.this.bleRecvString.endsWith("5B454E445D")) {
                BleUtil bleUtil = BleUtil.this;
                bleUtil.bleRecvPackedStr = bleUtil.bleRecvString.substring(0, BleUtil.this.bleRecvString.length() - 10);
                BleUtil.this.bleRecvString = "";
                if (BleUtil.this.mListener == null || BleUtil.this.bleRecvPackedStr == null) {
                    return;
                }
                BleUtil.this.mListener.getMase(BleUtil.this.bleRecvPackedStr, BleUtil.this.sendMsg);
                BleUtil.this.bleRecvPackedStr = "";
            }
        }
    };

    public interface GetMase {
        void getMase(String str, String str2);
    }

    public void settingset(String str) {
    }

    static /* synthetic */ String access$984(BleUtil bleUtil, Object obj) {
        String str = bleUtil.bleRecvString + obj;
        bleUtil.bleRecvString = str;
        return str;
    }

    public static synchronized BleUtil getInstance(Context context) {
        BleUtil bleUtil;
        if (context == null) {
            throw new RuntimeException("mContext null");
        }
        bleUtil = new BleUtil(context);
        sInstance = bleUtil;
        return bleUtil;
    }

    public static BleUtil getInstance() {
        return sInstance;
    }

    public BleUtil(Context context) {
        this.mContext = context;
    }

    public void connect(BluetoothDevice bluetoothDevice, String str) {
        this.bleConnecting = true;
        this.bleConnectDevice = bluetoothDevice;
        this.name = str;
        if (Build.VERSION.SDK_INT >= 23) {
            mBluetoothGatt = bluetoothDevice.connectGatt(this.mContext, false, this.gattCallback, 2);
        } else {
            mBluetoothGatt = bluetoothDevice.connectGatt(this.mContext, false, this.gattCallback);
        }
        bleTimerStop();
    }

    public void startBleTimer() {
        TimerTask timerTask;
        if (this.bleReConnectTimer == null) {
            this.bleReConnectTimer = new Timer();
        }
        if (this.bleTimerTask == null) {
            this.bleTimerTask = new TimerTask() { // from class: com.mtxny.ibms.bluetooth.BleUtil.1
                @Override // java.util.TimerTask, java.lang.Runnable
                public void run() {
                    if (BleUtil.this.bleConnecting && BleUtil.mBluetoothGatt == null) {
                        if (Build.VERSION.SDK_INT >= 23) {
                            BluetoothGatt unused = BleUtil.mBluetoothGatt = BleUtil.this.bleConnectDevice.connectGatt(BleUtil.this.mContext, false, BleUtil.this.gattCallback, 2);
                        } else {
                            BluetoothGatt unused2 = BleUtil.mBluetoothGatt = BleUtil.this.bleConnectDevice.connectGatt(BleUtil.this.mContext, false, BleUtil.this.gattCallback);
                        }
                    }
                }
            };
        }
        Timer timer = this.bleReConnectTimer;
        if (timer == null || (timerTask = this.bleTimerTask) == null) {
            return;
        }
        timer.schedule(timerTask, 3000L);
    }

    public void bleTimerStop() {
        Timer timer = this.bleReConnectTimer;
        if (timer != null) {
            timer.cancel();
            this.bleReConnectTimer = null;
        }
        TimerTask timerTask = this.bleTimerTask;
        if (timerTask != null) {
            timerTask.cancel();
            this.bleTimerTask = null;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void initServiceAndCharacter() {
        Iterator<BluetoothGattService> it = mBluetoothGatt.getServices().iterator();
        while (it.hasNext()) {
            for (BluetoothGattCharacteristic bluetoothGattCharacteristic : it.next().getCharacteristics()) {
                int properties = bluetoothGattCharacteristic.getProperties();
                LogUtil.e(TAG, "----initServiceAndCharacter---" + bluetoothGattCharacteristic.getService().getUuid().toString());
                if (bluetoothGattCharacteristic.getService().getUuid().toString().equals("0000fa00-0000-1000-8000-00805f9b34fb") || bluetoothGattCharacteristic.getService().getUuid().toString().equals("0000180f-0000-1000-8000-00805f9b34fb")) {
                    if ((properties & 2) > 0) {
                        this.read_UUID_chara = bluetoothGattCharacteristic.getUuid();
                        this.read_UUID_service = bluetoothGattCharacteristic.getService().getUuid();
                        LogUtil.e(TAG, "read_chara=" + this.read_UUID_chara + "----read_service=" + this.read_UUID_service);
                    }
                    if ((properties & 8) > 0) {
                        this.write_UUID_chara = bluetoothGattCharacteristic.getUuid();
                        this.write_UUID_service = bluetoothGattCharacteristic.getService().getUuid();
                        LogUtil.e(TAG, "write_chara=" + this.write_UUID_chara + "----write_service=" + this.write_UUID_service);
                    }
                    if ((properties & 4) > 0) {
                        this.write_UUID_chara = bluetoothGattCharacteristic.getUuid();
                        this.write_UUID_service = bluetoothGattCharacteristic.getService().getUuid();
                        LogUtil.e(TAG, "write_chara=" + this.write_UUID_chara + "----write_service=" + this.write_UUID_service);
                    }
                    if ((properties & 16) > 0) {
                        this.notify_UUID_chara = bluetoothGattCharacteristic.getUuid();
                        this.notify_UUID_service = bluetoothGattCharacteristic.getService().getUuid();
                        LogUtil.e(TAG, "notify_chara=" + this.notify_UUID_chara + "----notify_service=" + this.notify_UUID_service);
                        return;
                    }
                    if ((properties & 32) > 0) {
                        this.indicate_UUID_chara = bluetoothGattCharacteristic.getUuid();
                        this.indicate_UUID_service = bluetoothGattCharacteristic.getService().getUuid();
                        LogUtil.e(TAG, "indicate_chara=" + this.indicate_UUID_chara + "----indicate_service=" + this.indicate_UUID_service);
                    }
                }
            }
        }
    }

    public void readData() {
        BluetoothGattCharacteristic characteristic = mBluetoothGatt.getService(this.read_UUID_service).getCharacteristic(this.read_UUID_chara);
        LogUtil.e(TAG, "readData");
        mBluetoothGatt.readCharacteristic(characteristic);
    }

    public void sendMsg(String str) {
        int length;
        byte[] bArr;
        BluetoothGatt bluetoothGatt = mBluetoothGatt;
        if (bluetoothGatt == null) {
            Looper.prepare();
            ToastUtil.showMsg(this.mContext, "蓝牙连接已断开");
            Looper.loop();
            return;
        }
        BluetoothGattService service = bluetoothGatt.getService(this.write_UUID_service);
        if (service == null) {
            Looper.prepare();
            ToastUtil.showMsg(this.mContext, "蓝牙连接已断开");
            Looper.loop();
            return;
        }
        BluetoothGattCharacteristic characteristic = service.getCharacteristic(this.write_UUID_chara);
        byte[] bytes = str.getBytes();
        LogUtil.e(TAG, "chrom   sendMsg=" + str);
        this.sendMsg = str;
        int i = DEFAULT_MTU + (-3);
        if (bytes.length > i) {
            LogUtil.e(TAG, "writeData: length=" + bytes.length);
            if (bytes.length % i != 0) {
                length = (bytes.length / i) + 1;
            } else {
                length = bytes.length / i;
            }
            for (int i2 = 0; i2 < length; i2++) {
                if (i2 == length - 1) {
                    int i3 = i2 * i;
                    bArr = new byte[bytes.length - i3];
                    System.arraycopy(bytes, i3, bArr, 0, bytes.length - i3);
                } else {
                    bArr = new byte[i];
                    System.arraycopy(bytes, i2 * i, bArr, 0, i);
                }
                characteristic.setValue(bArr);
                mBluetoothGatt.writeCharacteristic(characteristic);
            }
            return;
        }
        characteristic.setValue(bytes);
        mBluetoothGatt.writeCharacteristic(characteristic);
    }

    public void bleDestory() {
        this.bleConnecting = false;
        this.bleConnectDevice = null;
        bleTimerStop();
        BluetoothGatt bluetoothGatt = mBluetoothGatt;
        if (bluetoothGatt != null) {
            bluetoothGatt.disconnect();
            new Handler().postDelayed(new Runnable() { // from class: com.mtxny.ibms.bluetooth.BleUtil.3
                @Override // java.lang.Runnable
                public void run() {
                    if (BleUtil.mBluetoothGatt != null) {
                        LogUtil.e("bletest", "---bleDestory---" + BleUtil.mBluetoothGatt.getDevice().getName());
                        BleUtil.mBluetoothGatt.close();
                        BluetoothGatt unused = BleUtil.mBluetoothGatt = null;
                    }
                }
            }, 100L);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void gotoWebView(BluetoothDevice bluetoothDevice) {
        Intent intent = new Intent(this.mContext, (Class<?>) Web.class);
        intent.setFlags(536870912);
        intent.putExtra("title", this.name);
        if (this.write_UUID_chara.toString().equals("00002a18-0000-1000-8000-00805f9b34fb")) {
            LogUtil.e("bletest", "-----showActiveBms-----");
            intent.putExtra("url", "https://app.mtbms.com:883/front/battery_h5_android/dist/index.html#/BMSWrapper?isBlueTooth=true&showActiveBms=true");
        } else {
            intent.putExtra("url", "https://app.mtbms.com:883/front/battery_h5_android/dist/index.html#/BMSWrapper?isBlueTooth=true");
        }
        intent.putExtra("righttitle", this.mContext.getString(R.string.bluetooth));
        intent.putExtra("bleFlag", true);
        this.mContext.startActivity(intent);
    }

    public void stateread() {
        LogUtil.e(TAG, "stateread");
        sendMsg("stateread");
    }

    public void settingread() {
        LogUtil.e(TAG, "settingread");
        sendMsg("settingread");
    }

    public void settingsetonekeyHard(String str) {
        Map mapGsonToMaps = GsonUtil.GsonToMaps(str);
        String str2 = "";
        for (String str3 : mapGsonToMaps.keySet()) {
            int i = 0;
            try {
                i = Integer.parseInt((String) mapGsonToMaps.get(str3), 10);
            } catch (Exception e) {
                e.printStackTrace();
            }
            short s = (short) Integer.parseInt((String) mapGsonToMaps.get(str3));
            String str4 = s < 0 ? "" + Integer.toHexString(s).substring(4) : "" + StringUtil.numToHex16(i);
            if (str3.equals("chPtVolt")) {
                str2 = str2 + "000102" + str4;
            } else if (str3.equals("dChPtVolt")) {
                str2 = str2 + "000202" + str4;
            } else if (str3.equals("chReVolt")) {
                str2 = str2 + "000502" + str4;
            } else if (str3.equals("dChReVolt")) {
                str2 = str2 + "000602" + str4;
            } else if (str3.equals("chSwith")) {
                str2 = str2 + "001101" + StringUtil.numToHex8(i);
            } else if (str3.equals("dChSwith")) {
                str2 = str2 + "001201" + StringUtil.numToHex8(i);
            } else if (str3.equals("surSocWarn")) {
                str2 = str2 + "001601" + StringUtil.numToHex8(i);
            } else if (str3.equals("batNum")) {
                str2 = str2 + "001701" + StringUtil.numToHex8(i);
            } else if (str3.equals("mosOvTmp")) {
                str2 = str2 + "000C02" + str4;
            } else if (str3.equals("batOvTmp")) {
                str2 = str2 + "000E02" + str4;
            } else if (str3.equals("batReTmp")) {
                str2 = str2 + "000F02" + str4;
            } else if (str3.equals("mosReTmp")) {
                str2 = str2 + "001802" + str4;
            } else if (str3.equals("lowPtTmp")) {
                str2 = str2 + "001902" + str4;
            } else if (str3.equals("lowReTmp")) {
                str2 = str2 + "002002" + str4;
            }
        }
        sendMsg("settingset" + str2);
    }

    public void settingsetonekey(String str) {
        int i;
        Map mapGsonToMaps = GsonUtil.GsonToMaps(str);
        String str2 = "";
        for (String str3 : mapGsonToMaps.keySet()) {
            int i2 = 0;
            try {
                i = Integer.parseInt((String) mapGsonToMaps.get(str3), 10);
            } catch (Exception e) {
                e.printStackTrace();
                i = 0;
            }
            if (str3.equals("batType")) {
                str2 = str2 + "000101" + StringUtil.numToHex8(i);
            } else if (str3.equals("batNum")) {
                str2 = str2 + "000201" + StringUtil.numToHex8(i);
            } else if (str3.equals("sChPtVolt")) {
                str2 = str2 + "000302" + StringUtil.numToHex16(i);
            } else if (str3.equals("sChReVolt")) {
                str2 = str2 + "000402" + StringUtil.numToHex16(i);
            } else if (str3.equals("sDchPtVolt")) {
                str2 = str2 + "000502" + StringUtil.numToHex16(i);
            } else if (str3.equals("sDchReVolt")) {
                str2 = str2 + "000602" + StringUtil.numToHex16(i);
            } else if (str3.equals("sDifVoltPt")) {
                str2 = str2 + "000702" + StringUtil.numToHex16(i);
            } else if (str3.equals("chPtVolt")) {
                str2 = str2 + "000802" + StringUtil.numToHex16(i);
            } else if (str3.equals("chReVolt")) {
                str2 = str2 + "000902" + StringUtil.numToHex16(i);
            } else if (str3.equals("dChPtVolt")) {
                str2 = str2 + "000A02" + StringUtil.numToHex16(i);
            } else if (str3.equals("dChReVolt")) {
                str2 = str2 + "000B02" + StringUtil.numToHex16(i);
            } else if (str3.equals("secChPtVolt")) {
                str2 = str2 + "000C02" + StringUtil.numToHex16(i);
            } else if (str3.equals("secDchPtVolt")) {
                str2 = str2 + "000D02" + StringUtil.numToHex16(i);
            } else if (str3.equals("standCapSet")) {
                str2 = str2 + "001104" + StringUtil.numToHex32(i);
            } else if (str3.equals("standCur")) {
                str2 = str2 + "001202" + StringUtil.numToHex16(i);
            } else if (str3.equals("blanceSwith")) {
                str2 = str2 + "001301" + StringUtil.numToHex8(i);
            } else if (str3.equals("blanceVolt")) {
                str2 = str2 + "001402" + StringUtil.numToHex16(i);
            } else if (str3.equals("blanceCur")) {
                str2 = str2 + "001502" + StringUtil.numToHex16(i);
            } else if (str3.equals("chSwith")) {
                str2 = str2 + "001601" + StringUtil.numToHex8(i);
            } else if (str3.equals("dChSwith")) {
                str2 = str2 + "001701" + StringUtil.numToHex8(i);
            } else if (str3.equals("surSocWarn")) {
                str2 = str2 + "001801" + StringUtil.numToHex8(i);
            } else if (str3.equals("chPtArray")) {
                String[] strArrSplit = ((String) mapGsonToMaps.get(str3)).split(Constants.ACCEPT_TIME_SEPARATOR_SP);
                String str4 = "";
                while (i2 < strArrSplit.length) {
                    str4 = str4 + StringUtil.numToHex16(Integer.parseInt(strArrSplit[i2]));
                    i2++;
                }
                str2 = str2 + "000E12" + str4;
            } else if (str3.equals("dChPtArray")) {
                String[] strArrSplit2 = ((String) mapGsonToMaps.get(str3)).split(Constants.ACCEPT_TIME_SEPARATOR_SP);
                String str5 = "";
                while (i2 < strArrSplit2.length) {
                    str5 = str5 + StringUtil.numToHex16(Integer.parseInt(strArrSplit2[i2]));
                    i2++;
                }
                str2 = str2 + "000F12" + str5;
            } else if (str3.equals("tempArray")) {
                String[] strArrSplit3 = ((String) mapGsonToMaps.get(str3)).split(Constants.ACCEPT_TIME_SEPARATOR_SP);
                String str6 = "";
                while (i2 < strArrSplit3.length) {
                    short s = (short) Integer.parseInt(strArrSplit3[i2]);
                    str6 = s < 0 ? str6 + Integer.toHexString(s).substring(4) : str6 + StringUtil.numToHex16(s);
                    i2++;
                }
                str2 = str2 + "001028" + str6;
            }
        }
        sendMsg("settingset" + str2);
    }

    public void settingsetonekeyExt(String str) {
        sendMsg("settingset" + ((String) GsonUtil.GsonToMaps(str).get("blevalue")));
    }

    public void sendBleCmd(String str) {
        String str2 = (String) GsonUtil.GsonToMaps(str).get("blevalue");
        LogUtil.e("bletest", "-----heattest msg===" + str2);
        sendMsg(str2);
    }

    public void settingtextcmd(String str) {
        String str2 = (String) GsonUtil.GsonToMaps(str).get("blevalue");
        LogUtil.e("bletest", "-----msg===" + str2);
        if (str2.indexOf("setapn:") == 0) {
            sendMsg("setapn" + str2.substring(7));
        }
        if (str2.equals("activebms")) {
            sendMsg("PIN_08=5");
        }
        if (str2.indexOf("textcmd") == 0) {
            sendMsg(str2);
        }
    }

    public void locate() {
        sendMsg("locate" + PreferenceUtil.getString(SPKeyGlobal.KEY_USER_ACCOUNT, ""));
    }

    public void restart() {
        sendMsg("restart");
    }

    public void reset() {
        sendMsg("reset");
    }

    public void forceDis() {
        sendMsg("FORCEDIS");
    }

    public void forceHeat() {
        LogUtil.e("bletest", "-----heattest forceHeat");
        sendMsg("FORCEHEAT");
    }

    public void mreboot() {
        sendMsg("mreboot");
    }

    public void shutdownSleep() {
        sendMsg("textcmd###MDESETMCUCMD###[BMS|ENTRY|SLEEP,ON]#");
    }

    public void setListener(GetMase getMase) {
        this.mListener = getMase;
    }

    public static class BaseResp {
        private String commandId;
        private String commandNameId;
        List<ItemCommand> commands;

        public List<ItemCommand> getCommands() {
            return this.commands;
        }

        public void setCommands(List<ItemCommand> list) {
            this.commands = list;
        }

        public String getCommandId() {
            return this.commandId;
        }

        public void setCommandId(String str) {
            this.commandId = str;
        }

        public void setCommandNameId(String str) {
            this.commandNameId = str;
        }

        public String getCommandNameId() {
            return this.commandNameId;
        }
    }

    public static class ItemCommand {
        private String command;
        private String content;
        private String contentDesc;
        private String length;
        private String name;

        public String getName() {
            return this.name;
        }

        public void setName(String str) {
            this.name = str;
        }

        public String getContentDesc() {
            return this.contentDesc;
        }

        public void setContentDesc(String str) {
            this.contentDesc = str;
        }

        public int getTotalLength() {
            return this.command.length() + this.length.length() + this.content.length();
        }

        public String getCommand() {
            return this.command;
        }

        public void setCommand(String str) {
            this.command = str;
        }

        public String getLength() {
            return this.length;
        }

        public void setLength(String str) {
            this.length = str;
        }

        public String getContent() {
            return this.content;
        }

        public void setContent(String str) {
            this.content = str;
        }
    }

    public static BaseResp parseStr(String str) {
        BaseResp baseResp = new BaseResp();
        baseResp.setCommandId(str.substring(0, 2).toLowerCase());
        LogUtil.d("parseStr", "command===" + str);
        if (baseResp.getCommandId().toUpperCase().equals("D1") || baseResp.getCommandId().toUpperCase().equals("E1")) {
            baseResp.setCommandNameId("状态数据");
        } else if (baseResp.getCommandId().toUpperCase().equals("D2") || baseResp.getCommandId().toUpperCase().equals("E2")) {
            baseResp.setCommandNameId("设置数据");
        }
        try {
            baseResp.setCommands(getCommand(0, str.substring(2), new ArrayList(), baseResp.getCommandId()));
            return baseResp;
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    public static ItemCommand parseItem(ItemCommand itemCommand, String str) {
        if (str.toLowerCase().equals("d1")) {
            parseStatus(itemCommand);
        } else if (str.toLowerCase().equals("d2")) {
            parseSetting(itemCommand);
        } else if (str.toLowerCase().equals("e1")) {
            parseSoftStatus(itemCommand);
        } else if (str.toLowerCase().equals("e2")) {
            parseSoftSetting(itemCommand);
        }
        return itemCommand;
    }

    private static ItemCommand getCommandItem(int i, String str, String str2) throws Exception {
        String strSubstring = str.substring(i);
        String strSubstring2 = strSubstring.substring(0, 4);
        String strSubstring3 = strSubstring.substring(4, 6);
        String strSubstring4 = strSubstring.substring(6, (Integer.parseInt(strSubstring3, 16) * 2) + 6);
        ItemCommand itemCommand = new ItemCommand();
        itemCommand.setCommand(strSubstring2);
        itemCommand.setLength(strSubstring3);
        itemCommand.setContent(strSubstring4);
        return parseItem(itemCommand, str2);
    }

    private static List<ItemCommand> getCommand(int i, String str, List<ItemCommand> list, String str2) throws Exception {
        list.add(getCommandItem(i, str, str2));
        int totalLength = 0;
        for (int i2 = 0; i2 < list.size(); i2++) {
            totalLength += list.get(i2).getTotalLength();
        }
        return totalLength < str.length() ? getCommand(totalLength, str, list, str2) : list;
    }

    private static void parseStatus(ItemCommand itemCommand) {
        int i;
        String content = itemCommand.getContent();
        String upperCase = itemCommand.getCommand().toUpperCase();
        boolean zEquals = false;
        try {
            i = Integer.parseInt(content, 16);
        } catch (Exception e) {
            e.printStackTrace();
            i = 0;
        }
        if (upperCase.equals("00AA")) {
            itemCommand.setContentDesc(i + "");
            return;
        }
        if (upperCase.equals("0001")) {
            itemCommand.setContentDesc(i + "");
            return;
        }
        if (upperCase.equals("000E") || upperCase.equals("000F") || upperCase.equals("0003")) {
            try {
                String[] realVal = toRealVal(content);
                i = Integer.parseInt(realVal[1], 2);
                zEquals = realVal[0].equals("1");
            } catch (Exception e2) {
                e2.printStackTrace();
            }
            if (zEquals) {
                i = -i;
            }
            itemCommand.setContentDesc(new BigDecimal(i + "").multiply(new BigDecimal("0.01")).floatValue() + "");
            return;
        }
        if (upperCase.equals("0009") || upperCase.equals("000A")) {
            if (i == 0) {
                i = 3;
            }
            itemCommand.setContentDesc(i + "");
            return;
        }
        if (upperCase.equals("000B")) {
            itemCommand.setContentDesc(i + "");
            return;
        }
        if (upperCase.equals("000D")) {
            itemCommand.setContentDesc(i + "");
            return;
        }
        if (upperCase.equals("0011") || upperCase.equals("0037") || upperCase.equals("003A")) {
            byte[] bArrHexToByteArray = ByteHexUtil.hexToByteArray(content);
            StringBuilder sb = new StringBuilder();
            for (byte b : bArrHexToByteArray) {
                sb.append((char) b);
            }
            itemCommand.setContentDesc(sb.toString());
            return;
        }
        if (upperCase.equals("0012")) {
            itemCommand.setContentDesc(i + "");
            return;
        }
        if (upperCase.equals("0013")) {
            itemCommand.setContentDesc((i + 1) + "");
            return;
        }
        if (upperCase.equals("FF00")) {
            itemCommand.setContentDesc(i + "");
        }
    }

    private static String[] toRealVal(String str) {
        String binaryString = Integer.toBinaryString(Integer.parseInt(str, 16));
        int length = (str.length() * 4) - binaryString.length();
        for (int i = 0; i < length; i++) {
            binaryString = MessageService.MSG_DB_READY_REPORT + binaryString;
        }
        return new String[]{binaryString.substring(0, 1), binaryString.substring(1)};
    }

    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    private static void parseSetting(ItemCommand itemCommand) {
        int i;
        String content = itemCommand.getContent();
        String upperCase = itemCommand.getCommand().toUpperCase();
        boolean zEquals = false;
        try {
            i = Integer.parseInt(content, 16);
        } catch (Exception e) {
            e.printStackTrace();
            i = 0;
        }
        String str = null;
        byte b = -1;
        switch (upperCase.hashCode()) {
            case 1477633:
                if (upperCase.equals("0001")) {
                    b = 0;
                }
                break;
            case 1477634:
                if (upperCase.equals("0002")) {
                    b = 1;
                }
                break;
            case 1477637:
                if (upperCase.equals("0005")) {
                    b = 2;
                }
                break;
            case 1477638:
                if (upperCase.equals("0006")) {
                    b = 3;
                }
                break;
            case 1477651:
                if (upperCase.equals("000C")) {
                    b = 4;
                }
                break;
            case 1477653:
                if (upperCase.equals("000E")) {
                    b = 5;
                }
                break;
            case 1477654:
                if (upperCase.equals("000F")) {
                    b = 6;
                }
                break;
            case 1477664:
                if (upperCase.equals("0011")) {
                    b = 10;
                }
                break;
            case 1477665:
                if (upperCase.equals("0012")) {
                    b = 11;
                }
                break;
            case 1477669:
                if (upperCase.equals("0016")) {
                    b = 12;
                }
                break;
            case 1477670:
                if (upperCase.equals("0017")) {
                    b = bz.k;
                }
                break;
            case 1477671:
                if (upperCase.equals("0018")) {
                    b = 7;
                }
                break;
            case 1477672:
                if (upperCase.equals("0019")) {
                    b = 8;
                }
                break;
            case 1477694:
                if (upperCase.equals("0020")) {
                    b = 9;
                }
                break;
            case 2154176:
                if (upperCase.equals("FF00")) {
                    b = bz.l;
                }
                break;
        }
        switch (b) {
            case 0:
            case 1:
            case 2:
            case 3:
            case 4:
            case 5:
            case 6:
            case 7:
            case 8:
            case 9:
                try {
                    String[] realVal = toRealVal(content);
                    i = Integer.parseInt(realVal[1], 2);
                    zEquals = realVal[0].equals("1");
                } catch (Exception e2) {
                    e2.printStackTrace();
                }
                if (zEquals) {
                    i = -i;
                }
                str = new BigDecimal(i + "").multiply(new BigDecimal("0.01")).floatValue() + "";
                break;
            case 10:
            case 11:
                if (i == 0) {
                    i = 2;
                }
                str = i + "";
                break;
            case 12:
            case 13:
            case 14:
                str = i + "";
                break;
        }
        itemCommand.setContentDesc(str);
    }

    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    private static void parseSoftStatus(ItemCommand itemCommand) {
        int i;
        String content = itemCommand.getContent();
        String upperCase = itemCommand.getCommand().toUpperCase();
        try {
            i = Integer.parseInt(content, 16);
        } catch (Exception e) {
            e.printStackTrace();
            i = 0;
        }
        byte b = -1;
        int iHashCode = upperCase.hashCode();
        if (iHashCode != 1477742) {
            if (iHashCode != 1478176) {
                if (iHashCode != 1508384) {
                    switch (iHashCode) {
                        case 1477633:
                            if (upperCase.equals("0001")) {
                                b = 4;
                            }
                            break;
                        case 1477634:
                            if (upperCase.equals("0002")) {
                                b = 5;
                            }
                            break;
                        case 1477635:
                            if (upperCase.equals("0003")) {
                                b = 6;
                            }
                            break;
                        case 1477636:
                            if (upperCase.equals("0004")) {
                                b = 21;
                            }
                            break;
                        case 1477637:
                            if (upperCase.equals("0005")) {
                                b = 22;
                            }
                            break;
                        case 1477638:
                            if (upperCase.equals("0006")) {
                                b = 23;
                            }
                            break;
                        case 1477639:
                            if (upperCase.equals("0007")) {
                                b = 24;
                            }
                            break;
                        case 1477640:
                            if (upperCase.equals("0008")) {
                                b = 25;
                            }
                            break;
                        case 1477641:
                            if (upperCase.equals("0009")) {
                                b = 26;
                            }
                            break;
                        default:
                            switch (iHashCode) {
                                case 1477649:
                                    if (upperCase.equals("000A")) {
                                        b = 27;
                                    }
                                    break;
                                case 1477650:
                                    if (upperCase.equals("000B")) {
                                        b = 28;
                                    }
                                    break;
                                case 1477651:
                                    if (upperCase.equals("000C")) {
                                        b = 29;
                                    }
                                    break;
                                case 1477652:
                                    if (upperCase.equals("000D")) {
                                        b = 30;
                                    }
                                    break;
                                case 1477653:
                                    if (upperCase.equals("000E")) {
                                        b = 31;
                                    }
                                    break;
                                case 1477654:
                                    if (upperCase.equals("000F")) {
                                        b = 32;
                                    }
                                    break;
                                default:
                                    switch (iHashCode) {
                                        case 1477663:
                                            if (upperCase.equals("0010")) {
                                                b = 33;
                                            }
                                            break;
                                        case 1477664:
                                            if (upperCase.equals("0011")) {
                                                b = 34;
                                            }
                                            break;
                                        case 1477665:
                                            if (upperCase.equals("0012")) {
                                                b = 35;
                                            }
                                            break;
                                        case 1477666:
                                            if (upperCase.equals("0013")) {
                                                b = 36;
                                            }
                                            break;
                                        case 1477667:
                                            if (upperCase.equals("0014")) {
                                                b = 37;
                                            }
                                            break;
                                        case 1477668:
                                            if (upperCase.equals("0015")) {
                                                b = 38;
                                            }
                                            break;
                                        case 1477669:
                                            if (upperCase.equals("0016")) {
                                                b = 39;
                                            }
                                            break;
                                        case 1477670:
                                            if (upperCase.equals("0017")) {
                                                b = 40;
                                            }
                                            break;
                                        case 1477671:
                                            if (upperCase.equals("0018")) {
                                                b = 41;
                                            }
                                            break;
                                        case 1477672:
                                            if (upperCase.equals("0019")) {
                                                b = 55;
                                            }
                                            break;
                                        default:
                                            switch (iHashCode) {
                                                case 1477680:
                                                    if (upperCase.equals("001A")) {
                                                        b = 42;
                                                    }
                                                    break;
                                                case 1477681:
                                                    if (upperCase.equals("001B")) {
                                                        b = 50;
                                                    }
                                                    break;
                                                case 1477682:
                                                    if (upperCase.equals("001C")) {
                                                        b = 51;
                                                    }
                                                    break;
                                                case 1477683:
                                                    if (upperCase.equals("001D")) {
                                                        b = 52;
                                                    }
                                                    break;
                                                case 1477684:
                                                    if (upperCase.equals("001E")) {
                                                        b = 53;
                                                    }
                                                    break;
                                                case 1477685:
                                                    if (upperCase.equals("001F")) {
                                                        b = 54;
                                                    }
                                                    break;
                                                default:
                                                    switch (iHashCode) {
                                                        case 1477694:
                                                            if (upperCase.equals("0020")) {
                                                                b = 43;
                                                            }
                                                            break;
                                                        case 1477695:
                                                            if (upperCase.equals("0021")) {
                                                                b = 44;
                                                            }
                                                            break;
                                                        case 1477696:
                                                            if (upperCase.equals("0022")) {
                                                                b = 45;
                                                            }
                                                            break;
                                                        case 1477697:
                                                            if (upperCase.equals("0023")) {
                                                                b = 46;
                                                            }
                                                            break;
                                                        case 1477698:
                                                            if (upperCase.equals("0024")) {
                                                                b = 47;
                                                            }
                                                            break;
                                                        case 1477699:
                                                            if (upperCase.equals("0025")) {
                                                                b = 48;
                                                            }
                                                            break;
                                                        case 1477700:
                                                            if (upperCase.equals("0026")) {
                                                                b = 49;
                                                            }
                                                            break;
                                                        case 1477701:
                                                            if (upperCase.equals("0027")) {
                                                                b = bz.n;
                                                            }
                                                            break;
                                                        case 1477702:
                                                            if (upperCase.equals("0028")) {
                                                                b = 17;
                                                            }
                                                            break;
                                                        default:
                                                            switch (iHashCode) {
                                                                case 1477726:
                                                                    if (upperCase.equals("0031")) {
                                                                        b = 10;
                                                                    }
                                                                    break;
                                                                case 1477727:
                                                                    if (upperCase.equals("0032")) {
                                                                        b = 11;
                                                                    }
                                                                    break;
                                                                case 1477728:
                                                                    if (upperCase.equals("0033")) {
                                                                        b = 1;
                                                                    }
                                                                    break;
                                                                case 1477729:
                                                                    if (upperCase.equals("0034")) {
                                                                        b = 2;
                                                                    }
                                                                    break;
                                                                case 1477730:
                                                                    if (upperCase.equals("0035")) {
                                                                        b = 3;
                                                                    }
                                                                    break;
                                                                case 1477731:
                                                                    if (upperCase.equals("0036")) {
                                                                        b = 18;
                                                                    }
                                                                    break;
                                                                case 1477732:
                                                                    if (upperCase.equals("0037")) {
                                                                        b = 12;
                                                                    }
                                                                    break;
                                                                case 1477733:
                                                                    if (upperCase.equals("0038")) {
                                                                        b = bz.k;
                                                                    }
                                                                    break;
                                                                case 1477734:
                                                                    if (upperCase.equals("0039")) {
                                                                        b = bz.l;
                                                                    }
                                                                    break;
                                                                default:
                                                                    switch (iHashCode) {
                                                                        case 1477818:
                                                                            if (upperCase.equals("0060")) {
                                                                                b = 7;
                                                                            }
                                                                            break;
                                                                        case 1477819:
                                                                            if (upperCase.equals("0061")) {
                                                                                b = 19;
                                                                            }
                                                                            break;
                                                                        case 1477820:
                                                                            if (upperCase.equals("0062")) {
                                                                                b = 9;
                                                                            }
                                                                            break;
                                                                        case 1477821:
                                                                            if (upperCase.equals("0063")) {
                                                                                b = 8;
                                                                            }
                                                                            break;
                                                                    }
                                                                    break;
                                                            }
                                                            break;
                                                    }
                                                    break;
                                            }
                                            break;
                                    }
                                    break;
                            }
                            break;
                    }
                } else if (upperCase.equals("1100")) {
                    b = 0;
                }
            } else if (upperCase.equals("00AA")) {
                b = 20;
            }
        } else if (upperCase.equals("003A")) {
            b = bz.m;
        }
        switch (b) {
            case 0:
            case 1:
            case 2:
            case 3:
            case 4:
            case 5:
            case 6:
            case 7:
            case 8:
            case 9:
                itemCommand.setContentDesc(i + "");
                break;
            case 10:
            case 11:
            case 12:
            case 13:
            case 14:
            case 15:
            case 16:
            case 17:
                byte[] bArrHexToByteArray = ByteHexUtil.hexToByteArray(content);
                StringBuilder sb = new StringBuilder();
                for (byte b2 : bArrHexToByteArray) {
                    if (b2 != 0 || !upperCase.equals("0031")) {
                        sb.append((char) b2);
                    } else if (!content.equals("0000000000000000000000000000000000000000") && upperCase.equals("0032")) {
                        itemCommand.setContentDesc(MessageService.MSG_DB_READY_REPORT);
                    } else {
                        itemCommand.setContentDesc(sb.toString());
                    }
                    break;
                }
                if (!content.equals("0000000000000000000000000000000000000000")) {
                }
                itemCommand.setContentDesc(sb.toString());
                break;
            case 18:
            case 19:
                byte[] bArrHexStringToByte = StringUtil.hexStringToByte(content);
                String strSubstring = "";
                for (int i2 = 0; i2 < content.length() / 2; i2++) {
                    strSubstring = strSubstring + ((int) bArrHexStringToByte[i2]) + Constants.ACCEPT_TIME_SEPARATOR_SP;
                }
                if (strSubstring != "") {
                    strSubstring = strSubstring.substring(0, strSubstring.length() - 1);
                }
                itemCommand.setContentDesc(strSubstring);
                break;
            case 20:
                itemCommand.setContentDesc(i + "");
                break;
            case 21:
                List<String> strList = StringUtil.getStrList(content, 4, content.length() / 4);
                String strSubstring2 = "";
                for (int i3 = 0; i3 < strList.size(); i3++) {
                    strSubstring2 = strSubstring2 + strList.get(i3) + Constants.ACCEPT_TIME_SEPARATOR_SP;
                }
                if (strSubstring2 != "") {
                    strSubstring2 = strSubstring2.substring(0, strSubstring2.length() - 1);
                }
                itemCommand.setContentDesc(strSubstring2);
                break;
            case 22:
            case 23:
            case 24:
            case 25:
            case 26:
            case 27:
            case 28:
            case 29:
            case 30:
            case 31:
            case 32:
            case 33:
            case 34:
            case 35:
            case 36:
            case 37:
            case 38:
            case 39:
            case 40:
            case 41:
            case 42:
            case 43:
            case 44:
            case 45:
            case 46:
            case 47:
            case 48:
            case 49:
                itemCommand.setContentDesc(content + "");
                break;
            case 50:
            case 51:
            case 52:
            case 53:
            case 54:
                short s = (short) Integer.parseInt(content, 16);
                if (s != -27300) {
                    itemCommand.setContentDesc(new BigDecimal(((int) s) + "").multiply(new BigDecimal("0.01")).floatValue() + "");
                } else {
                    itemCommand.setContentDesc(((int) ((short) (s / 100))) + "");
                }
                break;
            case 55:
                String fullBinaryString = StringUtil.toFullBinaryString(i);
                List<String> strList2 = StringUtil.getStrList(fullBinaryString, 1, fullBinaryString.length());
                String strSubstring3 = "";
                for (int i4 = 0; i4 < strList2.size(); i4++) {
                    strSubstring3 = strSubstring3 + strList2.get(i4) + Constants.ACCEPT_TIME_SEPARATOR_SP;
                }
                if (strSubstring3 != "") {
                    strSubstring3 = strSubstring3.substring(0, strSubstring3.length() - 1);
                }
                itemCommand.setContentDesc(strSubstring3);
                break;
        }
    }

    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    private static void parseSoftSetting(ItemCommand itemCommand) {
        int i;
        String content = itemCommand.getContent();
        String upperCase = itemCommand.getCommand().toUpperCase();
        try {
            i = Integer.parseInt(content, 16);
        } catch (Exception e) {
            e.printStackTrace();
            i = 0;
        }
        byte b = -1;
        int iHashCode = upperCase.hashCode();
        if (iHashCode != 1508384) {
            switch (iHashCode) {
                case 1477633:
                    if (upperCase.equals("0001")) {
                        b = 1;
                    }
                    break;
                case 1477634:
                    if (upperCase.equals("0002")) {
                        b = 2;
                    }
                    break;
                case 1477635:
                    if (upperCase.equals("0003")) {
                        b = 7;
                    }
                    break;
                case 1477636:
                    if (upperCase.equals("0004")) {
                        b = 8;
                    }
                    break;
                case 1477637:
                    if (upperCase.equals("0005")) {
                        b = 9;
                    }
                    break;
                case 1477638:
                    if (upperCase.equals("0006")) {
                        b = 10;
                    }
                    break;
                case 1477639:
                    if (upperCase.equals("0007")) {
                        b = 11;
                    }
                    break;
                case 1477640:
                    if (upperCase.equals("0008")) {
                        b = 12;
                    }
                    break;
                case 1477641:
                    if (upperCase.equals("0009")) {
                        b = bz.k;
                    }
                    break;
                default:
                    switch (iHashCode) {
                        case 1477649:
                            if (upperCase.equals("000A")) {
                                b = bz.l;
                            }
                            break;
                        case 1477650:
                            if (upperCase.equals("000B")) {
                                b = bz.m;
                            }
                            break;
                        case 1477651:
                            if (upperCase.equals("000C")) {
                                b = bz.n;
                            }
                            break;
                        case 1477652:
                            if (upperCase.equals("000D")) {
                                b = 17;
                            }
                            break;
                        case 1477653:
                            if (upperCase.equals("000E")) {
                                b = 22;
                            }
                            break;
                        case 1477654:
                            if (upperCase.equals("000F")) {
                                b = 23;
                            }
                            break;
                        default:
                            switch (iHashCode) {
                                case 1477663:
                                    if (upperCase.equals("0010")) {
                                        b = 24;
                                    }
                                    break;
                                case 1477664:
                                    if (upperCase.equals("0011")) {
                                        b = 18;
                                    }
                                    break;
                                case 1477665:
                                    if (upperCase.equals("0012")) {
                                        b = 19;
                                    }
                                    break;
                                case 1477666:
                                    if (upperCase.equals("0013")) {
                                        b = 3;
                                    }
                                    break;
                                case 1477667:
                                    if (upperCase.equals("0014")) {
                                        b = 20;
                                    }
                                    break;
                                case 1477668:
                                    if (upperCase.equals("0015")) {
                                        b = 21;
                                    }
                                    break;
                                case 1477669:
                                    if (upperCase.equals("0016")) {
                                        b = 4;
                                    }
                                    break;
                                case 1477670:
                                    if (upperCase.equals("0017")) {
                                        b = 5;
                                    }
                                    break;
                                case 1477671:
                                    if (upperCase.equals("0018")) {
                                        b = 6;
                                    }
                                    break;
                            }
                            break;
                    }
                    break;
            }
        } else if (upperCase.equals("1100")) {
            b = 0;
        }
        switch (b) {
            case 0:
            case 1:
            case 2:
            case 3:
            case 4:
            case 5:
            case 6:
                itemCommand.setContentDesc(i + "");
                break;
            case 7:
            case 8:
            case 9:
            case 10:
            case 11:
            case 12:
            case 13:
            case 14:
            case 15:
            case 16:
            case 17:
            case 18:
            case 19:
            case 20:
            case 21:
                itemCommand.setContentDesc(content + "");
                break;
            case 22:
            case 23:
                List<String> strList = StringUtil.getStrList(content, 4, content.length() / 4);
                String strSubstring = "";
                for (int i2 = 0; i2 < strList.size(); i2++) {
                    strSubstring = strSubstring + Integer.parseInt(strList.get(i2), 16) + Constants.ACCEPT_TIME_SEPARATOR_SP;
                }
                if (strSubstring != "") {
                    strSubstring = strSubstring.substring(0, strSubstring.length() - 1);
                }
                itemCommand.setContentDesc(strSubstring);
                break;
            case 24:
                List<String> strList2 = StringUtil.getStrList(content, 4, content.length() / 4);
                String strSubstring2 = "";
                for (int i3 = 0; i3 < strList2.size(); i3++) {
                    strSubstring2 = strSubstring2 + (new BigDecimal(((int) ((short) Integer.parseInt(strList2.get(i3), 16))) + "").multiply(new BigDecimal("0.01")).floatValue() + "") + Constants.ACCEPT_TIME_SEPARATOR_SP;
                }
                if (strSubstring2 != "") {
                    strSubstring2 = strSubstring2.substring(0, strSubstring2.length() - 1);
                }
                itemCommand.setContentDesc(strSubstring2);
                break;
        }
    }
}
