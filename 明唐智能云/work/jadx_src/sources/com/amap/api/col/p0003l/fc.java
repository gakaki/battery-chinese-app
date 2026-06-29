package com.amap.api.col.p0003l;

import android.content.Context;
import anet.channel.util.HttpConstant;
import com.alibaba.sdk.android.oss.common.utils.HttpHeaders;
import java.util.HashMap;
import java.util.Locale;
import java.util.Map;
import org.android.agoo.common.AgooConstants;

/* JADX INFO: compiled from: AbstractBasicLbsRestHandler.java */
/* JADX INFO: loaded from: classes.dex */
public abstract class fc<T, V> extends fb<T, V> {
    @Override // com.amap.api.col.p0003l.fb
    protected abstract V a(String str) throws fa;

    @Override // com.amap.api.col.p0003l.fb
    protected abstract String c();

    @Override // com.amap.api.col.p0003l.db, com.amap.api.col.p0003l.id
    public Map<String, String> getParams() {
        return null;
    }

    public fc(Context context, T t) {
        super(context, t);
    }

    @Override // com.amap.api.col.p0003l.id
    public byte[] getEntityBytes() {
        try {
            return c().getBytes("utf-8");
        } catch (Throwable th) {
            th.printStackTrace();
            return null;
        }
    }

    @Override // com.amap.api.col.p0003l.fb, com.amap.api.col.p0003l.id
    public Map<String, String> getRequestHead() {
        HashMap map = new HashMap(16);
        map.put("Content-Type", " application/json");
        map.put(HttpConstant.ACCEPT_ENCODING, "gzip");
        map.put(HttpHeaders.USER_AGENT, "AMAP SDK Android Trace 9.7.0");
        map.put("x-INFO", fl.b(this.c));
        map.put("platinfo", String.format(Locale.US, "platform=Android&sdkversion=%s&product=%s", "9.7.0", AgooConstants.MESSAGE_TRACE));
        map.put("logversion", "2.1");
        return map;
    }
}
