package com.taobao.weex.p024ui.flat;

import com.taobao.weex.p024ui.flat.widget.Widget;

/* JADX INFO: loaded from: classes2.dex */
public interface FlatComponent<T extends Widget> {
    T getOrCreateFlatWidget();

    boolean promoteToView(boolean z);
}
