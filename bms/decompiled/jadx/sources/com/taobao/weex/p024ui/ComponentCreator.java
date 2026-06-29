package com.taobao.weex.p024ui;

import com.taobao.weex.WXSDKInstance;
import com.taobao.weex.p024ui.action.BasicComponentData;
import com.taobao.weex.p024ui.component.WXComponent;
import com.taobao.weex.p024ui.component.WXVContainer;

/* JADX INFO: loaded from: classes2.dex */
public interface ComponentCreator {
    WXComponent createInstance(WXSDKInstance wXSDKInstance, WXVContainer wXVContainer, BasicComponentData basicComponentData);
}
