package com.taobao.weex.p024ui.action;

import android.text.TextUtils;
import com.taobao.weex.WXSDKInstance;
import com.taobao.weex.WXSDKManager;
import com.taobao.weex.adapter.IWXUserTrackAdapter;
import com.taobao.weex.bridge.JSCallback;
import com.taobao.weex.bridge.SimpleJSCallback;
import com.taobao.weex.common.Constants;
import com.taobao.weex.p024ui.component.WXComponent;
import com.taobao.weex.p024ui.component.list.template.jni.NativeRenderObjectUtils;
import com.taobao.weex.utils.WXViewUtils;
import java.util.HashMap;

/* JADX INFO: loaded from: classes2.dex */
public class ActionGetLayoutDirection extends BasicGraphicAction {
    private final String mCallback;

    public ActionGetLayoutDirection(WXSDKInstance wXSDKInstance, String str, String str2) {
        super(wXSDKInstance, str);
        this.mCallback = str2;
    }

    private void callbackViewport(WXSDKInstance wXSDKInstance, JSCallback jSCallback) {
        HashMap map;
        Object obj;
        String str = "result";
        if (wXSDKInstance.getContainerView() != null) {
            map = new HashMap();
            map.put("direction", "ltr");
            obj = Boolean.TRUE;
        } else {
            map = new HashMap();
            map.put("result", Boolean.FALSE);
            str = IWXUserTrackAdapter.MONITOR_ERROR_MSG;
            obj = "Component does not exist";
        }
        map.put(str, obj);
        jSCallback.invoke(map);
    }

    private float getWebPxValue(int i, int i2) {
        return WXViewUtils.getWebPxByWidth(i, i2);
    }

    @Override // com.taobao.weex.p024ui.action.IExecutable
    public void executeAction() {
        String str;
        WXSDKInstance wXSDKIntance = getWXSDKIntance();
        if (wXSDKIntance == null || wXSDKIntance.isDestroy()) {
            return;
        }
        JSCallback simpleJSCallback = new SimpleJSCallback(wXSDKIntance.getInstanceId(), this.mCallback);
        if (TextUtils.isEmpty(getRef())) {
            HashMap map = new HashMap();
            map.put("result", Boolean.FALSE);
            map.put(IWXUserTrackAdapter.MONITOR_ERROR_MSG, "Illegal parameter");
            str = map;
        } else {
            if ("viewport".equalsIgnoreCase(getRef())) {
                callbackViewport(wXSDKIntance, simpleJSCallback);
                return;
            }
            WXComponent wXComponent = WXSDKManager.getInstance().getWXRenderManager().getWXComponent(getPageId(), getRef());
            if (wXComponent == null) {
                return;
            }
            int iNativeRenderObjectGetLayoutDirectionFromPathNode = NativeRenderObjectUtils.nativeRenderObjectGetLayoutDirectionFromPathNode(wXComponent.getRenderObjectPtr());
            str = iNativeRenderObjectGetLayoutDirectionFromPathNode != 0 ? (iNativeRenderObjectGetLayoutDirectionFromPathNode == 1 || iNativeRenderObjectGetLayoutDirectionFromPathNode != 2) ? "ltr" : Constants.Name.RTL : "inherit";
        }
        simpleJSCallback.invoke(str);
    }
}
