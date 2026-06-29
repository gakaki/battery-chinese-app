package com.xiaomi.push;

import android.content.Context;
import com.huawei.hms.support.hianalytics.HiAnalyticsConstant;
import com.xiaomi.mipush.sdk.Constants;
import org.android.agoo.common.AgooConstants;

/* JADX INFO: loaded from: classes2.dex */
public class du extends dt {
    public du(Context context, int i) {
        super(context, i);
    }

    @Override // com.xiaomi.push.dt
    public hl a() {
        return hl.Storage;
    }

    @Override // com.xiaomi.push.al.a
    /* JADX INFO: renamed from: a */
    public String mo355a() {
        return AgooConstants.REPORT_DUPLICATE_FAIL;
    }

    @Override // com.xiaomi.push.dt
    public String b() {
        return "ram:" + j.m740a() + Constants.ACCEPT_TIME_SEPARATOR_SP + "rom:" + j.m743b() + HiAnalyticsConstant.REPORT_VAL_SEPARATOR + "ramOriginal:" + j.m745c() + Constants.ACCEPT_TIME_SEPARATOR_SP + "romOriginal:" + j.d();
    }
}
