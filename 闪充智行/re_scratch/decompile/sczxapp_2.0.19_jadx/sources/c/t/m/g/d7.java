package c.t.m.g;

import android.bluetooth.BluetoothDevice;
import com.taobao.weex.common.Constants;
import com.taobao.weex.el.parse.Operators;
import java.util.List;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class d7 implements Cloneable {
    public int a;
    public int b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public String f99c;
    public int d;
    public long e;

    public void a(int i) {
        this.a = i;
    }

    public int b() {
        return this.a;
    }

    public void b(String str) {
    }

    public int c() {
        return this.b;
    }

    public Object clone() {
        try {
            return super.clone();
        } catch (CloneNotSupportedException unused) {
            return null;
        }
    }

    public int d() {
        return this.d;
    }

    public long e() {
        return this.e;
    }

    public String toString() {
        return "Beacon [major=" + this.a + ", minor=" + this.b + ", bluetoothAddress=" + this.f99c + ", rssi=" + this.d + ", time=" + this.e + Operators.ARRAY_END_STR;
    }

    public String a() {
        return this.f99c;
    }

    public void b(int i) {
        this.b = i;
    }

    public void c(int i) {
        this.d = i;
    }

    public void a(String str) {
        this.f99c = str;
    }

    public void a(long j) {
        this.e = j;
    }

    public static String a(List<d7> list) {
        if (list == null || list.size() == 0) {
            return "[]";
        }
        JSONArray jSONArray = new JSONArray();
        for (d7 d7Var : list) {
            JSONObject jSONObject = new JSONObject();
            try {
                jSONObject.put("mac", d7Var.a());
                jSONObject.put("major", d7Var.b());
                jSONObject.put("minor", d7Var.c());
                jSONObject.put("rssi", d7Var.d());
                jSONObject.put(Constants.Value.TIME, d7Var.e() / 1000);
                jSONArray.put(jSONObject);
            } catch (JSONException e) {
                e.printStackTrace();
            }
        }
        return jSONArray.toString();
    }

    public static d7 a(BluetoothDevice bluetoothDevice, int i, byte[] bArr) {
        if (bluetoothDevice == null) {
            return null;
        }
        for (int i2 = 2; i2 <= 5; i2++) {
            if ((bArr[i2 + 2] & 255) == 2 && (bArr[i2 + 3] & 255) == 21) {
                d7 d7Var = new d7();
                d7Var.a(((bArr[i2 + 20] & 255) * 256) + (bArr[i2 + 21] & 255));
                d7Var.b(((bArr[i2 + 22] & 255) * 256) + (bArr[i2 + 23] & 255));
                d7Var.c(i);
                d7Var.a(bluetoothDevice.getAddress().toUpperCase());
                d7Var.b(bluetoothDevice.getName());
                d7Var.a(System.currentTimeMillis());
                return d7Var;
            }
        }
        return null;
    }
}
