package io.dcloud.feature.uniapp.p055ui;

import com.taobao.weex.bridge.Invoker;
import com.taobao.weex.bridge.JavascriptInvokable;
import com.taobao.weex.p024ui.ComponentCreator;

/* JADX INFO: loaded from: classes2.dex */
public interface AbsIComponentHolder extends ComponentCreator, JavascriptInvokable {
    Invoker getPropertyInvoker(String str);

    void loadIfNonLazy();
}
