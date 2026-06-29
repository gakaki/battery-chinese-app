package com.autonavi.aps.amapapi.trans;

import android.content.Context;
import android.net.ConnectivityManager;
import android.net.NetworkInfo;
import android.os.Build;
import android.telephony.TelephonyManager;
import android.text.TextUtils;
import androidx.fragment.app.FragmentTransaction;
import com.amap.api.col.p1093sl.C0716ih;
import com.amap.api.col.p1093sl.C0720il;
import com.amap.api.col.p1093sl.C0862ns;
import com.autonavi.aps.amapapi.restruct.C1060d;
import com.autonavi.aps.amapapi.restruct.C1061e;
import com.autonavi.aps.amapapi.restruct.C1062f;
import com.autonavi.aps.amapapi.restruct.C1063g;
import com.autonavi.aps.amapapi.restruct.C1066j;
import com.autonavi.aps.amapapi.restruct.C1067k;
import com.autonavi.aps.amapapi.utils.C1079b;
import com.autonavi.aps.amapapi.utils.C1087j;
import com.taobao.weex.WXEnvironment;
import com.taobao.weex.p023el.parse.Operators;
import com.taobao.weex.performance.WXInstanceApm;
import io.dcloud.common.util.ExifInterface;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.zip.CRC32;
import kotlinx.coroutines.scheduling.WorkQueueKt;

/* JADX INFO: renamed from: com.autonavi.aps.amapapi.trans.f */
/* JADX INFO: compiled from: Req.java */
/* JADX INFO: loaded from: classes.dex */
public final class C1077f {

    /* JADX INFO: renamed from: I */
    protected static String f4276I;

    /* JADX INFO: renamed from: K */
    protected static String f4277K;

    /* JADX INFO: renamed from: a */
    public String f4296a = "1";

    /* JADX INFO: renamed from: b */
    protected short f4297b = 0;

    /* JADX INFO: renamed from: c */
    protected String f4298c = null;

    /* JADX INFO: renamed from: d */
    protected String f4299d = null;

    /* JADX INFO: renamed from: e */
    protected String f4300e = null;

    /* JADX INFO: renamed from: f */
    protected String f4301f = null;

    /* JADX INFO: renamed from: g */
    protected String f4302g = null;

    /* JADX INFO: renamed from: h */
    public String f4303h = null;

    /* JADX INFO: renamed from: i */
    public String f4304i = null;

    /* JADX INFO: renamed from: j */
    protected String f4305j = null;

    /* JADX INFO: renamed from: k */
    protected String f4306k = null;

    /* JADX INFO: renamed from: l */
    protected String f4307l = null;

    /* JADX INFO: renamed from: m */
    protected String f4308m = null;

    /* JADX INFO: renamed from: n */
    protected String f4309n = null;

    /* JADX INFO: renamed from: o */
    protected String f4310o = null;

    /* JADX INFO: renamed from: p */
    protected String f4311p = null;

    /* JADX INFO: renamed from: q */
    protected String f4312q = null;

    /* JADX INFO: renamed from: r */
    protected String f4313r = null;

    /* JADX INFO: renamed from: s */
    protected String f4314s = null;

    /* JADX INFO: renamed from: t */
    protected String f4315t = null;

    /* JADX INFO: renamed from: u */
    protected String f4316u = null;

    /* JADX INFO: renamed from: v */
    protected String f4317v = null;

    /* JADX INFO: renamed from: w */
    protected String f4318w = null;

    /* JADX INFO: renamed from: x */
    protected String f4319x = null;

    /* JADX INFO: renamed from: y */
    protected String f4320y = null;

    /* JADX INFO: renamed from: z */
    protected int f4321z = 0;

    /* JADX INFO: renamed from: A */
    protected ArrayList<C1060d> f4278A = new ArrayList<>();

    /* JADX INFO: renamed from: B */
    protected ArrayList<C1060d> f4279B = new ArrayList<>();

    /* JADX INFO: renamed from: C */
    protected String f4280C = null;

    /* JADX INFO: renamed from: D */
    protected String f4281D = null;

    /* JADX INFO: renamed from: E */
    protected ArrayList<C0862ns> f4282E = new ArrayList<>();

    /* JADX INFO: renamed from: F */
    protected String f4283F = null;

    /* JADX INFO: renamed from: G */
    protected String f4284G = null;

    /* JADX INFO: renamed from: H */
    protected byte[] f4285H = null;

    /* JADX INFO: renamed from: Q */
    private byte[] f4292Q = null;

    /* JADX INFO: renamed from: R */
    private int f4293R = 0;

    /* JADX INFO: renamed from: J */
    protected String f4286J = null;

    /* JADX INFO: renamed from: L */
    protected String f4287L = null;

    /* JADX INFO: renamed from: M */
    protected String f4288M = null;

    /* JADX INFO: renamed from: N */
    protected String f4289N = null;

    /* JADX INFO: renamed from: O */
    protected int f4290O = 0;

    /* JADX INFO: renamed from: S */
    private List<C1062f> f4294S = null;

    /* JADX INFO: renamed from: T */
    private List<C1060d> f4295T = Collections.synchronizedList(new ArrayList());

    /* JADX INFO: renamed from: P */
    final int f4291P = 3;

