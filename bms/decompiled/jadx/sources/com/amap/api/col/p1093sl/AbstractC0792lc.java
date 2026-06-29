package com.amap.api.col.p1093sl;

import android.text.TextUtils;
import com.amap.api.col.p1093sl.C0784kv;
import com.nostra13.dcloudimageloader.core.download.BaseImageDownloader;
import com.taobao.weex.p023el.parse.Operators;
import java.net.Proxy;
import java.util.Map;

/* JADX INFO: renamed from: com.amap.api.col.3sl.lc */
/* JADX INFO: compiled from: Request.java */
/* JADX INFO: loaded from: classes.dex */
public abstract class AbstractC0792lc {
    public static final int DEFAULT_RETRY_TIMEOUT = 5000;

    /* JADX INFO: renamed from: d */
    private String f2156d;

    /* JADX INFO: renamed from: e */
    private boolean f2157e;

    /* JADX INFO: renamed from: f */
    private boolean f2158f;

    /* JADX INFO: renamed from: o */
    C0784kv.a f2164o;

    /* JADX INFO: renamed from: l */
    int f2161l = BaseImageDownloader.DEFAULT_HTTP_READ_TIMEOUT;

    /* JADX INFO: renamed from: m */
    int f2162m = BaseImageDownloader.DEFAULT_HTTP_READ_TIMEOUT;

    /* JADX INFO: renamed from: n */
    Proxy f2163n = null;

    /* JADX INFO: renamed from: a */
    private boolean f2153a = false;

    /* JADX INFO: renamed from: b */
    private int f2154b = BaseImageDownloader.DEFAULT_HTTP_READ_TIMEOUT;

    /* JADX INFO: renamed from: c */
    private boolean f2155c = true;

    /* JADX INFO: renamed from: g */
    private a f2159g = a.NORMAL;

    /* JADX INFO: renamed from: h */
    private b f2160h = b.FIRST_NONDEGRADE;

    public int getConntectionTimeout() {
        return this.f2161l;
    }

    protected a getDegradeAbility() {
        return this.f2159g;
    }

    protected b getDegradeType() {
        return this.f2160h;
    }

    public byte[] getEntityBytes() {
        return null;
    }

    protected String getIPDNSName() {
        return "";
    }

    protected String getNon_degrade_final_Host() {
        return this.f2156d;
    }

    public abstract Map<String, String> getParams();

    public Proxy getProxy() {
        return this.f2163n;
    }

    protected int getReal_max_timeout() {
        return this.f2154b;
    }

    public abstract Map<String, String> getRequestHead();

    public String getSDKName() {
        return "";
    }

    public int getSoTimeout() {
        return this.f2162m;
    }

    public abstract String getURL();

    public C0784kv.a getUrlConnectionImpl() {
        return this.f2164o;
    }

    protected boolean isBinary() {
        return this.f2153a;
    }

    protected boolean isHostToIP() {
        return this.f2155c;
    }

    protected boolean isHttps() {
        return this.f2158f;
    }

    protected boolean isIPV6Request() {
        return this.f2157e;
    }

    public boolean isIgnoreGZip() {
        return false;
    }

    public boolean isSupportIPV6() {
        return false;
    }

    public void setBinary(boolean z) {
        this.f2153a = z;
    }

    public final void setConnectionTimeout(int i) {
        this.f2161l = i;
    }

    public void setDegradeAbility(a aVar) {
        this.f2159g = aVar;
    }

    public void setDegradeType(b bVar) {
        this.f2160h = bVar;
    }

    public void setHostToIP(boolean z) {
        this.f2155c = z;
    }

    public void setIPV6Request(boolean z) {
        this.f2157e = z;
    }

    public void setNon_degrade_final_Host(String str) {
        this.f2156d = str;
    }

    public final void setProxy(Proxy proxy) {
        this.f2163n = proxy;
    }

    public void setReal_max_timeout(int i) {
        this.f2154b = i;
    }

    public final void setSoTimeout(int i) {
        this.f2162m = i;
    }

