package com.alibaba.android.bindingx.plugin.weex;

import com.taobao.weex.WXSDKEngine;

/* JADX INFO: loaded from: classes.dex */
public class BindingX {
    private BindingX() {
    }

    public static void register() {
        WXSDKEngine.registerModule("expressionBinding", WXExpressionBindingModule.class);
        WXSDKEngine.registerModule("binding", WXBindingXModule.class);
        WXSDKEngine.registerModule("bindingx", WXBindingXModule.class);
    }
}
