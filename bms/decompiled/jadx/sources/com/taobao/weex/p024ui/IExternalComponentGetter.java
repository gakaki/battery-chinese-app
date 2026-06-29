package com.taobao.weex.p024ui;

import com.taobao.weex.WXSDKInstance;
import com.taobao.weex.p024ui.component.WXComponent;

/* JADX INFO: loaded from: classes2.dex */
public interface IExternalComponentGetter {
    Class<? extends WXComponent> getExternalComponentClass(String str, WXSDKInstance wXSDKInstance);
}
