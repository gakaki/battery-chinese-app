package com.alibaba.sdk.android.utils;

import android.text.TextUtils;
import android.util.Log;
import java.util.HashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public class AlicloudTracker {
    private c a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private String f293a;
    private String b;

    /* JADX INFO: renamed from: b, reason: collision with other field name */
    private Map<String, String> f294b = new HashMap();

    AlicloudTracker(c cVar, String str, String str2) {
        this.a = cVar;
        this.f293a = str;
        this.b = str2;
    }

    public void sendCustomHit(String str, long j, Map<String, String> map) {
        try {
            if (this.a == null) {
                Log.e("AlicloudTracker", "dataTracker is null, can not sendCustomHit");
                return;
            }
            if (map == null) {
                map = new HashMap<>();
            }
            map.putAll(this.f294b);
            map.put("sdkId", this.f293a);
            map.put("sdkVersion", this.b);
            this.a.sendCustomHit(this.f293a + "_" + str, j, map);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public void sendCustomHit(String str, Map<String, String> map) {
        sendCustomHit(str, 0L, map);
    }

    public void setGlobalProperty(String str, String str2) {
        if (!TextUtils.isEmpty(str) && str2 != null) {
            if (this.f294b.containsKey(str)) {
                this.f294b.remove(str);
            }
            this.f294b.put(str, str2);
            return;
        }
        Log.e("AlicloudTracker", "key is null or key is empty or value is null,please check it!");
    }

    public void removeGlobalProperty(String str) {
        if (!TextUtils.isEmpty(str) && this.f294b.containsKey(str)) {
            this.f294b.remove(str);
        } else {
            Log.e("AlicloudTracker", "key is null or key is empty,please check it!");
        }
    }
}
