package c.t.m.g;

import android.os.Looper;
import android.os.Message;
import android.util.Pair;
import androidx.core.view.PointerIconCompat;
import c.t.m.g.w1;
import c.t.m.g.y4;
import c.t.m.g.z1;
import com.taobao.weex.el.parse.Operators;
import io.dcloud.feature.barcode2.decoding.CaptureActivityHandler;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Date;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class a2 extends i3 implements w1 {
    public static final SimpleDateFormat l = c4.b("yyyyMMddHHmmss");
    public final String e;
    public final z1 f;
    public final StringBuffer g;
    public final List<Pair<Long, byte[]>> h = new ArrayList();
    public boolean i = false;
    public long j = 0;
    public long k = 0;

    /* JADX INFO: compiled from: TML */
    public class a extends r4 {

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final /* synthetic */ List f73c;

        public a(List list) {
            this.f73c = list;
        }

        @Override // c.t.m.g.r4
        public void c() {
            try {
                a2.this.f.z();
            } catch (Throwable th) {
                if (e2.a()) {
                    e2.a(a2.this.e, "moveOldLogToNewDir error.", th);
                }
            }
            f2.a(a2.this.f.a(), a2.this.f.c(), a2.this.f.h(), a2.this.f.g(), this.f73c);
        }
    }

    public a2(z1 z1Var) {
        this.f = z1Var;
        this.e = "ReflowImpl" + z1Var.m();
        this.g = new StringBuffer(z1Var.f());
    }

    @Override // c.t.m.g.l3
    public void c() {
        a(1002, 0L);
    }

    public final void d(String str) {
        this.i = false;
        File file = new File(this.f.a(), this.f.u());
        long length = file.exists() ? file.length() : 0L;
        if (length <= 0) {
            return;
        }
        File file2 = new File(this.f.a(), a(this.f));
        boolean zRenameTo = file.renameTo(file2);
        if (e2.a()) {
            e2.a(this.e, "renameCurWritingFile: [" + str + "] , len=" + length + ", renameFlag=" + zRenameTo + ", " + file.getName() + " to " + file2.getName());
        }
    }

    public final void g() {
        ArrayList arrayList = new ArrayList();
        arrayList.add(this.f.u());
        arrayList.addAll(this.f.e());
        h5.a(1, new a(arrayList));
    }

    public final void h() {
        if (this.g.length() == 0) {
            return;
        }
        String string = this.g.toString();
        this.g.setLength(0);
        byte[] bytes = string.getBytes(StandardCharsets.UTF_8);
        byte[] bArrA = b5.a(bytes) ? r3.a : this.f.a(bytes);
        if (!b5.a(bArrA)) {
            this.h.add(new Pair<>(Long.valueOf(System.currentTimeMillis()), bArrA));
        }
        if (e2.a()) {
            e2.a(this.e, "processBufferData: srcStrLen=" + string.length() + ", srcBytesLen=" + bytes.length + ", encBytesLen=" + bArrA.length + ", combineListSize=" + this.h.size());
        }
    }

    public final void i() {
        if (e2.a()) {
            e2.a(this.e, "processCombineDataList: combineBufSize=" + this.h.size());
        }
        if (b5.a((Collection) this.h)) {
            return;
        }
        try {
            if (this.f.s() == z1.b.OnLine) {
                k();
            } else if (this.f.s() == z1.b.OffLine) {
                j();
            }
        } finally {
            try {
            } finally {
            }
        }
    }

    public final void j() throws IOException {
        boolean z;
        boolean z2;
        long jCurrentTimeMillis = System.currentTimeMillis();
        File file = new File(this.f.a(), this.f.u());
        if (!file.exists()) {
            f5.b(f2.a(), b("_time_create_w_f"), Long.valueOf(jCurrentTimeMillis));
            file.createNewFile();
        }
        long length = file.length();
        FileOutputStream fileOutputStream = new FileOutputStream(file, true);
        Iterator<Pair<Long, byte[]>> it = this.h.iterator();
        while (it.hasNext()) {
            fileOutputStream.write((byte[]) it.next().second);
        }
        p4.a(fileOutputStream);
        long length2 = file.length();
        long jLongValue = ((Long) f5.a(f2.a(), b("_time_create_w_f"), Long.valueOf(jCurrentTimeMillis))).longValue();
        boolean z3 = file.length() >= this.f.j();
        long j = jCurrentTimeMillis - jLongValue;
        boolean z4 = Math.abs(j) > 259200000;
        if (e2.a()) {
            String str = this.e;
            StringBuilder sb = new StringBuilder("processCombineDataListOffline: needRename=[");
            sb.append(z3);
            sb.append(", ");
            sb.append(z4);
            z = z4;
            sb.append("], writeSize=");
            z2 = z3;
            sb.append(length2 - length);
            sb.append(Operators.BRACKET_START_STR);
            sb.append(length);
            sb.append(", ");
            sb.append(length2);
            sb.append("), curT=");
            sb.append(jCurrentTimeMillis);
            sb.append(", createTime=");
            sb.append(jLongValue);
            sb.append(", dt=");
            sb.append(j);
            e2.a(str, sb.toString());
        } else {
            z = z4;
            z2 = z3;
        }
        if (z2 || z) {
            d(z2 ? "exceedFileSize" : "exceedThreeDays");
        }
    }

    public final void k() {
        byte[] bArr;
        StringBuilder sb = new StringBuilder();
        if (this.h.size() == 1) {
            bArr = (byte[]) this.h.get(0).second;
            sb.append("1,");
            sb.append(this.h.get(0).first);
            sb.append(Operators.ARRAY_SEPRATOR);
            sb.append(bArr.length);
            sb.append(';');
        } else {
            Iterator<Pair<Long, byte[]>> it = this.h.iterator();
            int length = 0;
            while (it.hasNext()) {
                length += ((byte[]) it.next().second).length;
            }
            bArr = new byte[length];
            sb.append(this.h.size());
            sb.append(Operators.ARRAY_SEPRATOR);
            sb.append(System.currentTimeMillis());
            sb.append(Operators.ARRAY_SEPRATOR);
            sb.append(length);
            sb.append(';');
            int length2 = 0;
            for (Pair<Long, byte[]> pair : this.h) {
                sb.append(pair.first);
                sb.append(Operators.ARRAY_SEPRATOR);
                sb.append(((byte[]) pair.second).length);
                sb.append(';');
                byte[] bArr2 = (byte[]) pair.second;
                System.arraycopy(bArr2, 0, bArr, length2, bArr2.length);
                length2 += bArr2.length;
            }
        }
        boolean zA = f2.a(this.f, bArr.length);
        if (e2.a()) {
            e2.a(this.e, "processCombineDataList: allBytesLength=" + bArr.length + ", listSize=" + this.h.size() + ", exceedMobileTraffic=" + zA);
            String str = this.e;
            StringBuilder sb2 = new StringBuilder("processCombineDataList: sbMsgCombine=");
            sb2.append((Object) sb);
            e2.a(str, sb2.toString());
        }
        if (this.f.m().toLowerCase().contains("CoreLog".toLowerCase())) {
            u4.d("CBUF", this.f.m() + ",Comb," + ((Object) sb));
        }
        if (!zA) {
            h5.a(1, new d2(this.f, null, bArr, this.e));
            return;
        }
        if (this.f.y()) {
            String strA = a(this.f);
            k4.a(new File(this.f.a(), strA), bArr, false);
            if (e2.a()) {
                e2.a(this.e, "processCombineDataList: exceedMobileTraffic, fileName=" + strA + ", lenBytes=" + bArr.length);
            }
        }
    }

    public final void l() {
        this.g.setLength(0);
        this.h.clear();
        this.i = false;
        g();
    }

    @Override // c.t.m.g.l3
    public int a(Looper looper) {
        k4.a(this.f.a());
        e2.a(this.e, "start reflow id: " + this.f.l() + ", cacheDir=" + this.f.a());
        a(1001, 0L);
        return 0;
    }

    public final String b(String str) {
        return f2.a(this.f, str);
    }

    public final void c(String str) {
        this.j = System.currentTimeMillis();
        boolean z = this.g.length() == 0;
        if (!this.i) {
            String strW = this.f.w();
            if (!b5.a(strW)) {
                this.g.append(strW).append(this.f.k());
            }
            this.i = true;
        }
        if (z) {
            String strV = this.f.v();
            if (!b5.a(strV)) {
                this.g.append(strV).append(this.f.k());
            }
        }
        if (e2.a() && (z || Math.abs(this.j - this.k) > 1000)) {
            this.k = this.j;
            e2.a(this.e, "write: " + this.g.length() + "," + this.h.size() + "," + str.length() + "," + z4.a(z));
        }
        if (z || this.g.length() + str.length() < this.f.f()) {
            this.g.append(str).append(this.f.k());
        } else {
            h();
            c(str);
        }
        if (this.h.size() >= this.f.i()) {
            i();
        }
    }

    @Override // c.t.m.g.l3
    public String a() {
        return this.e;
    }

    @Override // c.t.m.g.w1
    public void a(String str) {
        n4.b(d(), 1003, 0, 0, str);
    }

    @Override // c.t.m.g.w1
    public void a(y4.a aVar) {
        if (aVar == y4.a.NETWORK_NONE) {
            return;
        }
        a(1006, 15000L);
    }

    @Override // c.t.m.g.w1
    public void a(w1.a aVar, long j) {
        n4.a(d(), n4.a(d(), PointerIconCompat.TYPE_CROSSHAIR, 0, 0, aVar), j);
    }

    @Override // c.t.m.g.i3
    public void a(Message message) throws Exception {
        if (e2.a() && message.what != 1003) {
            e2.a(this.e, "handleInnerMessage:" + message.what);
        }
        switch (message.what) {
            case 1001:
                n4.a(d(), 1001);
                h5.a(1, new b2(this.f, this.e));
                l();
                a(1004, Math.min(10000L, this.f.b()));
                a(CaptureActivityHandler.CODE_DECODE_portrait, 1800000L);
                a(PointerIconCompat.TYPE_TEXT, 30000L);
                break;
            case 1002:
                h();
                i();
                if (this.f.B()) {
                    d("shutdown");
                }
                l();
                n4.b(d());
                break;
            case 1003:
                c((String) message.obj);
                break;
            case 1004:
                n4.a(d(), 1004);
                a(1004, this.f.b());
                h();
                i();
                if (this.f.s() == z1.b.OffLine) {
                    a(false);
                }
                break;
            case CaptureActivityHandler.CODE_DECODE_portrait /* 1005 */:
                n4.a(d(), CaptureActivityHandler.CODE_DECODE_portrait);
                a(CaptureActivityHandler.CODE_DECODE_portrait, 1800000L);
                a(false);
                g();
                break;
            case 1006:
                n4.a(d(), 1006);
                a(false);
                break;
            case PointerIconCompat.TYPE_CROSSHAIR /* 1007 */:
                n4.a(d(), PointerIconCompat.TYPE_CROSSHAIR);
                w1.a aVar = (w1.a) message.obj;
                h();
                i();
                if (aVar == w1.a.FILES) {
                    d("forceUpload");
                    a(true);
                }
                break;
            case PointerIconCompat.TYPE_TEXT /* 1008 */:
                n4.a(d(), PointerIconCompat.TYPE_TEXT);
                a(PointerIconCompat.TYPE_TEXT, 30000L);
                if (this.j != 0 && Math.abs(System.currentTimeMillis() - this.j) > 30000) {
                    h();
                    i();
                    this.k = 0L;
                    this.j = 0L;
                    break;
                }
                break;
        }
    }

    public final void a(boolean z) {
        long jCurrentTimeMillis = System.currentTimeMillis();
        long jAbs = Math.abs(jCurrentTimeMillis - ((Long) f5.a(f2.a(), b("_time_l_u_fs"), (Object) 0L)).longValue());
        boolean z2 = jAbs < 60000 && !z;
        if (e2.a()) {
            e2.a(this.e, "uploadLocalFiles: force=" + z + ", dt=" + jAbs + ", ignore=" + z2);
        }
        if (z2) {
            return;
        }
        f5.b(f2.a(), b("_time_l_u_fs"), Long.valueOf(jCurrentTimeMillis));
        h5.a(1, new c2(this.f, z, this.e));
    }

    public static String a(z1 z1Var) {
        return z1Var.u() + "_" + l.format(new Date());
    }
}
