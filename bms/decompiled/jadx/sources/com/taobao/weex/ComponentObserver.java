package com.taobao.weex;

import android.view.View;
import com.taobao.weex.p024ui.component.WXComponent;

/* JADX INFO: loaded from: classes2.dex */
public interface ComponentObserver {
    void onCreate(WXComponent wXComponent);

    void onPreDestory(WXComponent wXComponent);

    void onViewCreated(WXComponent wXComponent, View view);
}