    /* JADX WARN: Can't wrap try/catch for region: R(41:14|19|20|(8:23|(1:25)(1:26)|27|(7:29|(1:31)(1:32)|33|(1:35)(1:36)|37|(1:39)(1:40)|41)(12:(11:44|(1:46)(1:47)|48|(1:50)(1:51)|52|(1:54)(1:55)|56|(1:58)(1:59)|60|(1:62)(1:63)|64)|65|(1:67)(1:68)|(1:70)|73|(1:75)(1:76)|77|(1:79)|80|(1:82)(1:83)|84|(2:86|(2:88|125)(3:89|(11:91|(1:93)(1:94)|95|(1:97)(1:98)|99|(1:101)(1:102)|103|(1:105)|108|(2:121|398)(8:110|(1:112)(1:113)|114|(1:116)|117|(1:119)|120|399)|122)|397))(1:(2:124|125)(1:126)))|42|65|(0)(0)|(9:70|73|(0)(0)|77|(0)|80|(0)(0)|84|(0)(0))(0))|127|(1:133)(3:367|131|132)|134|(1:202)(4:137|(8:139|(3:158|(1:160)|161)(2:146|(3:148|(1:150)|151)(7:152|(3:154|(1:156)|157)|163|(1:165)|169|(2:189|(1:388)(5:191|(1:193)|(1:196)|197|(3:199|187|386)(1:389)))(2:176|(2:188|387)(6:180|(1:182)|(1:185)|186|187|386))|200))|162|163|(2:166|165)(0)|169|(3:171|189|(0)(0))(0)|200)|385|201)|203|(1:231)(14:208|372|209|210|383|211|(1:213)|214|215|218|(1:220)|224|(2:226|227)|230)|232|(1:234)(7:235|(1:237)(1:238)|(1:240)|241|(10:243|374|244|245|247|(1:250)|254|(1:258)|(2:260|395)(1:396)|261)|394|262)|263|(2:378|264)|(1:266)(3:268|(1:270)|(1:272)(28:273|274|276|277|379|278|(1:280)|281|282|(3:376|284|285)|286|370|288|289|365|290|291|(1:293)(1:294)|295|(1:297)|298|(5:300|(1:302)(1:303)|304|(5:381|306|(5:309|(3:329|(1:331)|332)(2:316|(3:318|(1:320)|321)(2:322|(3:324|(1:326)|327)))|333|334|307)|390|335)|337)|338|(4:340|(1:342)(1:343)|344|(3:346|(6:349|(1:351)|352|(2:354|392)(1:393)|355|347)|391))|356|(1:358)|359|360))|267|277|379|278|(0)|281|282|(0)|286|370|288|289|365|290|291|(0)(0)|295|(0)|298|(0)|338|(0)|356|(0)|359|360) */
    /* JADX WARN: Can't wrap try/catch for region: R(42:14|19|20|(8:23|(1:25)(1:26)|27|(7:29|(1:31)(1:32)|33|(1:35)(1:36)|37|(1:39)(1:40)|41)(12:(11:44|(1:46)(1:47)|48|(1:50)(1:51)|52|(1:54)(1:55)|56|(1:58)(1:59)|60|(1:62)(1:63)|64)|65|(1:67)(1:68)|(1:70)|73|(1:75)(1:76)|77|(1:79)|80|(1:82)(1:83)|84|(2:86|(2:88|125)(3:89|(11:91|(1:93)(1:94)|95|(1:97)(1:98)|99|(1:101)(1:102)|103|(1:105)|108|(2:121|398)(8:110|(1:112)(1:113)|114|(1:116)|117|(1:119)|120|399)|122)|397))(1:(2:124|125)(1:126)))|42|65|(0)(0)|(9:70|73|(0)(0)|77|(0)|80|(0)(0)|84|(0)(0))(0))|127|(1:133)(3:367|131|132)|134|(1:202)(4:137|(8:139|(3:158|(1:160)|161)(2:146|(3:148|(1:150)|151)(7:152|(3:154|(1:156)|157)|163|(1:165)|169|(2:189|(1:388)(5:191|(1:193)|(1:196)|197|(3:199|187|386)(1:389)))(2:176|(2:188|387)(6:180|(1:182)|(1:185)|186|187|386))|200))|162|163|(2:166|165)(0)|169|(3:171|189|(0)(0))(0)|200)|385|201)|203|(1:231)(14:208|372|209|210|383|211|(1:213)|214|215|218|(1:220)|224|(2:226|227)|230)|232|(1:234)(7:235|(1:237)(1:238)|(1:240)|241|(10:243|374|244|245|247|(1:250)|254|(1:258)|(2:260|395)(1:396)|261)|394|262)|263|378|264|(1:266)(3:268|(1:270)|(1:272)(28:273|274|276|277|379|278|(1:280)|281|282|(3:376|284|285)|286|370|288|289|365|290|291|(1:293)(1:294)|295|(1:297)|298|(5:300|(1:302)(1:303)|304|(5:381|306|(5:309|(3:329|(1:331)|332)(2:316|(3:318|(1:320)|321)(2:322|(3:324|(1:326)|327)))|333|334|307)|390|335)|337)|338|(4:340|(1:342)(1:343)|344|(3:346|(6:349|(1:351)|352|(2:354|392)(1:393)|355|347)|391))|356|(1:358)|359|360))|267|277|379|278|(0)|281|282|(0)|286|370|288|289|365|290|291|(0)(0)|295|(0)|298|(0)|338|(0)|356|(0)|359|360) */
    /* JADX WARN: Code restructure failed: missing block: B:287:0x06fe, code lost:
    
        r2 = 2;
        r6 = r6 + 2;
     */
    /* JADX WARN: Removed duplicated region for block: B:123:0x0322  */
    /* JADX WARN: Removed duplicated region for block: B:133:0x034b A[PHI: r0
      0x034b: PHI (r0v46 int) = (r0v45 int), (r0v45 int), (r0v152 int) binds: [B:128:0x032f, B:130:0x0334, B:364:0x034b] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Removed duplicated region for block: B:165:0x0466  */
    /* JADX WARN: Removed duplicated region for block: B:189:0x04e1  */
    /* JADX WARN: Removed duplicated region for block: B:191:0x04f3  */
    /* JADX WARN: Removed duplicated region for block: B:202:0x0539  */
    /* JADX WARN: Removed duplicated region for block: B:231:0x05e8  */
    /* JADX WARN: Removed duplicated region for block: B:234:0x05fe  */
    /* JADX WARN: Removed duplicated region for block: B:235:0x0603  */
    /* JADX WARN: Removed duplicated region for block: B:23:0x00e6  */
    /* JADX WARN: Removed duplicated region for block: B:25:0x00ee  */
    /* JADX WARN: Removed duplicated region for block: B:266:0x06a8 A[Catch: all -> 0x06cc, TryCatch #7 {all -> 0x06cc, blocks: (B:264:0x06a4, B:266:0x06a8, B:267:0x06ab, B:268:0x06ad, B:272:0x06b9, B:273:0x06bd), top: B:378:0x06a4 }] */
    /* JADX WARN: Removed duplicated region for block: B:268:0x06ad A[Catch: all -> 0x06cc, TryCatch #7 {all -> 0x06cc, blocks: (B:264:0x06a4, B:266:0x06a8, B:267:0x06ab, B:268:0x06ad, B:272:0x06b9, B:273:0x06bd), top: B:378:0x06a4 }] */
    /* JADX WARN: Removed duplicated region for block: B:26:0x00f9  */
    /* JADX WARN: Removed duplicated region for block: B:280:0x06df A[Catch: all -> 0x06fe, TryCatch #8 {all -> 0x06fe, blocks: (B:278:0x06d7, B:280:0x06df, B:281:0x06e9), top: B:379:0x06d7 }] */
    /* JADX WARN: Removed duplicated region for block: B:293:0x0715  */
    /* JADX WARN: Removed duplicated region for block: B:294:0x0717  */
    /* JADX WARN: Removed duplicated region for block: B:297:0x0725  */
    /* JADX WARN: Removed duplicated region for block: B:29:0x0106  */
    /* JADX WARN: Removed duplicated region for block: B:300:0x073f  */
    /* JADX WARN: Removed duplicated region for block: B:340:0x083d  */
    /* JADX WARN: Removed duplicated region for block: B:358:0x08e2  */
    /* JADX WARN: Removed duplicated region for block: B:376:0x06f0 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:388:0x052d A[SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:43:0x0162  */
    /* JADX WARN: Removed duplicated region for block: B:67:0x0203  */
    /* JADX WARN: Removed duplicated region for block: B:68:0x020e  */
    /* JADX WARN: Removed duplicated region for block: B:70:0x0211  */
    /* JADX WARN: Removed duplicated region for block: B:71:0x0213 A[ADDED_TO_REGION] */
    /* JADX WARN: Removed duplicated region for block: B:75:0x0223  */
    /* JADX WARN: Removed duplicated region for block: B:76:0x0236  */
    /* JADX WARN: Removed duplicated region for block: B:79:0x023f  */
    /* JADX WARN: Removed duplicated region for block: B:82:0x0245  */
    /* JADX WARN: Removed duplicated region for block: B:83:0x0248  */
    /* JADX WARN: Removed duplicated region for block: B:86:0x0257  */
    /* JADX INFO: renamed from: a */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public final byte[] m4561a() {
        int length;
        int i;
        int length2;
        int length3;
        int length4;
        int i2;
        long jM4727b;
        String str;
        int i3;
        byte[] bArr;
        byte b;
        int length5;
        int i4;
        int length6;
        int iMin;
        int length7;
        int i5;
        int length8;
        int i6;
        int length9;
        int i7;
        int length10;
        boolean zIsEmpty;
        String str2;
        int i8;
        int length11;
        int length12;
        int i9;
        byte[] bArr2;
        byte[] bArr3;
        int length13;
        int length14;
        m4559b();
        byte[] bArr4 = new byte[2];
        int i10 = 4;
        byte[] bArr5 = new byte[4];
        byte[] bArr6 = this.f4285H;
        int length15 = bArr6 != null ? bArr6.length + FragmentTransaction.TRANSIT_FRAGMENT_OPEN : 4096;
        byte[] bArr7 = this.f4292Q;
        if (bArr7 == null || length15 > this.f4293R) {
            bArr7 = new byte[length15];
            this.f4292Q = bArr7;
            this.f4293R = length15;
        }
        bArr7[0] = C1087j.m4749g(this.f4296a);
        byte[] bArrM4721a = C1087j.m4721a(this.f4297b, (byte[]) null);
        int i11 = 1;
        System.arraycopy(bArrM4721a, 0, bArr7, 1, bArrM4721a.length);
        int iM4555a = m4555a(this.f4312q, bArr7, m4555a(this.f4311p, bArr7, m4555a(this.f4303h, bArr7, m4555a(this.f4316u, bArr7, m4555a(this.f4302g, bArr7, m4555a(this.f4301f, bArr7, m4555a(this.f4300e, bArr7, m4555a(this.f4310o, bArr7, m4555a(this.f4299d, bArr7, m4555a(this.f4298c, bArr7, bArrM4721a.length + 1))))))))));
        try {
        } catch (Throwable th) {
            C1079b.m4607a(th, "Req", "buildV4Dot219");
            bArr7[iM4555a] = 0;
        }
        if (TextUtils.isEmpty(this.f4315t)) {
            bArr7[iM4555a] = 0;
            length = iM4555a + 1;
            int iM4555a2 = m4555a(this.f4319x, bArr7, m4555a(f4277K, bArr7, m4555a(f4276I, bArr7, m4555a(this.f4318w, bArr7, m4555a(this.f4317v, bArr7, length)))));
            bArr7[iM4555a2] = Byte.parseByte(this.f4320y);
            bArr7[iM4555a2 + 1] = Byte.parseByte(this.f4305j);
            int i12 = this.f4321z;
            i = i12 & 3;
            bArr7[iM4555a2 + 2] = (byte) i12;
            length2 = iM4555a2 + 3;
            int i13 = -128;
            if (i != 1 || i == 2) {
                byte[] bArrM4721a2 = C1087j.m4721a(this.f4278A.size() <= 0 ? this.f4278A.get(0).f4118a : 0, (byte[]) null);
                System.arraycopy(bArrM4721a2, 0, bArr7, length2, bArrM4721a2.length);
                int length16 = length2 + bArrM4721a2.length;
                if (i != 1) {
                    byte[] bArrM4721a3 = C1087j.m4721a(this.f4278A.size() > 0 ? this.f4278A.get(0).f4119b : 0, (byte[]) null);
                    System.arraycopy(bArrM4721a3, 0, bArr7, length16, bArrM4721a3.length);
                    int length17 = length16 + bArrM4721a3.length;
                    byte[] bArrM4721a4 = C1087j.m4721a(this.f4278A.size() > 0 ? this.f4278A.get(0).f4120c : 0, (byte[]) null);
                    System.arraycopy(bArrM4721a4, 0, bArr7, length17, bArrM4721a4.length);
                    length3 = length17 + bArrM4721a4.length;
                    byte[] bArrM4733b = C1087j.m4733b(this.f4278A.size() > 0 ? this.f4278A.get(0).f4121d : 0, (byte[]) null);
                    System.arraycopy(bArrM4733b, 0, bArr7, length3, bArrM4733b.length);
                    length4 = bArrM4733b.length;
                } else {
                    if (i == 2) {
                        byte[] bArrM4721a5 = C1087j.m4721a(this.f4278A.size() > 0 ? this.f4278A.get(0).f4125h : 0, (byte[]) null);
                        System.arraycopy(bArrM4721a5, 0, bArr7, length16, bArrM4721a5.length);
                        int length18 = length16 + bArrM4721a5.length;
                        byte[] bArrM4721a6 = C1087j.m4721a(this.f4278A.size() > 0 ? this.f4278A.get(0).f4126i : 0, (byte[]) null);
                        System.arraycopy(bArrM4721a6, 0, bArr7, length18, bArrM4721a6.length);
                        int length19 = length18 + bArrM4721a6.length;
                        byte[] bArrM4721a7 = C1087j.m4721a(this.f4278A.size() > 0 ? this.f4278A.get(0).f4127j : 0, (byte[]) null);
                        System.arraycopy(bArrM4721a7, 0, bArr7, length19, bArrM4721a7.length);
                        int length20 = length19 + bArrM4721a7.length;
                        byte[] bArrM4733b2 = C1087j.m4733b(this.f4278A.size() > 0 ? this.f4278A.get(0).f4124g : 0, (byte[]) null);
                        System.arraycopy(bArrM4733b2, 0, bArr7, length20, bArrM4733b2.length);
                        length3 = length20 + bArrM4733b2.length;
                        byte[] bArrM4733b3 = C1087j.m4733b(this.f4278A.size() > 0 ? this.f4278A.get(0).f4123f : 0, (byte[]) null);
                        System.arraycopy(bArrM4733b3, 0, bArr7, length3, bArrM4733b3.length);
                        length4 = bArrM4733b3.length;
                    }
                    i2 = this.f4278A.size() > 0 ? this.f4278A.get(0).f4128k : 0;
                    if (i2 > 127 || i2 < -128) {
                        i2 = 0;
                    }
                    bArr7[length16] = (byte) i2;
                    int i14 = length16 + 1;
                    jM4727b = this.f4278A.size() <= 0 ? (C1087j.m4727b() - this.f4278A.get(0).f4137t) / 1000 : 0L;
                    if (jM4727b > 65535) {
                        jM4727b = 65535;
                    }
                    byte[] bArrM4721a8 = C1087j.m4721a((int) (jM4727b >= 0 ? 0L : jM4727b), bArr4);
                    System.arraycopy(bArrM4721a8, 0, bArr7, i14, bArrM4721a8.length);
                    int i15 = length16 + 3;
                    if (i != 1) {
                        if (this.f4278A.size() == 0) {
                            bArr7[i15] = 0;
                            length2 = length16 + 4;
                        } else {
                            int size = this.f4278A.size();
                            bArr7[i15] = (byte) size;
                            length2 = length16 + 4;
                            int i16 = 0;
                            while (i16 < size) {
                                byte[] bArrM4721a9 = C1087j.m4721a(this.f4278A.size() > 0 ? this.f4278A.get(i16).f4120c : 0, (byte[]) null);
                                System.arraycopy(bArrM4721a9, 0, bArr7, length2, bArrM4721a9.length);
                                int length21 = length2 + bArrM4721a9.length;
                                byte[] bArrM4733b4 = C1087j.m4733b(this.f4278A.size() > 0 ? this.f4278A.get(i16).f4121d : 0, (byte[]) null);
                                System.arraycopy(bArrM4733b4, 0, bArr7, length21, bArrM4733b4.length);
                                int length22 = length21 + bArrM4733b4.length;
                                int i17 = this.f4278A.size() > 0 ? this.f4278A.get(i16).f4128k : 0;
                                if (i17 > 127 || i17 < i13) {
                                    i17 = 0;
                                }
                                bArr7[length22] = (byte) i17;
                                length2 = length22 + i11;
                                if (Double.valueOf(C1079b.f4365a).doubleValue() >= 5.2d) {
                                    long jM4727b2 = this.f4278A.size() > 0 ? (C1087j.m4727b() - this.f4278A.get(0).f4137t) / 1000 : 0L;
                                    if (jM4727b2 > 65535) {
                                        jM4727b2 = 65535;
                                    }
                                    if (jM4727b2 < 0) {
                                        jM4727b2 = 0;
                                    }
                                    byte[] bArrM4721a10 = C1087j.m4721a((int) jM4727b2, bArr4);
                                    System.arraycopy(bArrM4721a10, 0, bArr7, length2, bArrM4721a10.length);
                                    length2 += bArrM4721a10.length;
                                }
                                i16++;
                                i11 = 1;
                                i13 = -128;
                            }
                        }
                    } else if (i == 2) {
                        bArr7[i15] = 0;
                        length2 = length16 + 4;
                    } else {
                        length2 = i15;
                    }
                }
                length16 = length3 + length4;
                if (this.f4278A.size() > 0) {
                }
                if (i2 > 127) {
                    i2 = 0;
                    bArr7[length16] = (byte) i2;
                    int i142 = length16 + 1;
                    if (this.f4278A.size() <= 0) {
                    }
                    if (jM4727b > 65535) {
                    }
                    byte[] bArrM4721a82 = C1087j.m4721a((int) (jM4727b >= 0 ? 0L : jM4727b), bArr4);
                    System.arraycopy(bArrM4721a82, 0, bArr7, i142, bArrM4721a82.length);
                    int i152 = length16 + 3;
                    if (i != 1) {
                    }
                }
            }
            str = this.f4280C;
            if (str == null && (this.f4321z & 8) == 8) {
                try {
                    byte[] bytes = str.getBytes("GBK");
                    int iMin2 = Math.min(bytes.length, 60);
                    bArr7[length2] = (byte) iMin2;
                    length2++;
                    System.arraycopy(bytes, 0, bArr7, length2, iMin2);
                    i3 = length2 + iMin2;
                } catch (Exception unused) {
                    bArr7[length2] = 0;
                    i3 = length2 + 1;
                }
            } else {
                bArr7[length2] = 0;
                i3 = length2 + 1;
            }
            ArrayList<C1060d> arrayList = this.f4279B;
            int size2 = arrayList.size();
            if ((this.f4321z & 4) != 4 && size2 > 0) {
                arrayList.get(0);
                bArr7[i3] = (byte) size2;
                int i18 = 1;
                length5 = i3 + 1;
                int i19 = 0;
                while (i19 < size2) {
                    C1060d c1060d = arrayList.get(i19);
                    if (c1060d.f4129l == i18 || c1060d.f4129l == 3 || c1060d.f4129l == i10) {
                        byte b2 = (byte) c1060d.f4129l;
                        if (c1060d.f4131n) {
                            b2 = (byte) (b2 | 8);
                        }
                        bArr7[length5] = b2;
                        int i20 = length5 + 1;
                        byte[] bArrM4721a11 = C1087j.m4721a(c1060d.f4118a, bArr4);
                        System.arraycopy(bArrM4721a11, 0, bArr7, i20, bArrM4721a11.length);
                        int length23 = i20 + bArrM4721a11.length;
                        byte[] bArrM4721a12 = C1087j.m4721a(c1060d.f4119b, bArr4);
                        System.arraycopy(bArrM4721a12, 0, bArr7, length23, bArrM4721a12.length);
                        int length24 = length23 + bArrM4721a12.length;
                        byte[] bArrM4721a13 = C1087j.m4721a(c1060d.f4120c, bArr4);
                        System.arraycopy(bArrM4721a13, 0, bArr7, length24, bArrM4721a13.length);
                        length11 = length24 + bArrM4721a13.length;
                        byte[] bArrM4733b5 = C1087j.m4733b(c1060d.f4121d, bArr5);
                        System.arraycopy(bArrM4733b5, 0, bArr7, length11, bArrM4733b5.length);
                        length12 = bArrM4733b5.length;
                    } else if (c1060d.f4129l == 2) {
                        byte b3 = (byte) c1060d.f4129l;
                        if (c1060d.f4131n) {
                            b3 = (byte) (b3 | 8);
                        }
                        bArr7[length5] = b3;
                        int i21 = length5 + 1;
                        byte[] bArrM4721a14 = C1087j.m4721a(c1060d.f4118a, bArr4);
                        System.arraycopy(bArrM4721a14, 0, bArr7, i21, bArrM4721a14.length);
                        int length25 = i21 + bArrM4721a14.length;
                        byte[] bArrM4721a15 = C1087j.m4721a(c1060d.f4125h, bArr4);
                        System.arraycopy(bArrM4721a15, 0, bArr7, length25, bArrM4721a15.length);
                        int length26 = length25 + bArrM4721a15.length;
                        byte[] bArrM4721a16 = C1087j.m4721a(c1060d.f4126i, bArr4);
                        System.arraycopy(bArrM4721a16, 0, bArr7, length26, bArrM4721a16.length);
                        int length27 = length26 + bArrM4721a16.length;
                        byte[] bArrM4721a17 = C1087j.m4721a(c1060d.f4127j, bArr4);
                        System.arraycopy(bArrM4721a17, 0, bArr7, length27, bArrM4721a17.length);
                        int length28 = length27 + bArrM4721a17.length;
                        byte[] bArrM4733b6 = C1087j.m4733b(c1060d.f4124g, bArr5);
                        System.arraycopy(bArrM4733b6, 0, bArr7, length28, bArrM4733b6.length);
                        length11 = length28 + bArrM4733b6.length;
                        byte[] bArrM4733b7 = C1087j.m4733b(c1060d.f4123f, bArr5);
                        System.arraycopy(bArrM4733b7, 0, bArr7, length11, bArrM4733b7.length);
                        length12 = bArrM4733b7.length;
                    } else {
                        if (c1060d.f4129l == 5) {
                            byte b4 = (byte) c1060d.f4129l;
                            if (c1060d.f4131n) {
                                b4 = (byte) (b4 | 8);
                            }
                            bArr7[length5] = b4;
                            int i22 = length5 + 1;
                            byte[] bArrM4721a18 = C1087j.m4721a(c1060d.f4118a, bArr4);
                            System.arraycopy(bArrM4721a18, 0, bArr7, i22, bArrM4721a18.length);
                            int length29 = i22 + bArrM4721a18.length;
                            byte[] bArrM4721a19 = C1087j.m4721a(c1060d.f4119b, bArr4);
                            System.arraycopy(bArrM4721a19, 0, bArr7, length29, bArrM4721a19.length);
                            int length30 = length29 + bArrM4721a19.length;
                            byte[] bArrM4721a20 = C1087j.m4721a(c1060d.f4120c, bArr4);
                            System.arraycopy(bArrM4721a20, 0, bArr7, length30, bArrM4721a20.length);
                            int length31 = length30 + bArrM4721a20.length;
                            System.arraycopy(C1087j.m4722a(c1060d.f4122e), 0, bArr7, length31, 8);
                            length5 = length31 + 8;
                        }
                        i9 = c1060d.f4128k;
                        if (i9 <= 127 || i9 < -128) {
                            i9 = 99;
                        }
                        bArr7[length5] = (byte) i9;
                        int i23 = length5 + 1;
                        bArr2 = bArr5;
                        byte[] bArrM4721a21 = C1087j.m4721a((short) ((C1087j.m4727b() - c1060d.f4137t) / 1000), bArr4);
                        System.arraycopy(bArrM4721a21, 0, bArr7, i23, bArrM4721a21.length);
                        length5 = i23 + bArrM4721a21.length;
                        if (c1060d.f4129l != 3 || c1060d.f4129l == 4 || c1060d.f4129l == 5) {
                            bArr3 = bArr2;
                            if (Double.valueOf(C1079b.f4365a).doubleValue() >= 5.0d) {
                                int i24 = c1060d.f4132o;
                                if (i24 > 32767) {
                                    i24 = 32767;
                                }
                                byte[] bArrM4721a22 = C1087j.m4721a(i24 >= 0 ? i24 : 32767, bArr4);
                                System.arraycopy(bArrM4721a22, 0, bArr7, length5, bArrM4721a22.length);
                                length5 += bArrM4721a22.length;
                                if (Double.valueOf(C1079b.f4365a).doubleValue() >= 5.3d) {
                                    byte[] bArrM4733b8 = C1087j.m4733b(c1060d.f4133p, bArr3);
                                    System.arraycopy(bArrM4733b8, 0, bArr7, length5, bArrM4733b8.length);
                                    length13 = length5 + bArrM4733b8.length;
                                    byte[] bArrM4733b9 = C1087j.m4733b(c1060d.f4134q, bArr3);
                                    System.arraycopy(bArrM4733b9, 0, bArr7, length13, bArrM4733b9.length);
                                    length14 = bArrM4733b9.length;
                                    length5 = length13 + length14;
                                }
                            }
                        } else if (c1060d.f4129l != 1 || Double.valueOf(C1079b.f4365a).doubleValue() < 5.3d) {
                            bArr3 = bArr2;
                        } else {
                            int i25 = c1060d.f4132o;
                            if (i25 > 32767) {
                                i25 = 32767;
                            }
                            byte[] bArrM4721a23 = C1087j.m4721a(i25 >= 0 ? i25 : 32767, bArr4);
                            System.arraycopy(bArrM4721a23, 0, bArr7, length5, bArrM4721a23.length);
                            int length32 = length5 + bArrM4721a23.length;
                            bArr3 = bArr2;
                            byte[] bArrM4733b10 = C1087j.m4733b(c1060d.f4133p, bArr3);
                            System.arraycopy(bArrM4733b10, 0, bArr7, length32, bArrM4733b10.length);
                            length13 = length32 + bArrM4733b10.length;
                            byte[] bArrM4733b11 = C1087j.m4733b(c1060d.f4134q, bArr3);
                            System.arraycopy(bArrM4733b11, 0, bArr7, length13, bArrM4733b11.length);
                            length14 = bArrM4733b11.length;
                            length5 = length13 + length14;
                        }
                        i19++;
                        bArr5 = bArr3;
                        i10 = 4;
                        i18 = 1;
                    }
                    length5 = length11 + length12;
                    i9 = c1060d.f4128k;
                    if (i9 <= 127) {
                        i9 = 99;
                    }
                    bArr7[length5] = (byte) i9;
                    int i232 = length5 + 1;
                    bArr2 = bArr5;
                    byte[] bArrM4721a212 = C1087j.m4721a((short) ((C1087j.m4727b() - c1060d.f4137t) / 1000), bArr4);
                    System.arraycopy(bArrM4721a212, 0, bArr7, i232, bArrM4721a212.length);
                    length5 = i232 + bArrM4721a212.length;
                    if (c1060d.f4129l != 3) {
                        bArr3 = bArr2;
                        if (Double.valueOf(C1079b.f4365a).doubleValue() >= 5.0d) {
                        }
                    }
                    i19++;
                    bArr5 = bArr3;
                    i10 = 4;
                    i18 = 1;
                }
                bArr = bArr5;
                b = 1;
            } else {
                bArr = bArr5;
                bArr7[i3] = 0;
                b = 1;
                length5 = i3 + 1;
            }
            if (!TextUtils.isEmpty(this.f4281D) || this.f4281D.length() == 0) {
                bArr7[length5] = 0;
                i4 = 1;
                length6 = length5 + 1;
            } else {
                bArr7[length5] = b;
                length6 = length5 + 1;
                try {
                    String[] strArrSplit = this.f4281D.split(",");
                    byte[] bArrM4558a = m4558a(strArrSplit[0]);
                    System.arraycopy(bArrM4558a, 0, bArr7, length6, bArrM4558a.length);
                    length6 += bArrM4558a.length;
                    try {
                        byte[] bytes2 = strArrSplit[2].getBytes("GBK");
                        int length33 = bytes2.length;
                        if (length33 > 127) {
                            length33 = WorkQueueKt.MASK;
                        }
                        bArr7[length6] = (byte) length33;
                        length6++;
                        System.arraycopy(bytes2, 0, bArr7, length6, length33);
                        i8 = length6 + length33;
                    } catch (Throwable th2) {
                        C1079b.m4607a(th2, "Req", "buildV4Dot214");
                        bArr7[length6] = 0;
                        i8 = length6 + 1;
                    }
                    int i26 = Integer.parseInt(strArrSplit[1]);
                    if (i26 > 127 || i26 < -128) {
                        i26 = 0;
                    }
                    bArr7[i8] = Byte.parseByte(String.valueOf(i26));
                    length6 = i8 + 1;
                    if (Double.valueOf(C1079b.f4365a).doubleValue() >= 5.2d) {
                        byte[] bArrM4721a24 = C1087j.m4721a(this.f4290O, bArr4);
                        System.arraycopy(bArrM4721a24, 0, bArr7, length6, bArrM4721a24.length);
                        length6 += bArrM4721a24.length;
                    }
                } catch (Throwable th3) {
                    C1079b.m4607a(th3, "Req", "buildV4Dot216");
                    byte[] bArrM4558a2 = m4558a("00:00:00:00:00:00");
                    System.arraycopy(bArrM4558a2, 0, bArr7, length6, bArrM4558a2.length);
                    int length34 = length6 + bArrM4558a2.length;
                    bArr7[length34] = 0;
                    bArr7[length34 + 1] = Byte.parseByte(WXInstanceApm.VALUE_ERROR_CODE_DEFAULT);
                    length6 = length34 + 2;
                }
                i4 = 1;
            }
            ArrayList<C0862ns> arrayList2 = this.f4282E;
            iMin = Math.min(arrayList2.size(), 25);
            if (iMin != 0) {
                bArr7[length6] = 0;
                length7 = length6 + i4;
            } else {
                bArr7[length6] = (byte) iMin;
                int length35 = length6 + i4;
                boolean z = C1087j.m4736c() >= 17;
                long jM4727b3 = z ? C1087j.m4727b() / 1000 : 0L;
                for (int i27 = 0; i27 < iMin; i27++) {
                    C0862ns c0862ns = arrayList2.get(i27);
                    byte[] bArrM4558a3 = m4558a(C0862ns.m3540a(c0862ns.f2613a));
                    System.arraycopy(bArrM4558a3, 0, bArr7, length35, bArrM4558a3.length);
                    int length36 = length35 + bArrM4558a3.length;
                    try {
                        byte[] bytes3 = c0862ns.f2614b.getBytes("GBK");
                        bArr7[length36] = (byte) bytes3.length;
                        length36++;
                        System.arraycopy(bytes3, 0, bArr7, length36, bytes3.length);
                        length8 = length36 + bytes3.length;
                        i5 = 1;
                    } catch (Exception unused2) {
                        bArr7[length36] = 0;
                        i5 = 1;
                        length8 = length36 + 1;
                    }
                    int i28 = c0862ns.f2615c;
                    if (i28 > 127 || i28 < -128) {
                        i28 = 0;
                    }
                    bArr7[length8] = Byte.parseByte(String.valueOf(i28));
                    int i29 = length8 + i5;
                    if (!z || (i6 = (int) (jM4727b3 - (c0862ns.f2618f / 1000))) < 0) {
                        i6 = 0;
                    }
                    if (i6 > 65535) {
                        i6 = 65535;
                    }
                    byte[] bArrM4721a25 = C1087j.m4721a(i6, bArr4);
                    System.arraycopy(bArrM4721a25, 0, bArr7, i29, bArrM4721a25.length);
                    int length37 = i29 + bArrM4721a25.length;
                    byte[] bArrM4721a26 = C1087j.m4721a(c0862ns.f2616d, bArr4);
                    System.arraycopy(bArrM4721a26, 0, bArr7, length37, bArrM4721a26.length);
                    length35 = length37 + bArrM4721a26.length;
                }
                byte[] bArrM4721a27 = C1087j.m4721a(Integer.parseInt(this.f4283F), bArr4);
                System.arraycopy(bArrM4721a27, 0, bArr7, length35, bArrM4721a27.length);
                length7 = length35 + bArrM4721a27.length;
            }
            bArr7[length7] = 0;
            int i30 = length7 + 1;
            try {
                str2 = this.f4284G;
            } catch (Throwable unused3) {
                bArr7[i30] = 0;
                length9 = i30 + 1;
            }
            if (str2 != null) {
                bArr7[i30] = 0;
                i7 = 2;
            } else {
                byte[] bytes4 = str2.getBytes("GBK");
                if (bytes4.length > 127) {
                    bytes4 = null;
                }
                if (bytes4 == null) {
                    bArr7[i30] = 0;
                    i7 = 2;
                } else {
                    bArr7[i30] = (byte) bytes4.length;
                    int i31 = length7 + 2;
                    System.arraycopy(bytes4, 0, bArr7, i31, bytes4.length);
                    length9 = i31 + bytes4.length;
                    i7 = 2;
                    byte[] bArrM4721a28 = new byte[i7];
                    // fill-array-data instruction
                    bArrM4721a28[0] = 0;
                    bArrM4721a28[1] = 0;
                    zIsEmpty = TextUtils.isEmpty(this.f4286J);
                    if (!zIsEmpty) {
                        bArrM4721a28 = C1087j.m4721a(this.f4286J.length(), bArr4);
                    }
                    System.arraycopy(bArrM4721a28, 0, bArr7, length9, 2);
                    int length38 = length9 + 2;
                    if (!zIsEmpty) {
                        try {
                            byte[] bytes5 = this.f4286J.getBytes("GBK");
                            System.arraycopy(bytes5, 0, bArr7, length38, bytes5.length);
                            length38 += bytes5.length;
                        } catch (Throwable unused4) {
                        }
                    }
                    int i32 = 2;
                    System.arraycopy(C1087j.m4721a(0, bArr4), 0, bArr7, length38, i32);
                    int i33 = length38 + i32;
                    byte[] bArr8 = new byte[i32];
                    // fill-array-data instruction
                    bArr8[0] = 0;
                    bArr8[1] = 0;
                    System.arraycopy(bArr8, 0, bArr7, i33, i32);
                    int i34 = i33 + i32;
                    byte[] bArr9 = this.f4285H;
                    length10 = bArr9 != null ? bArr9.length : 0;
                    byte[] bArrM4721a29 = C1087j.m4721a(length10, (byte[]) null);
                    System.arraycopy(bArrM4721a29, 0, bArr7, i34, bArrM4721a29.length);
                    int length39 = i34 + bArrM4721a29.length;
                    if (length10 > 0) {
                        byte[] bArr10 = this.f4285H;
                        System.arraycopy(bArr10, 0, bArr7, length39, bArr10.length);
                        length39 += this.f4285H.length;
                    }
                    if (Double.valueOf(C1079b.f4365a).doubleValue() >= 5.0d) {
                        List<C1060d> list = this.f4295T;
                        int size3 = list != null ? list.size() : 0;
                        bArr7[length39] = (byte) size3;
                        int i35 = length39 + 1;
                        byte[] bArr11 = new byte[i35];
                        System.arraycopy(bArr7, 0, bArr11, 0, i35);
                        if (size3 > 0) {
                            try {
                                int length40 = i35;
                                for (C1060d c1060d2 : this.f4295T) {
                                    if (c1060d2.f4129l == 1 || c1060d2.f4129l == 3 || c1060d2.f4129l == 4) {
                                        byte b5 = (byte) c1060d2.f4129l;
                                        if (c1060d2.f4131n) {
                                            b5 = (byte) (b5 | 8);
                                        }
                                        bArr7[length40] = b5;
                                        int i36 = length40 + 1;
                                        byte[] bArrM4721a30 = C1087j.m4721a(c1060d2.f4120c, bArr4);
                                        System.arraycopy(bArrM4721a30, 0, bArr7, i36, bArrM4721a30.length);
                                        int length41 = i36 + bArrM4721a30.length;
                                        byte[] bArrM4733b12 = C1087j.m4733b(c1060d2.f4121d, bArr);
                                        System.arraycopy(bArrM4733b12, 0, bArr7, length41, bArrM4733b12.length);
                                        length40 = length41 + bArrM4733b12.length;
                                    } else if (c1060d2.f4129l == 2) {
                                        byte b6 = (byte) c1060d2.f4129l;
                                        if (c1060d2.f4131n) {
                                            b6 = (byte) (b6 | 8);
                                        }
                                        bArr7[length40] = b6;
                                        int i37 = length40 + 1;
                                        byte[] bArrM4721a31 = C1087j.m4721a(c1060d2.f4125h, bArr4);
                                        System.arraycopy(bArrM4721a31, 0, bArr7, i37, bArrM4721a31.length);
                                        int length42 = i37 + bArrM4721a31.length;
                                        byte[] bArrM4721a32 = C1087j.m4721a(c1060d2.f4126i, bArr4);
                                        System.arraycopy(bArrM4721a32, 0, bArr7, length42, bArrM4721a32.length);
                                        int length43 = length42 + bArrM4721a32.length;
                                        byte[] bArrM4721a33 = C1087j.m4721a(c1060d2.f4127j, bArr4);
                                        System.arraycopy(bArrM4721a33, 0, bArr7, length43, bArrM4721a33.length);
                                        length40 = length43 + bArrM4721a33.length;
                                    } else if (c1060d2.f4129l == 5) {
                                        byte b7 = (byte) c1060d2.f4129l;
                                        if (c1060d2.f4131n) {
                                            b7 = (byte) (b7 | 8);
                                        }
                                        bArr7[length40] = b7;
                                        int i38 = length40 + 1;
                                        byte[] bArrM4721a34 = C1087j.m4721a(c1060d2.f4120c, bArr4);
                                        System.arraycopy(bArrM4721a34, 0, bArr7, i38, bArrM4721a34.length);
                                        int length44 = i38 + bArrM4721a34.length;
                                        System.arraycopy(C1087j.m4722a(c1060d2.f4122e), 0, bArr7, length44, 8);
                                        length40 = length44 + 8;
                                    }
                                    byte[] bArrM4721a35 = C1087j.m4721a((short) ((C1087j.m4727b() - c1060d2.f4137t) / 1000), bArr4);
                                    System.arraycopy(bArrM4721a35, 0, bArr7, length40, bArrM4721a35.length);
                                    length40 += bArrM4721a35.length;
                                }
                                i35 = length40;
                            } catch (Throwable unused5) {
                                System.arraycopy(bArr11, 0, bArr7, 0, i35);
                                bArr7[length39] = 0;
                            }
                        }
                        length39 = m4555a(this.f4288M, bArr7, i35);
                    }
                    if (Double.valueOf(C1079b.f4365a).doubleValue() >= 5.2d) {
                        List<C1062f> list2 = this.f4294S;
                        int size4 = list2 == null ? 0 : list2.size();
                        bArr7[length39] = (byte) size4;
                        length39++;
                        if (size4 > 0) {
                            for (C1062f c1062f : this.f4294S) {
                                int iCurrentTimeMillis = ((int) (System.currentTimeMillis() - c1062f.f4167d)) / 1000;
                                if (iCurrentTimeMillis > 65535) {
                                    iCurrentTimeMillis = 65535;
                                }
                                System.arraycopy(C1087j.m4721a(iCurrentTimeMillis, bArr4), 0, bArr7, length39, 2);
                                System.arraycopy(C1087j.m4733b((int) Math.round(c1062f.f4166c * 1.0E7d), bArr), 0, bArr7, length39 + 2, 4);
                                System.arraycopy(C1087j.m4733b((int) Math.round(c1062f.f4165b * 1.0E7d), bArr), 0, bArr7, length39 + 6, 4);
                                int i39 = length39 + 10;
                                float f = c1062f.f4168e;
                                if (f > 65535.0f) {
                                    f = 65535.0f;
                                }
                                System.arraycopy(C1087j.m4721a((int) f, bArr4), 0, bArr7, i39, 2);
                                System.arraycopy(C1087j.m4721a((short) ((c1062f.f4171h | (c1062f.f4164a << 13) | (c1062f.f4170g << 6)) & 65535), bArr4), 0, bArr7, length39 + 12, 2);
                                length39 += 14;
                            }
                        }
                    }
                    if (Double.valueOf(C1079b.f4365a).doubleValue() >= 5.3d) {
                        length39 = m4555a(this.f4289N, bArr7, length39);
                    }
                    byte[] bArr12 = new byte[length39];
                    System.arraycopy(bArr7, 0, bArr12, 0, length39);
                    CRC32 crc32 = new CRC32();
                    crc32.update(bArr12);
                    byte[] bArrM4722a = C1087j.m4722a(crc32.getValue());
                    byte[] bArr13 = new byte[length39 + 8];
                    System.arraycopy(bArr12, 0, bArr13, 0, length39);
                    System.arraycopy(bArrM4722a, 0, bArr13, length39, 8);
                    return bArr13;
                }
            }
            length9 = length7 + i7;
            byte[] bArrM4721a282 = new byte[i7];
            // fill-array-data instruction
            bArrM4721a282[0] = 0;
            bArrM4721a282[1] = 0;
            zIsEmpty = TextUtils.isEmpty(this.f4286J);
            if (!zIsEmpty) {
            }
            System.arraycopy(bArrM4721a282, 0, bArr7, length9, 2);
            int length382 = length9 + 2;
            if (!zIsEmpty) {
            }
            int i322 = 2;
            System.arraycopy(C1087j.m4721a(0, bArr4), 0, bArr7, length382, i322);
            int i332 = length382 + i322;
            byte[] bArr82 = new byte[i322];
            // fill-array-data instruction
            bArr82[0] = 0;
            bArr82[1] = 0;
            System.arraycopy(bArr82, 0, bArr7, i332, i322);
            int i342 = i332 + i322;
            byte[] bArr92 = this.f4285H;
            if (bArr92 != null) {
            }
            byte[] bArrM4721a292 = C1087j.m4721a(length10, (byte[]) null);
            System.arraycopy(bArrM4721a292, 0, bArr7, i342, bArrM4721a292.length);
            int length392 = i342 + bArrM4721a292.length;
            if (length10 > 0) {
            }
            if (Double.valueOf(C1079b.f4365a).doubleValue() >= 5.0d) {
            }
            if (Double.valueOf(C1079b.f4365a).doubleValue() >= 5.2d) {
            }
            if (Double.valueOf(C1079b.f4365a).doubleValue() >= 5.3d) {
            }
            byte[] bArr122 = new byte[length392];
            System.arraycopy(bArr7, 0, bArr122, 0, length392);
            CRC32 crc322 = new CRC32();
            crc322.update(bArr122);
            byte[] bArrM4722a2 = C1087j.m4722a(crc322.getValue());
            byte[] bArr132 = new byte[length392 + 8];
            System.arraycopy(bArr122, 0, bArr132, 0, length392);
            System.arraycopy(bArrM4722a2, 0, bArr132, length392, 8);
            return bArr132;
        }
        byte[] bArrM4558a4 = m4558a(this.f4315t);
        bArr7[iM4555a] = (byte) bArrM4558a4.length;
        int i40 = iM4555a + 1;
        System.arraycopy(bArrM4558a4, 0, bArr7, i40, bArrM4558a4.length);
        length = i40 + bArrM4558a4.length;
        int iM4555a22 = m4555a(this.f4319x, bArr7, m4555a(f4277K, bArr7, m4555a(f4276I, bArr7, m4555a(this.f4318w, bArr7, m4555a(this.f4317v, bArr7, length)))));
        bArr7[iM4555a22] = Byte.parseByte(this.f4320y);
        bArr7[iM4555a22 + 1] = Byte.parseByte(this.f4305j);
        int i122 = this.f4321z;
        i = i122 & 3;
        bArr7[iM4555a22 + 2] = (byte) i122;
        length2 = iM4555a22 + 3;
        int i132 = -128;
        if (i != 1) {
            byte[] bArrM4721a210 = C1087j.m4721a(this.f4278A.size() <= 0 ? this.f4278A.get(0).f4118a : 0, (byte[]) null);
            System.arraycopy(bArrM4721a210, 0, bArr7, length2, bArrM4721a210.length);
            int length162 = length2 + bArrM4721a210.length;
            if (i != 1) {
            }
            length162 = length3 + length4;
            if (this.f4278A.size() > 0) {
            }
            if (i2 > 127) {
            }
        }
        str = this.f4280C;
        if (str == null) {
            bArr7[length2] = 0;
            i3 = length2 + 1;
        }
        ArrayList<C1060d> arrayList3 = this.f4279B;
        int size22 = arrayList3.size();
        if ((this.f4321z & 4) != 4) {
            bArr = bArr5;
            bArr7[i3] = 0;
            b = 1;
            length5 = i3 + 1;
        }
        if (!TextUtils.isEmpty(this.f4281D)) {
            bArr7[length5] = 0;
            i4 = 1;
            length6 = length5 + 1;
        }
        ArrayList<C0862ns> arrayList22 = this.f4282E;
        iMin = Math.min(arrayList22.size(), 25);
        if (iMin != 0) {
        }
        bArr7[length7] = 0;
        int i302 = length7 + 1;
        str2 = this.f4284G;
        if (str2 != null) {
        }
        length9 = length7 + i7;
        byte[] bArrM4721a2822 = new byte[i7];
        // fill-array-data instruction
        bArrM4721a2822[0] = 0;
        bArrM4721a2822[1] = 0;
        zIsEmpty = TextUtils.isEmpty(this.f4286J);
        if (!zIsEmpty) {
        }
        System.arraycopy(bArrM4721a2822, 0, bArr7, length9, 2);
        int length3822 = length9 + 2;
        if (!zIsEmpty) {
        }
        int i3222 = 2;
        System.arraycopy(C1087j.m4721a(0, bArr4), 0, bArr7, length3822, i3222);
        int i3322 = length3822 + i3222;
        byte[] bArr822 = new byte[i3222];
        // fill-array-data instruction
        bArr822[0] = 0;
        bArr822[1] = 0;
        System.arraycopy(bArr822, 0, bArr7, i3322, i3222);
        int i3422 = i3322 + i3222;
        byte[] bArr922 = this.f4285H;
        if (bArr922 != null) {
        }
        byte[] bArrM4721a2922 = C1087j.m4721a(length10, (byte[]) null);
        System.arraycopy(bArrM4721a2922, 0, bArr7, i3422, bArrM4721a2922.length);
        int length3922 = i3422 + bArrM4721a2922.length;
        if (length10 > 0) {
        }
        if (Double.valueOf(C1079b.f4365a).doubleValue() >= 5.0d) {
        }
        if (Double.valueOf(C1079b.f4365a).doubleValue() >= 5.2d) {
        }
        if (Double.valueOf(C1079b.f4365a).doubleValue() >= 5.3d) {
        }
        byte[] bArr1222 = new byte[length3922];
        System.arraycopy(bArr7, 0, bArr1222, 0, length3922);
        CRC32 crc3222 = new CRC32();
        crc3222.update(bArr1222);
        byte[] bArrM4722a22 = C1087j.m4722a(crc3222.getValue());
        byte[] bArr1322 = new byte[length3922 + 8];
        System.arraycopy(bArr1222, 0, bArr1322, 0, length3922);
        System.arraycopy(bArrM4722a22, 0, bArr1322, length3922, 8);
        return bArr1322;
    }

