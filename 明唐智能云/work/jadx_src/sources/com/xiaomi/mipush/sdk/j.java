package com.xiaomi.mipush.sdk;

import android.content.Context;
import android.text.TextUtils;

/* JADX INFO: loaded from: classes2.dex */
final class j implements Runnable {
    final /* synthetic */ Context a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    final /* synthetic */ e f543a;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    final /* synthetic */ String f544a;

    j(String str, Context context, e eVar) {
        this.f544a = str;
        this.a = context;
        this.f543a = eVar;
    }

    @Override // java.lang.Runnable
    public void run() {
        String strSubstring;
        if (TextUtils.isEmpty(this.f544a)) {
            return;
        }
        String[] strArrSplit = this.f544a.split(Constants.WAVE_SEPARATOR);
        int length = strArrSplit.length;
        int i = 0;
        while (true) {
            if (i >= length) {
                strSubstring = "";
                break;
            }
            String str = strArrSplit[i];
            if (!TextUtils.isEmpty(str) && str.startsWith("token:")) {
                strSubstring = str.substring(str.indexOf(":") + 1);
                break;
            }
            i++;
        }
        if (TextUtils.isEmpty(strSubstring)) {
            com.xiaomi.channel.commonutils.logger.b.m235a("ASSEMBLE_PUSH : receive incorrect token");
            return;
        }
        com.xiaomi.channel.commonutils.logger.b.m235a("ASSEMBLE_PUSH : receive correct token");
        i.d(this.a, this.f543a, strSubstring);
        i.m298a(this.a);
    }
}
