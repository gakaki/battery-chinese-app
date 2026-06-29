package com.taobao.accs.data;

import android.content.Context;
import android.content.Intent;
import android.text.TextUtils;
import anet.channel.GlobalAppRuntimeInfo;
import anet.channel.appmonitor.AppMonitor;
import com.alibaba.sdk.android.error.ErrorCode;
import com.taobao.accs.AccsErrorCode;
import com.taobao.accs.AccsState;
import com.taobao.accs.base.TaoBaseService;
import com.taobao.accs.common.Constants;
import com.taobao.accs.common.ThreadPoolExecutorFactory;
import com.taobao.accs.data.Message;
import com.taobao.accs.flowcontrol.FlowControl;
import com.taobao.accs.ut.monitor.NetPerformanceMonitor;
import com.taobao.accs.ut.monitor.TrafficsMonitor;
import com.taobao.accs.utl.ALog;
import com.taobao.accs.utl.AppMonitorAdapter;
import com.taobao.accs.utl.BaseMonitor;
import com.taobao.accs.utl.JsonUtility;
import com.taobao.accs.utl.UTMini;
import com.taobao.accs.utl.UtilityImpl;
import java.io.BufferedReader;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileReader;
import java.io.FileWriter;
import java.io.IOException;
import java.io.InputStream;
import java.util.Collection;
import java.util.HashMap;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.ConcurrentMap;
import java.util.concurrent.ScheduledFuture;
import java.util.zip.GZIPInputStream;
import org.apache.commons.net.SocketClient;
import org.json.JSONArray;
import org.json.JSONObject;

/* JADX INFO: compiled from: Taobao */
/* JADX INFO: loaded from: classes2.dex */
public class d {
    public int b;
    protected TrafficsMonitor c;
    public FlowControl d;
    private Context h;
    private com.taobao.accs.ut.a.d i;
    private Message j;
    private com.taobao.accs.net.b k;
    private String l;
    private ConcurrentMap<Message.a, Message> f = new ConcurrentHashMap();
    public ConcurrentMap<String, ScheduledFuture<?>> a = new ConcurrentHashMap();
    private boolean g = false;
    public String e = "";
    private LinkedHashMap<String, String> m = new LinkedHashMap<String, String>() { // from class: com.taobao.accs.data.MessageHandler$1
        @Override // java.util.LinkedHashMap
        protected boolean removeEldestEntry(Map.Entry<String, String> entry) {
            return size() > 50;
        }
    };
    private Map<String, a> n = new HashMap();
    private Runnable o = new f(this);

    public d(Context context, com.taobao.accs.net.b bVar) {
        String str;
        this.l = "MsgRecv_";
        this.h = context;
        this.k = bVar;
        this.c = new TrafficsMonitor(context);
        this.d = new FlowControl(this.h);
        if (bVar == null) {
            str = this.l;
        } else {
            str = this.l + bVar.m;
        }
        this.l = str;
        i();
        h();
    }

    public void a(byte[] bArr) throws IOException {
        a(bArr, (String) null);
    }

