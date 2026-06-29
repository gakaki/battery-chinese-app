package com.taobao.weex.ui.module;

import com.alibaba.fastjson.JSONArray;
import com.alibaba.fastjson.JSONObject;
import com.taobao.weex.WXSDKInstance;
import com.taobao.weex.common.WXModule;
import com.taobao.weex.ui.action.ActionInvokeMethod;

/* JADX INFO: compiled from: r8-map-id-b4716a25f9920722ba6f2d7f7c6f40e43a654927e8ebe1c489894a7bc6a88ab4 */
/* JADX INFO: loaded from: classes2.dex */
public final class WXDomModule extends WXModule {
    public static final String UPDATE_COMPONENT_DATA = "updateComponentData";
    public static final String WXDOM = "dom";
    public static final String SCROLL_TO_ELEMENT = "scrollToElement";
    public static final String ADD_RULE = "addRule";
    public static final String GET_COMPONENT_RECT = "getComponentRect";
    public static final String INVOKE_METHOD = "invokeMethod";
    public static final String GET_COMPONENT_DIRECTION = "getLayoutDirection";
    public static final String BATCH_BEGIN = "beginBatchMark";
    public static final String BATCH_END = "endBatchMark";
    public static final String[] METHODS = {SCROLL_TO_ELEMENT, ADD_RULE, GET_COMPONENT_RECT, INVOKE_METHOD, GET_COMPONENT_DIRECTION, BATCH_BEGIN, BATCH_END};

    public WXDomModule(WXSDKInstance wXSDKInstance) {
        this.mWXSDKInstance = wXSDKInstance;
        this.mUniSDKInstance = wXSDKInstance;
    }

    public void callDomMethod(JSONObject jSONObject, long... jArr) {
        if (jSONObject == null) {
            return;
        }
        callDomMethod((String) jSONObject.get("method"), (JSONArray) jSONObject.get("args"), jArr);
    }

    public void invokeMethod(String str, String str2, JSONArray jSONArray) {
        if (str == null || str2 == null) {
            return;
        }
        new ActionInvokeMethod(this.mWXSDKInstance.getInstanceId(), str, str2, jSONArray).executeAction();
    }

    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    /* JADX WARN: Removed duplicated region for block: B:65:0x0136 A[Catch: ClassCastException -> 0x013c, IndexOutOfBoundsException -> 0x0142, TRY_LEAVE, TryCatch #2 {ClassCastException -> 0x013c, IndexOutOfBoundsException -> 0x0142, blocks: (B:5:0x0004, B:6:0x000b, B:65:0x0136, B:8:0x0010, B:12:0x001b, B:13:0x002f, B:16:0x0039, B:19:0x0041, B:21:0x005e, B:25:0x0069, B:26:0x007d, B:30:0x0088, B:32:0x008e, B:34:0x0094, B:35:0x00a0, B:39:0x00ab, B:40:0x00c7, B:44:0x00d2, B:46:0x00d8, B:48:0x00de, B:50:0x00e4, B:52:0x00ea, B:53:0x00f5, B:57:0x0100, B:58:0x0117, B:60:0x011f, B:62:0x0125, B:64:0x012b), top: B:71:0x0004 }] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public java.lang.Object callDomMethod(java.lang.String r5, com.alibaba.fastjson.JSONArray r6, long... r7) {
        /*
            Method dump skipped, instruction units count: 366
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.taobao.weex.ui.module.WXDomModule.callDomMethod(java.lang.String, com.alibaba.fastjson.JSONArray, long[]):java.lang.Object");
    }
}
