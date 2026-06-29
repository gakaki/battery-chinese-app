package io.dcloud.feature.weex_text;

import com.taobao.weex.WXSDKInstance;
import com.taobao.weex.annotation.Component;
import com.taobao.weex.p024ui.ComponentCreator;
import com.taobao.weex.p024ui.action.BasicComponentData;
import com.taobao.weex.p024ui.component.WXComponent;
import com.taobao.weex.p024ui.component.WXComponentProp;
import com.taobao.weex.p024ui.component.WXText;
import com.taobao.weex.p024ui.component.WXVContainer;

/* JADX INFO: loaded from: classes2.dex */
@Component(lazyload = false)
public class DCWXText extends WXText {

    public static class Creator implements ComponentCreator {
        @Override // com.taobao.weex.p024ui.ComponentCreator
        public WXComponent createInstance(WXSDKInstance wXSDKInstance, WXVContainer wXVContainer, BasicComponentData basicComponentData) {
            return new DCWXText(wXSDKInstance, wXVContainer, basicComponentData);
        }
    }

    public DCWXText(WXSDKInstance wXSDKInstance, WXVContainer wXVContainer, BasicComponentData basicComponentData) {
        super(wXSDKInstance, wXVContainer, basicComponentData);
        setContentBoxMeasurement(new DCTextContentBoxMeasurement(this));
    }

    @WXComponentProp(name = "selectable")
    public void setSelectable(boolean z) {
        getHostView().enableCopy(true);
    }
}