    public void a(byte[] bArr, String str) throws IOException {
        int i;
        int i2;
        int iB;
        int i3;
        if (ALog.isPrintLog(ALog.Level.I)) {
            ALog.i(this.l, "onMessage", Constants.KEY_HOST, str);
        }
        com.taobao.accs.utl.h hVar = new com.taobao.accs.utl.h(bArr);
        try {
            int iA = hVar.a();
            i = (iA & 240) >> 4;
            if (ALog.isPrintLog(ALog.Level.D)) {
                ALog.d(this.l, "version:" + i, new Object[0]);
            }
            i2 = iA & 15;
            if (ALog.isPrintLog(ALog.Level.D)) {
                ALog.d(this.l, "compress:" + i2, new Object[0]);
            }
            hVar.a();
            iB = hVar.b();
            if (ALog.isPrintLog(ALog.Level.D)) {
                ALog.d(this.l, "totalLen:" + iB, new Object[0]);
            }
            i3 = 0;
        } finally {
            try {
            } finally {
            }
        }
        while (i3 < iB) {
            int iB2 = hVar.b();
            int i4 = i3 + 2;
            if (iB2 > 0) {
                byte[] bArr2 = new byte[iB2];
                hVar.read(bArr2);
                if (ALog.isPrintLog(ALog.Level.D)) {
                    ALog.d(this.l, "buf len:" + iB2, new Object[0]);
                }
                i3 = i4 + iB2;
                a(i2, bArr2, str, i);
            } else {
                throw new IOException("data format error");
            }
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Removed duplicated region for block: B:153:0x04f0 A[PHI: r15
      0x04f0: PHI (r15v4 byte[]) = (r15v3 byte[]), (r15v7 byte[]) binds: [B:139:0x0497, B:145:0x04b5] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Removed duplicated region for block: B:159:0x0501 A[Catch: Exception -> 0x06ea, TRY_ENTER, TryCatch #4 {Exception -> 0x06ea, blocks: (B:156:0x04f7, B:159:0x0501, B:164:0x0548, B:166:0x0560, B:168:0x0568, B:170:0x056c, B:172:0x0577, B:174:0x05c7, B:176:0x05d1, B:180:0x0633, B:179:0x0632, B:160:0x051f, B:162:0x0527), top: B:226:0x04f7 }] */
    /* JADX WARN: Removed duplicated region for block: B:160:0x051f A[Catch: Exception -> 0x06ea, TryCatch #4 {Exception -> 0x06ea, blocks: (B:156:0x04f7, B:159:0x0501, B:164:0x0548, B:166:0x0560, B:168:0x0568, B:170:0x056c, B:172:0x0577, B:174:0x05c7, B:176:0x05d1, B:180:0x0633, B:179:0x0632, B:160:0x051f, B:162:0x0527), top: B:226:0x04f7 }] */
    /* JADX WARN: Removed duplicated region for block: B:166:0x0560 A[Catch: Exception -> 0x06ea, TryCatch #4 {Exception -> 0x06ea, blocks: (B:156:0x04f7, B:159:0x0501, B:164:0x0548, B:166:0x0560, B:168:0x0568, B:170:0x056c, B:172:0x0577, B:174:0x05c7, B:176:0x05d1, B:180:0x0633, B:179:0x0632, B:160:0x051f, B:162:0x0527), top: B:226:0x04f7 }] */
    /* JADX WARN: Removed duplicated region for block: B:167:0x0567  */
    /* JADX WARN: Removed duplicated region for block: B:170:0x056c A[Catch: Exception -> 0x06ea, TryCatch #4 {Exception -> 0x06ea, blocks: (B:156:0x04f7, B:159:0x0501, B:164:0x0548, B:166:0x0560, B:168:0x0568, B:170:0x056c, B:172:0x0577, B:174:0x05c7, B:176:0x05d1, B:180:0x0633, B:179:0x0632, B:160:0x051f, B:162:0x0527), top: B:226:0x04f7 }] */
    /* JADX WARN: Removed duplicated region for block: B:171:0x0575  */
    /* JADX WARN: Removed duplicated region for block: B:174:0x05c7 A[Catch: Exception -> 0x06ea, TryCatch #4 {Exception -> 0x06ea, blocks: (B:156:0x04f7, B:159:0x0501, B:164:0x0548, B:166:0x0560, B:168:0x0568, B:170:0x056c, B:172:0x0577, B:174:0x05c7, B:176:0x05d1, B:180:0x0633, B:179:0x0632, B:160:0x051f, B:162:0x0527), top: B:226:0x04f7 }] */
    /* JADX WARN: Removed duplicated region for block: B:175:0x05cf  */
    /* JADX WARN: Removed duplicated region for block: B:178:0x0630  */
    /* JADX WARN: Removed duplicated region for block: B:179:0x0632 A[Catch: Exception -> 0x06ea, TryCatch #4 {Exception -> 0x06ea, blocks: (B:156:0x04f7, B:159:0x0501, B:164:0x0548, B:166:0x0560, B:168:0x0568, B:170:0x056c, B:172:0x0577, B:174:0x05c7, B:176:0x05d1, B:180:0x0633, B:179:0x0632, B:160:0x051f, B:162:0x0527), top: B:226:0x04f7 }] */
    /* JADX WARN: Removed duplicated region for block: B:81:0x02ae A[PHI: r0
      0x02ae: PHI (r0v103 com.alibaba.sdk.android.error.ErrorCode) = (r0v91 com.alibaba.sdk.android.error.ErrorCode), (r0v97 com.alibaba.sdk.android.error.ErrorCode) binds: [B:73:0x0246, B:79:0x0298] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Type inference failed for: r0v118 */
    /* JADX WARN: Type inference failed for: r0v46, types: [java.lang.String[]] */
    /* JADX WARN: Type inference failed for: r0v48, types: [java.lang.String] */
    /* JADX WARN: Type inference failed for: r0v53 */
    /* JADX WARN: Type inference failed for: r0v54, types: [java.lang.String] */
    /* JADX WARN: Type inference failed for: r0v59, types: [java.lang.String] */
    /* JADX WARN: Type inference failed for: r0v65, types: [java.lang.String] */
    /* JADX WARN: Type inference failed for: r10v10 */
    /* JADX WARN: Type inference failed for: r10v11, types: [java.lang.String] */
    /* JADX WARN: Type inference failed for: r10v13 */
    /* JADX WARN: Type inference failed for: r10v14, types: [java.lang.String] */
    /* JADX WARN: Type inference failed for: r10v15, types: [java.lang.String] */
    /* JADX WARN: Type inference failed for: r10v16 */
    /* JADX WARN: Type inference failed for: r10v18 */
    /* JADX WARN: Type inference failed for: r10v29 */
    /* JADX WARN: Type inference failed for: r10v30 */
    /* JADX WARN: Type inference failed for: r10v6 */
    /* JADX WARN: Type inference failed for: r10v7 */
    /* JADX WARN: Type inference failed for: r14v2 */
    /* JADX WARN: Type inference failed for: r14v3, types: [java.lang.Object] */
    /* JADX WARN: Type inference failed for: r14v5 */
    /* JADX WARN: Type inference failed for: r1v27, types: [android.content.Intent] */
    /* JADX WARN: Type inference failed for: r1v28, types: [java.lang.StringBuilder] */
    /* JADX WARN: Type inference failed for: r20v3 */
    /* JADX WARN: Type inference failed for: r20v6 */
    /* JADX WARN: Type inference failed for: r20v7 */
    /* JADX WARN: Type inference failed for: r22v1 */
    /* JADX WARN: Type inference failed for: r22v4 */
    /* JADX WARN: Type inference failed for: r2v47, types: [java.lang.StringBuilder] */
    /* JADX WARN: Type inference failed for: r2v51, types: [java.lang.String] */
    /* JADX WARN: Type inference failed for: r2v57, types: [java.lang.String] */
    /* JADX WARN: Type inference failed for: r2v72 */
    /* JADX WARN: Type inference failed for: r3v10 */
    /* JADX WARN: Type inference failed for: r3v11, types: [java.lang.String] */
    /* JADX WARN: Type inference failed for: r3v12 */
    /* JADX WARN: Type inference failed for: r3v14 */
    /* JADX WARN: Type inference failed for: r3v15 */
    /* JADX WARN: Type inference failed for: r3v2 */
    /* JADX WARN: Type inference failed for: r3v3 */
    /* JADX WARN: Type inference failed for: r3v33 */
    /* JADX WARN: Type inference failed for: r3v4, types: [java.lang.String] */
    /* JADX WARN: Type inference failed for: r3v5 */
    /* JADX WARN: Type inference failed for: r3v63 */
    /* JADX WARN: Type inference failed for: r3v64 */
    /* JADX WARN: Type inference failed for: r3v65 */
    /* JADX WARN: Type inference failed for: r3v66 */
    /* JADX WARN: Type inference failed for: r3v9 */
    /* JADX WARN: Type inference failed for: r44v0, types: [com.taobao.accs.data.d] */
    /* JADX WARN: Type inference failed for: r4v13 */
    /* JADX WARN: Type inference failed for: r4v14 */
    /* JADX WARN: Type inference failed for: r4v16 */
    /* JADX WARN: Type inference failed for: r4v21, types: [java.lang.Object[]] */
    /* JADX WARN: Type inference failed for: r4v22, types: [java.lang.String] */
    /* JADX WARN: Type inference failed for: r4v33, types: [java.lang.Object[]] */
    /* JADX WARN: Type inference failed for: r4v38 */
    /* JADX WARN: Type inference failed for: r4v4, types: [java.lang.String] */
    /* JADX WARN: Type inference failed for: r4v6 */
    /* JADX WARN: Type inference failed for: r4v62 */
    /* JADX WARN: Type inference failed for: r4v63 */
    /* JADX WARN: Type inference failed for: r4v64 */
    /* JADX WARN: Type inference failed for: r4v65 */
    /* JADX WARN: Type inference failed for: r4v66 */
    /* JADX WARN: Type inference failed for: r4v67 */
    /* JADX WARN: Type inference failed for: r4v68 */
    /* JADX WARN: Type inference failed for: r4v69 */
    /* JADX WARN: Type inference failed for: r5v10 */
    /* JADX WARN: Type inference failed for: r5v11 */
    /* JADX WARN: Type inference failed for: r5v12 */
    /* JADX WARN: Type inference failed for: r5v13 */
    /* JADX WARN: Type inference failed for: r5v14 */
    /* JADX WARN: Type inference failed for: r5v16 */
    /* JADX WARN: Type inference failed for: r5v17, types: [java.lang.String] */
    /* JADX WARN: Type inference failed for: r5v2 */
    /* JADX WARN: Type inference failed for: r5v3, types: [java.lang.String] */
    /* JADX WARN: Type inference failed for: r5v30 */
    /* JADX WARN: Type inference failed for: r5v31 */
    /* JADX WARN: Type inference failed for: r5v32 */
    /* JADX WARN: Type inference failed for: r5v33 */
    /* JADX WARN: Type inference failed for: r5v34 */
    /* JADX WARN: Type inference failed for: r5v4 */
    /* JADX WARN: Type inference failed for: r5v5 */
    /* JADX WARN: Type inference failed for: r5v7 */
    /* JADX WARN: Type inference failed for: r5v8, types: [java.lang.String] */
    /* JADX WARN: Type inference failed for: r5v9 */
    /* JADX WARN: Type inference failed for: r6v10 */
    /* JADX WARN: Type inference failed for: r6v12 */
    /* JADX WARN: Type inference failed for: r6v13 */
    /* JADX WARN: Type inference failed for: r6v14 */
    /* JADX WARN: Type inference failed for: r6v16 */
    /* JADX WARN: Type inference failed for: r6v17 */
    /* JADX WARN: Type inference failed for: r6v18 */
    /* JADX WARN: Type inference failed for: r6v19 */
    /* JADX WARN: Type inference failed for: r6v20 */
    /* JADX WARN: Type inference failed for: r6v21, types: [java.lang.Object, java.lang.String] */
    /* JADX WARN: Type inference failed for: r6v25 */
    /* JADX WARN: Type inference failed for: r6v27 */
    /* JADX WARN: Type inference failed for: r6v29 */
    /* JADX WARN: Type inference failed for: r6v31 */
    /* JADX WARN: Type inference failed for: r6v37 */
    /* JADX WARN: Type inference failed for: r6v5, types: [java.lang.String] */
    /* JADX WARN: Type inference failed for: r6v51 */
    /* JADX WARN: Type inference failed for: r6v52 */
    /* JADX WARN: Type inference failed for: r6v53 */
    /* JADX WARN: Type inference failed for: r6v54 */
    /* JADX WARN: Type inference failed for: r6v55 */
    /* JADX WARN: Type inference failed for: r6v56 */
    /* JADX WARN: Type inference failed for: r6v57 */
    /* JADX WARN: Type inference failed for: r6v58 */
    /* JADX WARN: Type inference failed for: r6v59 */
    /* JADX WARN: Type inference failed for: r6v60 */
    /* JADX WARN: Type inference failed for: r6v61 */
    /* JADX WARN: Type inference failed for: r6v62 */
    /* JADX WARN: Type inference failed for: r6v63 */
    /* JADX WARN: Type inference failed for: r6v8 */
    /* JADX WARN: Type inference failed for: r6v9 */
    /* JADX WARN: Type inference failed for: r9v6, types: [java.lang.Object[]] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private void a(int r45, byte[] r46, java.lang.String r47, int r48) throws java.io.IOException {
        /*
            Method dump skipped, instruction units count: 1998
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.taobao.accs.data.d.a(int, byte[], java.lang.String, int):void");
    }

    private byte[] a(InputStream inputStream) throws IOException {
        byte[] bArr;
        if (inputStream == null) {
            return null;
        }
        GZIPInputStream gZIPInputStream = new GZIPInputStream(inputStream);
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
        try {
            try {
                bArr = new byte[8192];
            } catch (Exception e) {
                ALog.e(this.l, "uncompress data error " + e.toString(), new Object[0]);
                AppMonitorAdapter.commitAlarmFail("accs", BaseMonitor.ALARM_POINT_REQ_ERROR, "", "1", this.b + " uncompress data error " + e.toString());
                try {
                    gZIPInputStream.close();
                    byteArrayOutputStream.close();
                } catch (Exception unused) {
                }
                return null;
            }
        } finally {
            try {
                gZIPInputStream.close();
                byteArrayOutputStream.close();
            } catch (Exception unused2) {
            }
        }
        while (true) {
            int i = gZIPInputStream.read(bArr);
            if (i <= 0) {
                break;
            }
            byteArrayOutputStream.write(bArr, 0, i);
            gZIPInputStream.close();
            byteArrayOutputStream.close();
        }
        return byteArrayOutputStream.toByteArray();
    }

    private void a(Message message, byte[] bArr, byte[] bArr2, String str) {
        ErrorCode httpCode;
        JSONArray jSONArrayOptJSONArray;
        ErrorCode errorCode = AccsErrorCode.SUCCESS;
        try {
            try {
                JSONObject jSONObject = new JSONObject(new String(bArr));
                if (ALog.isPrintLog(ALog.Level.D)) {
                    ALog.d(this.l, "handleControlMessage parse", "json", jSONObject.toString());
                }
                if (message.t.intValue() == 100) {
                    httpCode = AccsErrorCode.SUCCESS;
                } else {
                    httpCode = AccsErrorCode.parseHttpCode(jSONObject.getInt("code"));
                }
                errorCode = httpCode;
                if (errorCode.getCodeInt() == AccsErrorCode.SUCCESS.getCodeInt()) {
                    int iIntValue = message.t.intValue();
                    if (iIntValue == 1) {
                        AccsState.getInstance().a(this.k.m, AccsState.BIND_APP_FROM_CACHE, false);
                        UtilityImpl.saveUtdid(Constants.SP_FILE_NAME, this.h);
                        try {
                            this.k.j().a(this.h.getPackageName());
                            JSONObject jSONObject2 = jSONObject.getJSONObject("data");
                            this.e = JsonUtility.getString(jSONObject2, Constants.KEY_DEVICE_TOKEN, null);
                            if (jSONObject2 != null && (jSONArrayOptJSONArray = jSONObject2.optJSONArray(Constants.KEY_PACKAGE_NAMES)) != null) {
                                for (int i = 0; i < jSONArrayOptJSONArray.length(); i++) {
                                    String string = jSONArrayOptJSONArray.getString(i);
                                    if (UtilityImpl.c(this.h, string)) {
                                        this.k.j().a(message.s);
                                    } else {
                                        ALog.i(this.l, "unbind app", "pkg", string);
                                        this.k.b(Message.a(this.k, string), true);
                                    }
                                }
                            }
                        } catch (Throwable th) {
                            ALog.i(this.l, "no token/invalid app", th);
                        }
                    } else if (iIntValue == 2) {
                        this.k.j().b(message.s);
                    } else if (iIntValue == 100 && (this.k instanceof com.taobao.accs.net.j) && !message.n.equals(Constants.TARGET_SERVICE_ST)) {
                        ((com.taobao.accs.net.j) this.k).a(jSONObject);
                    }
                } else if (errorCode.getCodeInt() == AccsErrorCode.APP_NOT_BIND.getCodeInt()) {
                    this.k.j().b(message.s);
                }
                if (errorCode.getCodeInt() != AccsErrorCode.SUCCESS.getCodeInt()) {
                    ALog.e(this.l, "handleControlMessage parse", "json", jSONObject.toString());
                }
            } catch (Throwable th2) {
                th = th2;
                ALog.e(this.l, "handleControlMessage", th, new Object[0]);
                AppMonitorAdapter.commitAlarmFail("accs", BaseMonitor.ALARM_POINT_REQ_ERROR, "handleControlMessage", "", this.b + th.toString());
            }
        } catch (Throwable th3) {
            th = th3;
        }
        a(message, errorCode, null, bArr, null);
        a(new TrafficsMonitor.a(message.H, GlobalAppRuntimeInfo.isAppBackground(), str, bArr2.length));
    }

    private Map<Integer, String> a(com.taobao.accs.utl.h hVar) {
        HashMap map = null;
        if (hVar == null) {
            return null;
        }
        try {
            int iB = hVar.b();
            if (ALog.isPrintLog(ALog.Level.D)) {
                ALog.d(this.l, "extHeaderLen:" + iB, new Object[0]);
            }
            int i = 0;
            while (i < iB) {
                int iB2 = hVar.b();
                int i2 = (64512 & iB2) >> 10;
                int i3 = iB2 & 1023;
                String strA = hVar.a(i3);
                i = i + 2 + i3;
                if (map == null) {
                    map = new HashMap();
                }
                map.put(Integer.valueOf(i2), strA);
                if (ALog.isPrintLog(ALog.Level.D)) {
                    ALog.d(this.l, "", "extHeaderType", Integer.valueOf(i2), "value", strA);
                }
            }
        } catch (Exception e) {
            ALog.e(this.l, "parseExtHeader", e, new Object[0]);
        }
        return map;
    }

    public void a(Message message, ErrorCode errorCode) {
        a(message, errorCode, null, null, null);
    }

    public void a(Message message, ErrorCode errorCode, Map<Integer, String> map) {
        a(message, errorCode, null, null, map);
    }

    public void a(Message message, ErrorCode errorCode, Message.ReqType reqType, byte[] bArr, Map<Integer, String> map) {
        ErrorCode errorCode2;
        byte[] bArr2;
        Map<Integer, String> map2;
        Message.ReqType reqType2;
        if (message.t == null || message.a() < 0 || message.a() == 2) {
            ALog.d(this.l, "onError, skip ping/ack", new Object[0]);
            return;
        }
        if (message.O != null) {
            this.a.remove(message.O);
        }
        int iA = this.d.a(map, message.H);
        if (iA != 0) {
            if (iA == 2) {
                errorCode2 = AccsErrorCode.SERVIER_HIGH_LIMIT;
            } else if (iA == 3) {
                errorCode2 = AccsErrorCode.SERVIER_HIGH_LIMIT_BRUSH;
            } else {
                errorCode2 = AccsErrorCode.SERVIER_LOW_LIMIT;
            }
            reqType2 = null;
            bArr2 = null;
            map2 = null;
        } else {
            errorCode2 = errorCode;
            bArr2 = bArr;
            map2 = map;
            reqType2 = reqType;
        }
        if (ALog.isPrintLog(ALog.Level.D)) {
            ALog.d(this.l, "onResult", "command", message.t, "erorcode", errorCode2);
        }
        if (message.t.intValue() == 102) {
            return;
        }
        if ((message.t.intValue() == 1 && errorCode2.getCodeInt() != AccsErrorCode.SUCCESS.getCodeInt()) || errorCode2.getCodeInt() == AccsErrorCode.APP_NOT_BIND.getCodeInt()) {
            this.k.j().b(message.s);
        }
        if (!message.e) {
            if (b(errorCode2) && message.t.intValue() != 100 && message.R <= Message.a) {
                message.T = System.currentTimeMillis();
                message.R++;
                ALog.d(this.l, "onResult", "retryTimes", Integer.valueOf(message.R));
                this.k.b(message, true);
            } else {
                Intent intentC = c(message);
                intentC.putExtra(Constants.KEY_ERROR_OBJ, errorCode2);
                Message.ReqType reqTypeValueOf = Message.ReqType.valueOf(3 & (message.k >> 13));
                if (reqType2 == Message.ReqType.RES || reqTypeValueOf == Message.ReqType.REQ) {
                    intentC.putExtra(Constants.KEY_SEND_TYPE, Constants.SEND_TYPE_RES);
                }
                if (errorCode2.getCodeInt() == AccsErrorCode.SUCCESS.getCodeInt()) {
                    intentC.putExtra("data", bArr2);
                }
                intentC.putExtra("appKey", this.k.b);
                intentC.putExtra(Constants.KEY_CONFIG_TAG, this.k.m);
                a(map2, intentC);
                g.a(this.h, this.k, intentC);
                if (!TextUtils.isEmpty(message.H)) {
                    UTMini.getInstance().commitEvent(66001, "MsgToBuss0", "commandId=" + message.t, "serviceId=" + message.H + " errorCode=" + errorCode2 + " dataId=" + message.q, 221);
                    StringBuilder sb = new StringBuilder();
                    sb.append("1commandId=");
                    sb.append(message.t);
                    sb.append("serviceId=");
                    sb.append(message.H);
                    AppMonitorAdapter.commitCount("accs", BaseMonitor.COUNT_POINT_TO_BUSS, sb.toString(), 0.0d);
                }
            }
        } else {
            ALog.e(this.l, "onResult message is cancel", "command", message.t);
        }
        NetPerformanceMonitor netPerformanceMonitorE = message.e();
        if (netPerformanceMonitorE != null) {
            netPerformanceMonitorE.onToBizDate();
            String string = message.f == null ? null : message.f.toString();
            if (errorCode2.getCodeInt() == AccsErrorCode.SUCCESS.getCodeInt()) {
                netPerformanceMonitorE.setRet(true);
                if (message.R > 0) {
                    AppMonitorAdapter.commitCount("accs", BaseMonitor.COUNT_POINT_RESEND, "succ", 0.0d);
                    AppMonitorAdapter.commitCount("accs", BaseMonitor.COUNT_POINT_RESEND, "succ_" + message.R, 0.0d);
                } else {
                    AppMonitorAdapter.commitAlarmSuccess("accs", BaseMonitor.ALARM_POINT_REQUEST, string);
                }
            } else {
                if (message.R > 0) {
                    AppMonitorAdapter.commitCount("accs", BaseMonitor.COUNT_POINT_RESEND, "fail＿" + errorCode2, 0.0d);
                    AppMonitorAdapter.commitCount("accs", BaseMonitor.COUNT_POINT_RESEND, "fail", 0.0d);
                } else if (errorCode2.getCodeInt() != AccsErrorCode.NO_NETWORK.getCodeInt()) {
                    AppMonitorAdapter.commitAlarmFail("accs", BaseMonitor.ALARM_POINT_REQUEST, string, UtilityImpl.a(errorCode2.getCodeInt()), this.b + message.H + message.S);
                }
                netPerformanceMonitorE.setRet(false);
                netPerformanceMonitorE.setFailReason(errorCode2);
            }
            AppMonitor.getInstance().commitStat(message.e());
        }
        b(message, errorCode2);
    }

    private boolean b(ErrorCode errorCode) {
        return errorCode.getCodeInt() == AccsErrorCode.SPDY_CONNECTION_DISCONNECTED_WHEN_SEND_DATA.getCodeInt() || errorCode.getCodeInt() == AccsErrorCode.REQ_TIME_OUT.getCodeInt() || errorCode.getCodeInt() == AccsErrorCode.SPDY_CON_DISCONNECTED.getCodeInt() || errorCode.getCodeInt() == AccsErrorCode.INAPP_CON_DISCONNECTED.getCodeInt() || errorCode.getCodeInt() == AccsErrorCode.SPDY_PING_TIME_OUT.getCodeInt() || errorCode.getCodeInt() == AccsErrorCode.NO_NETWORK.getCodeInt() || errorCode.getCodeInt() == AccsErrorCode.NETWORKSDK_SPDY_CLOSE_ERROR.getCodeInt() || errorCode.getCodeInt() == AccsErrorCode.NETWORK_INAPP_TIMEOUT.getCodeInt() || errorCode.getCodeInt() == AccsErrorCode.NETWORK_INAPP_CONNECT_FAIL.getCodeInt() || errorCode.getCodeInt() == AccsErrorCode.NETWORK_INAPP_NO_STRATEGY.getCodeInt() || errorCode.getCodeInt() == AccsErrorCode.NETWORK_INAPP_EXCEPTION.getCodeInt();
    }

    public void a() {
        ALog.d(this.l, "onSendPing", new Object[0]);
        synchronized (d.class) {
            this.g = true;
        }
    }

    public void b() {
        ALog.d(this.l, "onRcvPing", new Object[0]);
        synchronized (d.class) {
            this.g = false;
        }
    }

    public boolean c() {
        return this.g;
    }

    public void a(Message message) {
        if (this.j != null && message.O != null && message.H != null && this.j.O.equals(message.O) && this.j.H.equals(message.H)) {
            UTMini.getInstance().commitEvent(66001, "SEND_REPEAT", message.H, message.O, Long.valueOf(Thread.currentThread().getId()));
        }
        if (message.a() == -1 || message.a() == 2 || message.c) {
            return;
        }
        this.f.put(message.d(), message);
    }

    public void a(ErrorCode errorCode) {
        this.g = false;
        Message.a[] aVarArr = (Message.a[]) this.f.keySet().toArray(new Message.a[0]);
        if (aVarArr.length > 0) {
            ALog.d(this.l, "onNetworkFail", new Object[0]);
            for (Message.a aVar : aVarArr) {
                Message messageRemove = this.f.remove(aVar);
                if (messageRemove != null) {
                    a(messageRemove, errorCode);
                }
            }
        }
    }

    public void b(Message message) {
        if (this.f.keySet().size() > 0) {
            Iterator<Message.a> it = this.f.keySet().iterator();
            while (it.hasNext()) {
                Message message2 = this.f.get(it.next());
                if (message2 != null && message2.t != null && message2.f().equals(message.f())) {
                    switch (message.t.intValue()) {
                        case 1:
                        case 2:
                            if (message2.t.intValue() == 1 || message2.t.intValue() == 2) {
                                message2.e = true;
                            }
                            break;
                        case 3:
                        case 4:
                            if (message2.t.intValue() == 3 || message2.t.intValue() == 4) {
                                message2.e = true;
                            }
                            break;
                        case 5:
                        case 6:
                            if (message2.t.intValue() == 5 || message2.t.intValue() == 6) {
                                message2.e = true;
                            }
                            break;
                    }
                }
                if (message2 != null && message2.e) {
                    ALog.e(this.l, "cancelControlMessage", "command", message2.t);
                }
            }
        }
    }

    public int d() {
        return this.f.size();
    }

    public Collection<Message> e() {
        return this.f.values();
    }

    public Set<Message.a> f() {
        return this.f.keySet();
    }

    public Message a(String str) {
        return this.f.get(new Message.a(0, str));
    }

    public Message b(String str) {
        if (TextUtils.isEmpty(str)) {
            return null;
        }
        return this.f.remove(new Message.a(0, str));
    }

    private boolean c(String str) {
        if (TextUtils.isEmpty(str)) {
            return false;
        }
        return this.m.containsKey(str);
    }

    private byte[] a(String str, Map<Integer, String> map, byte[] bArr) {
        if (bArr != null) {
            try {
                if (bArr.length != 0) {
                    int i = Integer.parseInt(map.get(17));
                    int i2 = Integer.parseInt(map.get(16));
                    if (i2 <= 1) {
                        throw new RuntimeException("burstNums <= 1");
                    }
                    if (i < 0 || i >= i2) {
                        throw new RuntimeException(String.format("burstNums:%s burstIndex:%s", Integer.valueOf(i2), Integer.valueOf(i)));
                    }
                    String str2 = map.get(18);
                    long j = 0;
                    try {
                        String str3 = map.get(15);
                        if (!TextUtils.isEmpty(str3)) {
                            j = Long.parseLong(str3);
                        }
                    } catch (Throwable th) {
                        ALog.w(this.l, "putBurstMessage", th, new Object[0]);
                    }
                    a aVar = this.n.get(str);
                    if (aVar == null) {
                        if (ALog.isPrintLog(ALog.Level.I)) {
                            ALog.i(this.l, "putBurstMessage", Constants.KEY_DATA_ID, str, "burstLength", Integer.valueOf(i2));
                        }
                        aVar = new a(str, i2, str2);
                        aVar.a(j);
                        this.n.put(str, aVar);
                    }
                    return aVar.a(i, i2, bArr);
                }
            } catch (Throwable th2) {
                ALog.w(this.l, "putBurstMessage", th2, new Object[0]);
                return null;
            }
        }
        throw new RuntimeException("burstLength == 0");
    }

    private void d(String str) {
        if (TextUtils.isEmpty(str) || this.m.containsKey(str)) {
            return;
        }
        this.m.put(str, str);
        j();
    }

    private void i() {
        try {
            File file = new File(this.h.getDir(Constants.SHARED_FOLDER, 0), "message" + this.k.i());
            if (!file.exists()) {
                ALog.d(this.l, "message file not exist", new Object[0]);
                return;
            }
            BufferedReader bufferedReader = new BufferedReader(new FileReader(file));
            while (true) {
                String line = bufferedReader.readLine();
                if (line != null) {
                    this.m.put(line, line);
                } else {
                    bufferedReader.close();
                    return;
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    private void j() {
        try {
            FileWriter fileWriter = new FileWriter(new File(this.h.getDir(Constants.SHARED_FOLDER, 0), "message" + this.k.i()));
            fileWriter.write("");
            Iterator<String> it = this.m.keySet().iterator();
            while (it.hasNext()) {
                fileWriter.append((CharSequence) it.next()).append((CharSequence) SocketClient.NETASCII_EOL);
            }
            fileWriter.close();
        } catch (IOException e) {
            e.printStackTrace();
        }
    }

    private Intent c(Message message) {
        Intent intent = new Intent(Constants.ACTION_RECEIVE);
        intent.setPackage(message.s);
        intent.putExtra("command", message.t);
        intent.putExtra("serviceId", message.H);
        intent.putExtra(Constants.KEY_USER_ID, message.G);
        if (message.t != null && message.t.intValue() == 100) {
            intent.putExtra(Constants.KEY_DATA_ID, message.O);
        }
        return intent;
    }

    private void a(Map<Integer, String> map, Intent intent) {
        if (map == null || intent == null) {
            return;
        }
        intent.putExtra(TaoBaseService.ExtraInfo.EXT_HEADER, (HashMap) map);
    }

    private void a(Intent intent, String str, String str2, short s) {
        if (intent != null) {
            if (!TextUtils.isEmpty(str)) {
                intent.putExtra("source", str);
            }
            if (!TextUtils.isEmpty(str2)) {
                intent.putExtra(Constants.KEY_TARGET, str2);
            }
            intent.putExtra(Constants.KEY_FLAGS, s);
        }
    }

    public com.taobao.accs.ut.a.d g() {
        return this.i;
    }

    private void b(Message message, ErrorCode errorCode) {
        if (message == null) {
            return;
        }
        String deviceId = UtilityImpl.getDeviceId(this.h);
        String str = System.currentTimeMillis() + "";
        boolean z = errorCode.getCodeInt() == AccsErrorCode.SUCCESS.getCodeInt();
        int iIntValue = message.t.intValue();
        if (iIntValue == 1) {
            com.taobao.accs.ut.a.a aVar = new com.taobao.accs.ut.a.a();
            aVar.a = deviceId;
            aVar.b = str;
            aVar.c = z;
            aVar.a(errorCode);
            aVar.a();
            return;
        }
        if (iIntValue != 3) {
            return;
        }
        com.taobao.accs.ut.a.b bVar = new com.taobao.accs.ut.a.b();
        bVar.a = deviceId;
        bVar.b = str;
        bVar.c = z;
        bVar.e = message.G;
        bVar.a(errorCode);
        bVar.a();
    }

    private void a(String str, String str2) {
        com.taobao.accs.ut.a.e eVar = new com.taobao.accs.ut.a.e();
        eVar.a = UtilityImpl.getDeviceId(this.h);
        eVar.c = str;
        eVar.d = "" + System.currentTimeMillis();
        eVar.f = "";
        eVar.e = str2;
        eVar.b = "";
        eVar.a();
    }

    public void h() {
        try {
            ThreadPoolExecutorFactory.getScheduledExecutor().execute(this.o);
        } catch (Throwable th) {
            ALog.e(this.l, "restoreTraffics", th, new Object[0]);
        }
    }

    public void a(TrafficsMonitor.a aVar) {
        try {
            ThreadPoolExecutorFactory.getScheduledExecutor().execute(new e(this, aVar));
        } catch (Throwable th) {
            ALog.e(this.l, "addTrafficsInfo", th, new Object[0]);
        }
    }
}