    /* JADX WARN: Removed duplicated region for block: B:6:0x000f A[Catch: all -> 0x003e, TryCatch #0 {all -> 0x003e, blocks: (B:4:0x000c, B:10:0x001c, B:12:0x001f, B:14:0x0028, B:15:0x0030, B:6:0x000f, B:8:0x0014), top: B:20:0x000c }] */
    /* JADX INFO: renamed from: a */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private byte[] m4558a(String str) {
        String[] strArrSplit = str.split(":");
        byte[] bArr = new byte[6];
        if (strArrSplit != null) {
            try {
                if (strArrSplit.length != 6) {
                    strArrSplit = new String[6];
                    for (int i = 0; i < 6; i++) {
                        strArrSplit[i] = WXInstanceApm.VALUE_ERROR_CODE_DEFAULT;
                    }
                }
            } catch (Throwable th) {
                C1079b.m4607a(th, "Req", "getMacBa ".concat(String.valueOf(str)));
                return m4558a("00:00:00:00:00:00");
            }
        }
        for (int i2 = 0; i2 < strArrSplit.length; i2++) {
            if (strArrSplit[i2].length() > 2) {
                strArrSplit[i2] = strArrSplit[i2].substring(0, 2);
            }
            bArr[i2] = (byte) Integer.parseInt(strArrSplit[i2], 16);
        }
        return bArr;
    }

