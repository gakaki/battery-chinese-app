package c.t.m.g;

import android.net.wifi.ScanResult;
import android.os.Looper;
import android.os.Message;
import android.util.Base64;
import com.taobao.weex.el.parse.Operators;
import java.io.File;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Collection;
import java.util.List;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class j extends i3 implements s2, Runnable {
    public volatile r2 h;
    public File i;
    public volatile boolean e = false;
    public String j = "wf4_bf";
    public String k = "wf4";
    public StringBuilder l = new StringBuilder(100);
    public t0 g = new t0(8192, 5);
    public List<String> f = new ArrayList();

    /* JADX INFO: compiled from: TML */
    public class a implements u2 {
        public final /* synthetic */ File a;

        public a(j jVar, File file) {
            this.a = file;
        }

        @Override // c.t.m.g.u2
        public void a(String str) {
        }

        @Override // c.t.m.g.u2
        public void b(String str) {
            this.a.delete();
            if (u4.a()) {
                u4.a("WifiInfoPro", "upload suc & del:" + str);
            }
        }
    }

    public j(File file) {
        this.i = file;
        if (u4.a()) {
            u4.a("WifiInfoPro", "data dir:" + this.i.getAbsolutePath());
        }
    }

    @Override // c.t.m.g.l3
    public String a() {
        return "WifiInfoPro";
    }

    public void a(List<ScanResult> list) {
        if (!b() || b5.a((Collection) list)) {
            return;
        }
        Message messageObtainMessage = d().obtainMessage(102);
        messageObtainMessage.obj = list;
        a(messageObtainMessage, 0L);
    }

    public final void b(List<String> list) throws IOException {
        if (this.e || b5.a((Collection) list) || b5.a(this.h)) {
            return;
        }
        long length = this.h.b().length();
        if (u4.a()) {
            u4.a("WifiInfoPro", "wf file len:" + length);
        }
        if (length <= 51200) {
            StringBuilder sb = new StringBuilder(500);
            sb.append("1|");
            sb.append(list.size());
            for (String str : list) {
                sb.append('|');
                sb.append(str);
            }
            this.h.a(sb.toString());
        }
        list.clear();
    }

    @Override // c.t.m.g.l3
    public void c() {
        n4.b(d());
        a(101, 0L);
    }

    @Override // java.lang.Runnable
    public void run() {
        String strReplace;
        try {
            this.e = true;
            if (this.h != null) {
                this.h.a();
                this.h = null;
            }
            File file = new File(this.i, this.k);
            if (u4.a()) {
                u4.a("WifiInfoPro", "upload:" + file.getName() + "," + file.length());
            }
            byte[] bArrA = y3.a(k4.c(file));
            if (l.k) {
                strReplace = "https://testdatalbs.sparta.html5.qq.com/tr?wf4";
            } else {
                strReplace = d4.d + "?wf4";
            }
            if (!l.g) {
                strReplace = strReplace.replace("https:", "http:");
            }
            l.n.a(strReplace, bArrA, new a(this, file));
            if (b()) {
                this.h = new r2(new File(this.i, this.k));
                this.h.a(this);
            }
        } catch (Throwable th) {
            try {
                u4.a("WifiInfoPro", "upload error.", th);
            } finally {
                this.e = false;
            }
        }
    }

    @Override // c.t.m.g.l3
    public int a(Looper looper) {
        a(100, 0L);
        return 0;
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Removed duplicated region for block: B:37:0x00dd  */
    /* JADX WARN: Removed duplicated region for block: B:40:0x00e4  */
    /* JADX WARN: Removed duplicated region for block: B:43:0x0113  */
    @Override // c.t.m.g.i3
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public void a(android.os.Message r18) throws java.lang.Exception {
        /*
            Method dump skipped, instruction units count: 448
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: c.t.m.g.j.a(android.os.Message):void");
    }

    public final String a(ScanResult scanResult) {
        this.l.setLength(0);
        try {
            StringBuilder sb = this.l;
            sb.append(scanResult.BSSID);
            sb.append(Operators.ARRAY_SEPRATOR);
            StringBuilder sb2 = this.l;
            sb2.append(Base64.encodeToString(scanResult.SSID.getBytes("UTF-8"), 2));
            sb2.append(Operators.ARRAY_SEPRATOR);
            StringBuilder sb3 = this.l;
            sb3.append(scanResult.frequency);
            sb3.append(Operators.ARRAY_SEPRATOR);
            this.l.append(Base64.encodeToString(scanResult.capabilities.getBytes("UTF-8"), 2));
        } catch (Throwable unused) {
            this.l.setLength(0);
        }
        return this.l.toString();
    }

    @Override // c.t.m.g.s2
    public byte[] a(byte[] bArr) {
        byte[] bArrA = f4.a(y3.a(bArr), f4.a("fc_wf_up"));
        if (!b5.a(bArrA)) {
            byte[] bArrEncode = Base64.encode(bArrA, 2);
            if (!b5.a(bArrEncode)) {
                try {
                    return new String(bArrEncode).concat(Operators.DOLLAR_STR).getBytes("UTF-8");
                } catch (Throwable unused) {
                }
            }
        }
        return new byte[0];
    }
}
