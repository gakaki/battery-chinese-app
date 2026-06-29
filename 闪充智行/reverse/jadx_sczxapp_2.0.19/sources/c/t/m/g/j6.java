package c.t.m.g;

import android.bluetooth.BluetoothAdapter;
import android.bluetooth.BluetoothDevice;
import android.bluetooth.BluetoothManager;
import android.bluetooth.le.BluetoothLeScanner;
import android.bluetooth.le.ScanCallback;
import android.bluetooth.le.ScanFilter;
import android.bluetooth.le.ScanResult;
import android.bluetooth.le.ScanSettings;
import android.content.Context;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.Looper;
import android.os.Message;
import com.taobao.weex.el.parse.Operators;
import io.dcloud.WebAppActivity;
import java.util.ArrayList;
import java.util.LinkedList;
import java.util.List;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class j6 extends ScanCallback {
    public final Context a;
    public BluetoothManager b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public BluetoothAdapter f130c;
    public BluetoothLeScanner d;
    public ScanSettings e;
    public List<ScanFilter> f;
    public String[] i;
    public boolean j;
    public a k;
    public HandlerThread l;
    public long m = 0;
    public final byte[] n = new byte[0];
    public List<d7> g = new LinkedList();
    public List<d7> h = new LinkedList();

    public j6(Context context) {
        this.a = context;
        if (f8.d()) {
            f8.c("hh", "TxBluetoothProvider fun_d");
        }
        this.i = "AB8190D5-D11E-4941-ACC4-42F30510B408,FDA50693-A4E2-4FB1-AFCF-C6EB07647825".split(",");
        this.b = (BluetoothManager) context.getSystemService("bluetooth");
        this.e = new ScanSettings.Builder().setScanMode(1).build();
        this.f = new ArrayList();
        for (String str : this.i) {
            this.f.add(b(str));
        }
    }

    @Override // android.bluetooth.le.ScanCallback
    public void onBatchScanResults(List<ScanResult> list) {
    }

    @Override // android.bluetooth.le.ScanCallback
    public void onScanFailed(int i) {
    }

    @Override // android.bluetooth.le.ScanCallback
    public void onScanResult(int i, ScanResult scanResult) {
        a aVar = this.k;
        if (aVar != null) {
            Message messageObtainMessage = aVar.obtainMessage();
            messageObtainMessage.what = 99003;
            messageObtainMessage.obj = scanResult;
            aVar.sendMessage(messageObtainMessage);
        }
    }

    /* JADX INFO: compiled from: TML */
    public class a extends Handler {
        public double a;
        public double b;

        public a(Looper looper) {
            super(looper);
        }

        public void a(double d, double d2) {
            this.a = d;
            this.b = d2;
        }

        @Override // android.os.Handler
        public void handleMessage(Message message) {
            super.handleMessage(message);
            try {
                a(message);
            } catch (Throwable unused) {
            }
        }

        public void a(Message message) {
            switch (message.what) {
                case 99001:
                    removeMessages(99001);
                    if (f8.d()) {
                        f8.c("TxBluetoothProvider", "start ble scan");
                    }
                    j6 j6Var = j6.this;
                    j6Var.f130c = j6Var.b == null ? null : j6.this.b.getAdapter();
                    if (j6.this.f130c != null) {
                        j6 j6Var2 = j6.this;
                        j6Var2.d = j6Var2.f130c.getBluetoothLeScanner();
                    }
                    j6.this.c();
                    break;
                case 99002:
                    if (j6.this.j) {
                        if (f8.d()) {
                            f8.c("TxBluetoothProvider", "stop ble scan");
                        }
                        j6.this.d();
                    }
                    break;
                case 99003:
                    j6.this.a((ScanResult) message.obj);
                    break;
                case 99004:
                    removeMessages(99004);
                    if (a()) {
                        sendEmptyMessage(99001);
                    } else {
                        sendEmptyMessage(99002);
                    }
                    break;
            }
        }

        public final boolean a() {
            int i = 0;
            while (true) {
                double[][] dArr = m6.g;
                if (i >= dArr.length) {
                    return false;
                }
                double[] dArr2 = dArr[i];
                double d = this.a;
                if (d > dArr2[0] && d < dArr2[2]) {
                    double d2 = this.b;
                    if (d2 > dArr2[1] && d2 < dArr2[3]) {
                        return true;
                    }
                }
                i++;
            }
        }
    }

    public void b() {
        synchronized (this.n) {
            a aVar = this.k;
            if (aVar != null) {
                aVar.removeCallbacksAndMessages(null);
                this.k = null;
            }
            if (this.l != null) {
                this.l = null;
            }
        }
    }

    public final int c() {
        BluetoothLeScanner bluetoothLeScanner;
        try {
            if (this.j) {
                return -3;
            }
            if (!this.a.getPackageManager().hasSystemFeature("android.hardware.bluetooth_le")) {
                return -1;
            }
            BluetoothAdapter bluetoothAdapter = this.f130c;
            if (bluetoothAdapter == null || !bluetoothAdapter.isEnabled() || (bluetoothLeScanner = this.d) == null) {
                return -2;
            }
            bluetoothLeScanner.startScan(this.f, this.e, this);
            this.j = true;
            return 0;
        } catch (Throwable unused) {
            return -3;
        }
    }

    public final void d() {
        try {
            synchronized (this.n) {
                if (this.a.getPackageManager().hasSystemFeature("android.hardware.bluetooth_le")) {
                    BluetoothLeScanner bluetoothLeScanner = this.d;
                    if (bluetoothLeScanner != null) {
                        bluetoothLeScanner.stopScan(this);
                    }
                    this.f130c = null;
                    this.j = false;
                    synchronized (this.g) {
                        this.g.clear();
                    }
                }
            }
        } catch (Throwable unused) {
        }
    }

    public void a(Handler handler) {
        synchronized (this.n) {
            if (f8.d()) {
                f8.c("TxBluetoothProvider", "ble provider startup");
            }
            if (this.k == null) {
                if (handler != null && handler.getLooper() != null) {
                    if (f8.d()) {
                        f8.c("TxBluetoothProvider", "ble handler create on other thread");
                    }
                    this.k = new a(handler.getLooper());
                } else {
                    HandlerThread handlerThread = new HandlerThread("thread-bleloc");
                    this.l = handlerThread;
                    handlerThread.start();
                    Looper looper = this.l.getLooper();
                    if (f8.d()) {
                        f8.c("TxBluetoothProvider", "ble handler create on thread-bleloc thread");
                    }
                    this.k = new a(looper);
                }
            }
        }
    }

    public final ScanFilter b(String str) {
        byte[] bArr = {0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0};
        System.arraycopy(a(str.replace(Operators.SUB, "")), 0, bArr, 2, 16);
        return new ScanFilter.Builder().setManufacturerData(76, bArr, new byte[]{0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0}).build();
    }

    public void a(double d, double d2) {
        synchronized (this.n) {
            a aVar = this.k;
            if (aVar != null) {
                if (System.currentTimeMillis() - this.m < 10000) {
                    return;
                }
                this.m = System.currentTimeMillis();
                aVar.a(d, d2);
                n4.b(this.k, 99004);
            }
        }
    }

    public List<d7> a() {
        List<d7> list;
        synchronized (this.g) {
            this.h.clear();
            for (d7 d7Var : this.g) {
                if (System.currentTimeMillis() - d7Var.e() <= WebAppActivity.SPLASH_SECOND) {
                    this.h.add((d7) d7Var.clone());
                }
            }
            this.g.clear();
            list = this.h;
        }
        return list;
    }

    public final void a(ScanResult scanResult) {
        if (scanResult == null) {
            return;
        }
        try {
            BluetoothDevice device = scanResult.getDevice();
            int rssi = scanResult.getRssi();
            byte[] bytes = scanResult.getScanRecord().getBytes();
            if (bytes != null && bytes.length >= 30) {
                a(d7.a(device, rssi, bytes));
            }
        } catch (Throwable unused) {
        }
    }

    public final void a(d7 d7Var) {
        synchronized (this.g) {
            if (d7Var != null) {
                this.g.add(d7Var);
            }
        }
    }

    public final byte[] a(String str) {
        int length = str.length();
        byte[] bArr = new byte[length / 2];
        for (int i = 0; i < length; i += 2) {
            bArr[i / 2] = (byte) ((Character.digit(str.charAt(i), 16) << 4) + Character.digit(str.charAt(i + 1), 16));
        }
        return bArr;
    }
}
