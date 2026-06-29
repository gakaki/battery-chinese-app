package com.amap.api.col.p0003l;

import android.content.Context;
import anet.channel.util.HttpConstant;
import com.alibaba.sdk.android.oss.common.utils.HttpHeaders;
import java.util.Hashtable;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import org.android.agoo.message.MessageService;

/* JADX INFO: compiled from: CustomStyleRequest.java */
/* JADX INFO: loaded from: classes.dex */
public final class cr extends fb<String, a> {
    private String f;
    private String g;
    private String h;
    private final String i;
    private boolean j;
    private String k;

    /* JADX INFO: compiled from: CustomStyleRequest.java */
    public static class a {
        public byte[] a;
        public int b = -1;
        public String c = null;
        public boolean d = false;
    }

    @Override // com.amap.api.col.p0003l.fb
    protected final /* bridge */ /* synthetic */ a a(String str) throws fa {
        return null;
    }

    @Override // com.amap.api.col.p0003l.fb
    protected final String c() {
        return null;
    }

    @Override // com.amap.api.col.p0003l.id
    public final boolean isSupportIPV6() {
        return true;
    }

    public cr(Context context, String str) {
        super(context, str);
        this.g = "1.0";
        this.h = MessageService.MSG_DB_READY_REPORT;
        this.i = "lastModified";
        this.j = false;
        this.k = null;
        this.d = "/map/styles";
        this.e = true;
    }

    public cr(Context context, String str, boolean z) {
        super(context, str);
        this.g = "1.0";
        this.h = MessageService.MSG_DB_READY_REPORT;
        this.i = "lastModified";
        this.j = false;
        this.k = null;
        this.j = z;
        if (z) {
            this.d = "/sdk/map/styles";
            this.isPostFlag = false;
        } else {
            this.d = "/map/styles";
        }
        this.e = true;
    }

    public final void b(String str) {
        this.k = str;
    }

    /* JADX INFO: Access modifiers changed from: private */
    @Override // com.amap.api.col.p0003l.fb
    /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
    public a a(ie ieVar) throws fa {
        List<String> list;
        if (ieVar == null) {
            return null;
        }
        a aVarA = a(ieVar.a);
        aVarA.d = aVarA.a != null;
        if (ieVar.b == null || !ieVar.b.containsKey("lastModified") || (list = ieVar.b.get("lastModified")) == null || list.size() <= 0) {
            return aVarA;
        }
        aVarA.c = list.get(0);
        return aVarA;
    }

    /* JADX INFO: Access modifiers changed from: private */
    @Override // com.amap.api.col.p0003l.fb
    /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
    public a a(byte[] bArr) throws fa {
        a aVar = new a();
        aVar.a = bArr;
        if (this.j && bArr != null) {
            if (bArr.length == 0) {
                aVar.a = null;
            } else if (aVar.a.length <= 1024) {
                try {
                    if (new String(bArr, "utf-8").contains("errcode")) {
                        aVar.a = null;
                    }
                } catch (Exception e) {
                    gy.b(e, "CustomStyleRequest", "loadData");
                }
            }
        }
        return aVar;
    }

    @Override // com.amap.api.col.p0003l.fb, com.amap.api.col.p0003l.id
    public final Map<String, String> getRequestHead() {
        fu fuVarA = dx.a();
        String strB = fuVarA != null ? fuVarA.b() : null;
        Hashtable hashtable = new Hashtable(16);
        hashtable.put(HttpHeaders.USER_AGENT, w.c);
        hashtable.put(HttpConstant.ACCEPT_ENCODING, "gzip");
        hashtable.put("platinfo", String.format(Locale.US, "platform=Android&sdkversion=%s&product=%s", strB, "3dmap"));
        hashtable.put("x-INFO", fl.a(this.c));
        hashtable.put("key", fj.f(this.c));
        hashtable.put("logversion", "2.1");
        return hashtable;
    }

    @Override // com.amap.api.col.p0003l.db, com.amap.api.col.p0003l.id
    public final Map<String, String> getParams() {
        Hashtable hashtable = new Hashtable(16);
        hashtable.put("key", fj.f(this.c));
        if (!this.j) {
            hashtable.put("output", "bin");
        } else {
            hashtable.put("sdkType", this.k);
        }
        hashtable.put("styleid", this.f);
        hashtable.put("protocol", this.g);
        hashtable.put("ispublic", "1");
        hashtable.put("lastModified", this.h);
        String strA = fl.a();
        String strA2 = fl.a(this.c, strA, fv.b(hashtable));
        hashtable.put("ts", strA);
        hashtable.put("scode", strA2);
        return hashtable;
    }

    @Override // com.amap.api.col.p0003l.id
    public final String getURL() {
        return "http://restsdk.amap.com/v4" + this.d;
    }

    @Override // com.amap.api.col.p0003l.id
    public final String getIPV6URL() {
        return dx.a(getURL());
    }

    public final void c(String str) {
        this.f = str;
    }

    public final void d(String str) {
        this.h = str;
    }
}
