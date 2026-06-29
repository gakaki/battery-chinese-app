package com.amap.api.col.p1093sl;

import com.amap.api.maps.AMapException;
import java.util.List;
import java.util.Map;

/* JADX INFO: renamed from: com.amap.api.col.3sl.ig */
/* JADX INFO: compiled from: AMapCoreException.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0715ig extends Exception {

    /* JADX INFO: renamed from: a */
    private String f1453a;

    /* JADX INFO: renamed from: b */
    private String f1454b;

    /* JADX INFO: renamed from: c */
    private String f1455c;

    /* JADX INFO: renamed from: d */
    private String f1456d;

    /* JADX INFO: renamed from: e */
    private String f1457e;

    /* JADX INFO: renamed from: f */
    private int f1458f;

    /* JADX INFO: renamed from: g */
    private int f1459g;

    /* JADX INFO: renamed from: h */
    private volatile boolean f1460h;

    /* JADX INFO: renamed from: i */
    private String f1461i;

    /* JADX INFO: renamed from: j */
    private Map<String, List<String>> f1462j;

    /* JADX INFO: renamed from: a */
    public final String m2392a() {
        return this.f1453a;
    }

    /* JADX INFO: renamed from: a */
    public final void m2393a(int i) {
        this.f1458f = i;
    }

    /* JADX INFO: renamed from: a */
    public final void m2394a(String str) {
        this.f1461i = str;
    }

    /* JADX INFO: renamed from: a */
    public final void m2395a(Map<String, List<String>> map) {
        this.f1462j = map;
    }

    /* JADX INFO: renamed from: b */
    public final String m2396b() {
        return this.f1456d;
    }

    /* JADX INFO: renamed from: c */
    public final String m2397c() {
        return this.f1457e;
    }

    /* JADX INFO: renamed from: d */
    public final String m2398d() {
        return this.f1454b;
    }

    /* JADX INFO: renamed from: e */
    public final String m2399e() {
        return this.f1455c;
    }

    /* JADX INFO: renamed from: f */
    public final int m2400f() {
        return this.f1458f;
    }

    /* JADX INFO: renamed from: g */
    public final int m2401g() {
        return this.f1459g;
    }

    /* JADX INFO: renamed from: h */
    public final int m2402h() {
        this.f1459g = 10;
        return 10;
    }

    /* JADX INFO: renamed from: i */
    public final boolean m2403i() {
        return this.f1460h;
    }

    /* JADX INFO: renamed from: j */
    public final void m2404j() {
        this.f1460h = true;
    }

    public C0715ig(String str) {
        super(str);
        this.f1453a = AMapException.ERROR_UNKNOWN;
        this.f1454b = "";
        this.f1455c = "";
        this.f1456d = "1900";
        this.f1457e = "UnknownError";
        this.f1458f = -1;
        this.f1459g = -1;
        this.f1460h = false;
        this.f1453a = str;
        if ("IO 操作异常 - IOException".equals(str)) {
            this.f1458f = 21;
            this.f1456d = "1902";
            this.f1457e = "IOException";
        } else if (AMapException.ERROR_SOCKET.equals(str)) {
            this.f1458f = 22;
        } else if ("socket 连接超时 - SocketTimeoutException".equals(str)) {
            this.f1458f = 23;
            this.f1456d = "1802";
            this.f1457e = "SocketTimeoutException";
        } else if ("无效的参数 - IllegalArgumentException".equals(str)) {
            this.f1458f = 24;
            this.f1456d = "1901";
            this.f1457e = "IllegalArgumentException";
        } else if ("空指针异常 - NullPointException".equals(str)) {
            this.f1458f = 25;
            this.f1456d = "1903";
            this.f1457e = "NullPointException";
        } else if ("url异常 - MalformedURLException".equals(str)) {
            this.f1458f = 26;
            this.f1456d = "1803";
            this.f1457e = "MalformedURLException";
        } else if ("未知主机 - UnKnowHostException".equals(str)) {
            this.f1458f = 27;
            this.f1456d = "1804";
            this.f1457e = "UnknownHostException";
        } else if (AMapException.ERROR_UNKNOW_SERVICE.equals(str)) {
            this.f1458f = 28;
            this.f1456d = "1805";
            this.f1457e = "CannotConnectToHostException";
        } else if ("协议解析错误 - ProtocolException".equals(str)) {
            this.f1458f = 29;
            this.f1456d = "1801";
            this.f1457e = "ProtocolException";
        } else if (AMapException.ERROR_CONNECTION.equals(str)) {
            this.f1458f = 30;
            this.f1456d = "1806";
            this.f1457e = "ConnectionException";
        } else if ("服务QPS超限".equalsIgnoreCase(str)) {
            this.f1458f = 30;
            this.f1456d = "2001";
            this.f1457e = "ConnectionException";
        } else if (AMapException.ERROR_UNKNOWN.equals(str)) {
            this.f1458f = 31;
        } else if (AMapException.ERROR_FAILURE_AUTH.equals(str)) {
            this.f1458f = 32;
        } else if ("限制访问的接口".equals(str)) {
            this.f1458f = 33;
        } else if ("requeust is null".equals(str)) {
            this.f1458f = 1;
        } else if ("request url is empty".equals(str)) {
            this.f1458f = 2;
        } else if ("response is null".equals(str)) {
            this.f1458f = 3;
        } else if ("thread pool has exception".equals(str)) {
            this.f1458f = 4;
        } else if ("sdk name is invalid".equals(str)) {
            this.f1458f = 5;
        } else if ("sdk info is null".equals(str)) {
            this.f1458f = 6;
        } else if ("sdk packages is null".equals(str)) {
            this.f1458f = 7;
        } else if ("线程池为空".equals(str)) {
            this.f1458f = 8;
        } else if ("获取对象错误".equals(str)) {
            this.f1458f = 101;
        } else if ("DNS解析失败".equals(str)) {
            this.f1458f = 3;
        } else {
            this.f1458f = -1;
        }
        if ("IO 操作异常 - IOException".equals(str)) {
            this.f1459g = 7;
            return;
        }
        if (AMapException.ERROR_SOCKET.equals(str)) {
            this.f1459g = 6;
            return;
        }
        if ("socket 连接超时 - SocketTimeoutException".equals(str)) {
            this.f1459g = 2;
            return;
        }
        if (!"未知主机 - UnKnowHostException".equals(str)) {
            if (AMapException.ERROR_CONNECTION.equals(str)) {
                this.f1459g = 6;
                return;
            } else if (!AMapException.ERROR_UNKNOWN.equals(str) && "DNS解析失败".equals(str)) {
                this.f1459g = 3;
                return;
            }
        }
        this.f1459g = 9;
    }

    public C0715ig(String str, String str2, String str3) {
        this(str);
        this.f1454b = str2;
        this.f1455c = str3;
    }
}
