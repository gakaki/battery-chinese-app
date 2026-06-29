package com.getui.gtc.f;

import com.getui.gtc.api.OnDycEnableChangedListener;
import com.taobao.weex.performance.WXInstanceApm;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.concurrent.atomic.AtomicBoolean;

/* JADX INFO: loaded from: classes2.dex */
public final class b {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final b f523c = new b();
    public final List<OnDycEnableChangedListener> a = new ArrayList();
    public final AtomicBoolean b = new AtomicBoolean(false);

    private b() {
    }

    public static b a() {
        return f523c;
    }

    public static String a(Map<String, Boolean> map) {
        StringBuilder sb = new StringBuilder();
        String[] strArr = {"dim-2-1-21-5", "dim-2-1-21-3", "dim-2-1-21-1", "dim-2-1-21-2"};
        for (int i = 0; i < 4; i++) {
            Boolean bool = map.get(strArr[i]);
            sb.append((bool == null || !bool.booleanValue()) ? WXInstanceApm.VALUE_ERROR_CODE_DEFAULT : "1");
        }
        return sb.toString();
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    /* JADX WARN: Removed duplicated region for block: B:163:0x02d5 A[Catch: all -> 0x02c1, TryCatch #0 {all -> 0x02c1, blocks: (B:13:0x0077, B:15:0x007f, B:16:0x0084, B:19:0x008e, B:20:0x0093, B:22:0x009b, B:23:0x00a0, B:26:0x00ab, B:29:0x00b6, B:32:0x00c1, B:35:0x00cc, B:38:0x00d7, B:69:0x014e, B:41:0x00e1, B:44:0x00ec, B:47:0x00f7, B:50:0x0102, B:52:0x010a, B:53:0x010f, B:55:0x0117, B:56:0x011a, B:57:0x011f, B:60:0x012b, B:63:0x0137, B:66:0x0143, B:68:0x014b, B:70:0x0153, B:73:0x015f, B:75:0x0167, B:76:0x016a, B:77:0x016f, B:80:0x0178, B:82:0x0180, B:83:0x0185, B:86:0x0191, B:88:0x0199, B:89:0x019e, B:91:0x01a6, B:92:0x01ab, B:94:0x01b3, B:95:0x01ba, B:98:0x01c6, B:101:0x01d2, B:104:0x01de, B:107:0x01ea, B:110:0x01f6, B:113:0x0202, B:115:0x020a, B:116:0x020f, B:118:0x0217, B:119:0x021c, B:121:0x0224, B:122:0x022b, B:124:0x0233, B:125:0x023a, B:127:0x0242, B:128:0x0247, B:130:0x0251, B:131:0x0259, B:134:0x0263, B:136:0x026b, B:137:0x026f, B:140:0x027b, B:143:0x0287, B:146:0x0293, B:149:0x029f, B:152:0x02ab, B:155:0x02b7, B:160:0x02c5, B:161:0x02cf, B:163:0x02d5, B:167:0x02e0), top: B:185:0x0077 }] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static java.util.Map<java.lang.String, java.lang.Boolean> b(java.util.Map<java.lang.String, java.lang.String> r25) {
        /*
            Method dump skipped, instruction units count: 992
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.getui.gtc.f.b.b(java.util.Map):java.util.Map");
    }

    public final void a(OnDycEnableChangedListener onDycEnableChangedListener) {
        if (this.b.get() || onDycEnableChangedListener == null) {
            return;
        }
        synchronized (this.a) {
            this.a.add(onDycEnableChangedListener);
        }
    }
}