    /* JADX INFO: renamed from: b */
    private void m4559b() {
        String[] strArr = {this.f4296a, this.f4298c, this.f4299d, this.f4300e, this.f4301f, this.f4302g, this.f4303h, this.f4304i, this.f4307l, this.f4308m, this.f4309n, this.f4310o, this.f4311p, this.f4312q, this.f4313r, this.f4314s, this.f4315t, this.f4316u, this.f4317v, this.f4318w, this.f4319x, this.f4281D, this.f4283F, this.f4284G, f4276I, this.f4288M, this.f4289N};
        for (int i = 0; i < 27; i++) {
            if (TextUtils.isEmpty(strArr[i])) {
                strArr[i] = "";
            }
        }
        if (TextUtils.isEmpty(this.f4305j)) {
            this.f4305j = WXInstanceApm.VALUE_ERROR_CODE_DEFAULT;
        } else if (!WXInstanceApm.VALUE_ERROR_CODE_DEFAULT.equals(this.f4305j) && !ExifInterface.GPS_MEASUREMENT_2D.equals(this.f4305j)) {
            this.f4305j = WXInstanceApm.VALUE_ERROR_CODE_DEFAULT;
        }
        if (TextUtils.isEmpty(this.f4306k)) {
            this.f4306k = WXInstanceApm.VALUE_ERROR_CODE_DEFAULT;
        } else if (!WXInstanceApm.VALUE_ERROR_CODE_DEFAULT.equals(this.f4306k) && !"1".equals(this.f4306k)) {
            this.f4306k = WXInstanceApm.VALUE_ERROR_CODE_DEFAULT;
        }
        if (TextUtils.isEmpty(this.f4320y)) {
            this.f4320y = WXInstanceApm.VALUE_ERROR_CODE_DEFAULT;
        } else if (!"1".equals(this.f4320y) && !ExifInterface.GPS_MEASUREMENT_2D.equals(this.f4320y)) {
            this.f4320y = WXInstanceApm.VALUE_ERROR_CODE_DEFAULT;
        }
        if (!C1061e.m4361a(this.f4321z)) {
            this.f4321z = 0;
        }
        if (this.f4285H == null) {
            this.f4285H = new byte[0];
        }
    }