    public void setUrlConnectionImpl(C0784kv.a aVar) {
        this.f2164o = aVar;
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.lc$a */
    /* JADX INFO: compiled from: Request.java */
    public enum a {
        NORMAL(0),
        INTERRUPT_IO(1),
        NEVER(2),
        FIX(3),
        SINGLE(4);


        /* JADX INFO: renamed from: f */
        private int f2171f;

        a(int i) {
            this.f2171f = i;
        }
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.lc$b */
    /* JADX INFO: compiled from: Request.java */
    public enum b {
        FIRST_NONDEGRADE(0),
        NEVER_GRADE(1),
        DEGRADE_BYERROR(2),
        DEGRADE_ONLY(3),
        FIX_NONDEGRADE(4),
        FIX_DEGRADE_BYERROR(5),
        FIX_DEGRADE_ONLY(6);


        /* JADX INFO: renamed from: h */
        private int f2180h;

        /* JADX INFO: renamed from: a */
        public final int m3173a() {
            return this.f2180h;
        }

        b(int i) {
            this.f2180h = i;
        }

        /* JADX INFO: renamed from: b */
        public final boolean m3174b() {
            int i = this.f2180h;
            return i == FIRST_NONDEGRADE.f2180h || i == NEVER_GRADE.f2180h || i == FIX_NONDEGRADE.f2180h;
        }

        /* JADX INFO: renamed from: c */
        public final boolean m3175c() {
            int i = this.f2180h;
            return i == DEGRADE_BYERROR.f2180h || i == DEGRADE_ONLY.f2180h || i == FIX_DEGRADE_BYERROR.f2180h || i == FIX_DEGRADE_ONLY.f2180h;
        }

        /* JADX INFO: renamed from: d */
        public final boolean m3176d() {
            int i = this.f2180h;
            return i == DEGRADE_BYERROR.f2180h || i == FIX_DEGRADE_BYERROR.f2180h;
        }

        /* JADX INFO: renamed from: e */
        public final boolean m3177e() {
            return this.f2180h == NEVER_GRADE.f2180h;
        }
    }

    /* JADX INFO: renamed from: com.amap.api.col.3sl.lc$c */
    /* JADX INFO: compiled from: Request.java */
    public enum c {
        HTTP(0),
        HTTPS(1);


        /* JADX INFO: renamed from: c */
        private int f2184c;

        c(int i) {
            this.f2184c = i;
        }
    }

    /* JADX INFO: renamed from: a */
    final String m3171a() {
        return m3170a(getURL());
    }

    /* JADX INFO: renamed from: a */
    private String m3170a(String str) {
        byte[] entityBytes = getEntityBytes();
        if (entityBytes == null || entityBytes.length == 0) {
            return str;
        }
        Map<String, String> params = getParams();
        if (C0784kv.f2034e != null) {
            if (params != null) {
                params.putAll(C0784kv.f2034e);
            } else {
                params = C0784kv.f2034e;
            }
        }
        if (params == null) {
            return str;
        }
        String strM3102a = C0788kz.m3102a(params);
        StringBuffer stringBuffer = new StringBuffer();
        stringBuffer.append(str).append(Operators.CONDITION_IF_STRING).append(strM3102a);
        return stringBuffer.toString();
    }

    /* JADX INFO: renamed from: b */
    final String m3172b() {
        return m3170a(getIPV6URL());
    }

    protected boolean isIPRequest() {
        return !TextUtils.isEmpty(getIPDNSName());
    }

    public String getIPV6URL() {
        return getURL();
    }

    public void setHttpProtocol(c cVar) {
        this.f2158f = cVar == c.HTTPS;
    }

    protected String parseSdkNameFromRequest() {
        String sDKName;
        try {
            sDKName = getSDKName();
            try {
                if (TextUtils.isEmpty(sDKName)) {
                    if (this.f2153a) {
                        sDKName = parseSDKNameFromPlatInfo(((AbstractC0785kw) this).mo3072g());
                    } else {
                        sDKName = parseSdkNameFromHeader(getRequestHead());
                    }
                }
            } catch (Throwable th) {
                th = th;
                C0756ju.m2870a(th, "ht", "pnfr");
            }
        } catch (Throwable th2) {
            th = th2;
            sDKName = "";
        }
        return sDKName;
    }

    protected String parseSdkNameFromHeader(Map<String, String> map) {
        if (map == null) {
            return null;
        }
        try {
            if (map.containsKey("platinfo")) {
                return parseSDKNameFromPlatInfo(map.get("platinfo"));
            }
            return null;
        } catch (Throwable th) {
            C0756ju.m2870a(th, "ht", "pnfh");
            return null;
        }
    }

    protected String parseSDKNameFromPlatInfo(String str) {
        String str2;
        String strTrim = "";
        try {
            if (!TextUtils.isEmpty(str)) {
                String[] strArrSplit = str.split("&");
                if (strArrSplit.length > 1) {
                    int length = strArrSplit.length;
                    int i = 0;
                    String str3 = "";
                    while (true) {
                        if (i >= length) {
                            str2 = "";
                            break;
                        }
                        str2 = strArrSplit[i];
                        if (str2.contains("sdkversion")) {
                            str3 = str2;
                        }
                        if (str2.contains("product")) {
                            break;
                        }
                        i++;
                    }
                    if (!TextUtils.isEmpty(str2)) {
                        String[] strArrSplit2 = str2.split("=");
                        if (strArrSplit2.length > 1) {
                            strTrim = strArrSplit2[1].trim();
                            if (!TextUtils.isEmpty(str3) && TextUtils.isEmpty(C0744ji.m2806a(strTrim))) {
                                String[] strArrSplit3 = str3.split("=");
                                if (strArrSplit3.length > 1) {
                                    C0744ji.m2807a(strTrim, strArrSplit3[1].trim());
                                }
                            }
                        }
                    }
                }
            }
        } catch (Throwable th) {
            C0756ju.m2870a(th, "ht", "pnfp");
        }
        return strTrim;
    }
}
