package com.xiaomi.mipush.sdk;

import android.content.Context;
import android.text.TextUtils;
import com.xiaomi.mipush.sdk.l;
import com.xiaomi.push.bk;

/* JADX INFO: loaded from: classes2.dex */
public class ak {
    public static AbstractPushManager a(Context context, e eVar) {
        return b(context, eVar);
    }

    private static AbstractPushManager b(Context context, e eVar) {
        l.a aVarM304a = l.m304a(eVar);
        if (aVarM304a == null || TextUtils.isEmpty(aVarM304a.a) || TextUtils.isEmpty(aVarM304a.b)) {
            return null;
        }
        return (AbstractPushManager) bk.a(aVarM304a.a, aVarM304a.b, context);
    }
}
