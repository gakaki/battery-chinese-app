package io.dcloud.feature.weex.extend;

import com.taobao.weex.WXSDKInstance;
import com.taobao.weex.p024ui.ComponentCreator;
import com.taobao.weex.p024ui.action.BasicComponentData;
import com.taobao.weex.p024ui.component.WXComponent;
import com.taobao.weex.p024ui.component.WXDiv;
import com.taobao.weex.p024ui.component.WXVContainer;

/* JADX INFO: loaded from: classes2.dex */
public class DCWXView extends WXDiv {

    public static class Ceator implements ComponentCreator {
        @Override // com.taobao.weex.p024ui.ComponentCreator
        public WXComponent createInstance(WXSDKInstance wXSDKInstance, WXVContainer wXVContainer, BasicComponentData basicComponentData) {
            return new DCWXView(wXSDKInstance, wXVContainer, basicComponentData);
        }
    }

    public DCWXView(WXSDKInstance wXSDKInstance, WXVContainer wXVContainer, BasicComponentData basicComponentData) {
        super(wXSDKInstance, wXVContainer, basicComponentData);
    }

    public DCWXView(WXSDKInstance wXSDKInstance, WXVContainer wXVContainer, String str, boolean z, BasicComponentData basicComponentData) {
        super(wXSDKInstance, wXVContainer, str, z, basicComponentData);
    }
}