    /* JADX INFO: renamed from: a */
    public final void m4560a(Context context, boolean z, boolean z2, C1061e c1061e, C1067k c1067k, ConnectivityManager connectivityManager, String str, C1063g c1063g) {
        String str2;
        String str3;
        String str4;
        NetworkInfo activeNetworkInfo;
        String strM4710a;
        String str5;
        ArrayList<C0862ns> arrayList;
        String strM2415f = C0716ih.m2415f(context);
        int iM4741d = C1087j.m4741d();
        this.f4286J = str;
        this.f4294S = null;
        if (z2) {
            str2 = "api_serverSDK_130905";
            str3 = "S128DF1572465B890OE3F7A13167KLEI";
        } else {
            str2 = "UC_nlp_20131029";
            str3 = "BKZCHMBBSSUK7U8GLUKHBB56CCFF78U";
        }
        String str6 = str3;
        String str7 = str2;
        StringBuilder sb = new StringBuilder();
        int iM4392g = c1061e.m4392g();
        int iM4393h = c1061e.m4393h();
        TelephonyManager telephonyManagerM4394i = c1061e.m4394i();
        ArrayList<C1060d> arrayListM4387c = c1061e.m4387c();
        ArrayList<C1060d> arrayListM4389d = c1061e.m4389d();
        ArrayList<C0862ns> arrayListM4450e = c1067k.m4450e();
        String str8 = iM4393h == 2 ? "1" : WXInstanceApm.VALUE_ERROR_CODE_DEFAULT;
        if (telephonyManagerM4394i != null) {
            if (TextUtils.isEmpty(C1079b.f4371g)) {
                try {
                    C1079b.f4371g = C0720il.m2534k();
                } catch (Throwable th) {
                    C1079b.m4607a(th, "Aps", "getApsReq part4");
                }
            }
            str4 = "1";
            if (TextUtils.isEmpty(C1079b.f4371g) && Build.VERSION.SDK_INT < 29) {
                C1079b.f4371g = "888888888888888";
            }
            if (TextUtils.isEmpty(C1079b.f4372h)) {
                try {
                    C1079b.f4372h = C0720il.m2539n();
                } catch (SecurityException unused) {
                } catch (Throwable th2) {
                    C1079b.m4607a(th2, "Aps", "getApsReq part2");
                }
            }
            if (TextUtils.isEmpty(C1079b.f4372h) && Build.VERSION.SDK_INT < 29) {
                C1079b.f4372h = "888888888888888";
            }
        } else {
            str4 = "1";
        }
        try {
            activeNetworkInfo = connectivityManager.getActiveNetworkInfo();
        } catch (Throwable th3) {
            C1079b.m4607a(th3, "Aps", "getApsReq part");
            activeNetworkInfo = null;
        }
        boolean zM4445a = c1067k.m4445a(connectivityManager);
        if (C1087j.m4705a(activeNetworkInfo) != -1) {
            strM4710a = C1087j.m4710a(connectivityManager);
            str5 = zM4445a ? ExifInterface.GPS_MEASUREMENT_2D : str4;
        } else {
            strM4710a = "";
            str5 = strM4710a;
        }
        if ((iM4392g & 4) == 4 && !arrayListM4389d.isEmpty()) {
            this.f4279B.clear();
            this.f4279B.addAll(arrayListM4389d);
        } else {
            this.f4279B.clear();
        }
        this.f4278A.clear();
        this.f4278A.addAll(arrayListM4387c);
        StringBuilder sb2 = new StringBuilder();
        if (c1067k.m4457l()) {
            if (zM4445a) {
                C1066j c1066jM4459n = c1067k.m4459n();
                if (C1067k.m4429a(c1066jM4459n)) {
                    sb2.append(c1066jM4459n.m4421a());
                    sb2.append(",");
                    int iM4423c = c1066jM4459n.m4423c();
                    if (iM4423c < -128 || iM4423c > 127) {
                        iM4423c = 0;
                    }
                    sb2.append(iM4423c);
                    sb2.append(",");
                    String strM4422b = c1066jM4459n.m4422b();
                    if (strM4422b.getBytes("UTF-8").length >= 32) {
                        strM4422b = "unkwn";
                    }
                    sb2.append(strM4422b.replace("*", Operators.DOT_STR));
                }
            }
            if (arrayListM4450e != null && (arrayList = this.f4282E) != null) {
                arrayList.clear();
                this.f4282E.addAll(arrayListM4450e);
            }
        } else {
            c1067k.m4452g();
            ArrayList<C0862ns> arrayList2 = this.f4282E;
            if (arrayList2 != null) {
                arrayList2.clear();
            }
        }
        this.f4297b = (short) 0;
        if (!z) {
            this.f4297b = (short) 2;
        }
        this.f4298c = str7;
        this.f4299d = str6;
        this.f4301f = Build.MODEL;
        this.f4302g = WXEnvironment.f4644OS + Build.VERSION.RELEASE;
        this.f4303h = C1087j.m4729b(context);
        this.f4304i = str8;
        this.f4305j = WXInstanceApm.VALUE_ERROR_CODE_DEFAULT;
        this.f4306k = WXInstanceApm.VALUE_ERROR_CODE_DEFAULT;
        this.f4307l = WXInstanceApm.VALUE_ERROR_CODE_DEFAULT;
        this.f4308m = WXInstanceApm.VALUE_ERROR_CODE_DEFAULT;
        this.f4309n = WXInstanceApm.VALUE_ERROR_CODE_DEFAULT;
        this.f4310o = strM2415f;
        this.f4311p = C1079b.f4371g;
        this.f4312q = C1079b.f4372h;
        this.f4314s = String.valueOf(iM4741d);
        this.f4315t = C1087j.m4753i(context);
        this.f4317v = "6.4.5";
        this.f4318w = null;
        this.f4316u = "";
        this.f4319x = strM4710a;
        this.f4320y = str5;
        this.f4321z = iM4392g;
        this.f4280C = c1061e.m4397l();
        this.f4283F = C1067k.m4432q();
        this.f4281D = sb2.toString();
        this.f4290O = (int) ((C1087j.m4727b() - c1067k.m4462r()) / 1000);
        try {
            if (TextUtils.isEmpty(f4276I)) {
                f4276I = C0720il.m2524f(context);
            }
        } catch (Throwable unused2) {
        }
        try {
            if (TextUtils.isEmpty(f4277K)) {
                f4277K = C0720il.m2507a(context);
            }
        } catch (Throwable unused3) {
        }
        try {
            if (TextUtils.isEmpty(this.f4288M)) {
                this.f4288M = C0720il.m2523f();
            }
        } catch (Throwable unused4) {
        }
        try {
            if (TextUtils.isEmpty(this.f4289N)) {
                this.f4289N = C0720il.m2522e(context);
            }
        } catch (Throwable unused5) {
        }
        try {
            this.f4294S = c1063g.m4412a(this.f4279B, this.f4282E);
            m4557a(this.f4278A, this.f4279B);
        } catch (Throwable th4) {
            th4.printStackTrace();
        }
        sb.delete(0, sb.length());
        sb2.delete(0, sb2.length());
    }

