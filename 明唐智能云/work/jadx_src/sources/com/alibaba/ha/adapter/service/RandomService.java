package com.alibaba.ha.adapter.service;

import android.util.Log;
import com.alibaba.ha.adapter.AliHaAdapter;
import com.xiaomi.mipush.sdk.Constants;
import java.util.UUID;

/* JADX INFO: loaded from: classes.dex */
public class RandomService {
    public String getRandomNum() {
        try {
            return UUID.randomUUID().toString().replace(Constants.ACCEPT_TIME_SEPARATOR_SERVER, "");
        } catch (Exception e) {
            Log.w(AliHaAdapter.TAG, "get random num failure", e);
            return null;
        }
    }
}
