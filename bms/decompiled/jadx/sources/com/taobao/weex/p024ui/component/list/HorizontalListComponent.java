package com.taobao.weex.p024ui.component.list;

import com.taobao.weex.WXSDKInstance;
import com.taobao.weex.annotation.Component;
import com.taobao.weex.p024ui.action.BasicComponentData;
import com.taobao.weex.p024ui.component.WXVContainer;

/* JADX INFO: loaded from: classes2.dex */
@Component(lazyload = false)
public class HorizontalListComponent extends WXListComponent {
    public HorizontalListComponent(WXSDKInstance wXSDKInstance, WXVContainer wXVContainer, boolean z, BasicComponentData basicComponentData) {
        super(wXSDKInstance, wXVContainer, z, basicComponentData);
    }

    @Override // com.taobao.weex.p024ui.component.list.BasicListComponent, com.taobao.weex.p024ui.component.Scrollable
    public int getOrientation() {
        return 0;
    }
}