    /* JADX INFO: renamed from: a */
    private void m4557a(ArrayList<C1060d> arrayList, ArrayList<C1060d> arrayList2) {
        if (arrayList2 != null && arrayList2.size() > 0) {
            for (C1060d c1060d : arrayList2) {
                if (c1060d.f4135r && c1060d.f4131n) {
                    m4556a(c1060d, this.f4295T);
                    return;
                }
            }
        }
        if (arrayList == null || arrayList.size() <= 0) {
            return;
        }
        m4556a(arrayList.get(0), this.f4295T);
    }

    /* JADX INFO: renamed from: a */
    private static void m4556a(C1060d c1060d, List<C1060d> list) {
        if (c1060d == null || list == null) {
            return;
        }
        int size = list.size();
        if (size == 0) {
            list.add(c1060d);
            return;
        }
        int i = -1;
        long jMin = Long.MAX_VALUE;
        int i2 = 0;
        int i3 = -1;
        while (true) {
            if (i2 >= size) {
                i = i3;
                break;
            }
            C1060d c1060d2 = list.get(i2);
            if (c1060d.m4350c() != null && c1060d.m4350c().equals(c1060d2.m4350c())) {
                if (c1060d.f4136s != c1060d2.f4136s) {
                    c1060d2.f4137t = c1060d.f4137t;
                    c1060d2.f4136s = c1060d.f4136s;
                }
            } else {
                jMin = Math.min(jMin, c1060d2.f4137t);
                if (jMin == c1060d2.f4137t) {
                    i3 = i2;
                }
                i2++;
            }
        }
        if (i >= 0) {
            if (size < 3) {
                list.add(c1060d);
            } else {
                if (c1060d.f4137t <= jMin || i >= size) {
                    return;
                }
                list.remove(i);
                list.add(c1060d);
            }
        }
    }

    /* JADX INFO: renamed from: a */
    private static int m4555a(String str, byte[] bArr, int i) {
        try {
        } catch (Throwable th) {
            C1079b.m4607a(th, "Req", "copyContentWithByteLen");
            bArr[i] = 0;
        }
        if (TextUtils.isEmpty(str)) {
            bArr[i] = 0;
            return i + 1;
        }
        byte[] bytes = str.getBytes("GBK");
        int length = bytes.length;
        if (length > 127) {
            length = WorkQueueKt.MASK;
        }
        bArr[i] = (byte) length;
        int i2 = i + 1;
        System.arraycopy(bytes, 0, bArr, i2, length);
        return i2 + length;
    }
}
