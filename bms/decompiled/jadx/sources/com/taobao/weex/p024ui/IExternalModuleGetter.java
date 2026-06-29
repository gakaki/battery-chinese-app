package com.taobao.weex.p024ui;

import android.content.Context;
import com.taobao.weex.common.WXModule;

/* JADX INFO: loaded from: classes2.dex */
public interface IExternalModuleGetter {
    Class<? extends WXModule> getExternalModuleClass(String str, Context context);
}
