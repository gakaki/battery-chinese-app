package com.taobao.weex.p024ui.module;

import com.alibaba.fastjson.JSONArray;
import com.alibaba.fastjson.JSONObject;
import com.taobao.weex.WXSDKInstance;
import com.taobao.weex.common.WXModule;
import com.taobao.weex.dom.binding.JSONUtils;
import com.taobao.weex.p024ui.action.ActionAddRule;
import com.taobao.weex.p024ui.action.ActionGetComponentRect;
import com.taobao.weex.p024ui.action.ActionGetLayoutDirection;
import com.taobao.weex.p024ui.action.ActionInvokeMethod;
import com.taobao.weex.p024ui.action.BasicGraphicAction;
import com.taobao.weex.p024ui.action.GraphicActionBatchBegin;
import com.taobao.weex.p024ui.action.GraphicActionBatchEnd;
import com.taobao.weex.p024ui.action.GraphicActionScrollToElement;
import com.taobao.weex.p024ui.action.UpdateComponentDataAction;
import com.taobao.weex.utils.WXLogUtils;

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

    /* JADX WARN: Removed duplicated region for block: B:32:0x0060  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public Object callDomMethod(String str, JSONArray jSONArray, long... jArr) {
        String str2;
        BasicGraphicAction actionGetLayoutDirection;
        BasicGraphicAction graphicActionBatchBegin;
        if (str == null) {
            return null;
        }
        try {
            switch (str) {
                case "getLayoutDirection":
                    if (jSONArray != null) {
                        actionGetLayoutDirection = new ActionGetLayoutDirection(this.mWXSDKInstance, jSONArray.getString(0), jSONArray.getString(1));
                        actionGetLayoutDirection.executeActionOnRender();
                        break;
                    }
                    break;
                case "scrollToElement":
                    if (jSONArray != null) {
                        new GraphicActionScrollToElement(this.mWXSDKInstance, jSONArray.size() >= 1 ? jSONArray.getString(0) : null, jSONArray.size() >= 2 ? jSONArray.getJSONObject(1) : null).executeActionOnRender();
                        break;
                    }
                    break;
                case "addRule":
                    if (jSONArray != null) {
                        new ActionAddRule(this.mWXSDKInstance.getInstanceId(), jSONArray.getString(0), jSONArray.getJSONObject(1)).executeAction();
                        break;
                    }
                    break;
                case "getComponentRect":
                    if (jSONArray != null) {
                        actionGetLayoutDirection = new ActionGetComponentRect(this.mWXSDKInstance, jSONArray.getString(0), jSONArray.getString(1));
                        actionGetLayoutDirection.executeActionOnRender();
                        break;
                    }
                    break;
                case "invokeMethod":
                    if (jSONArray != null) {
                        new ActionInvokeMethod(this.mWXSDKInstance.getInstanceId(), jSONArray.getString(0), jSONArray.getString(1), jSONArray.getJSONArray(2)).executeAction();
                        break;
                    }
                    break;
                case "updateComponentData":
                    if (jSONArray != null && jSONArray.size() >= 3) {
                        new UpdateComponentDataAction(this.mWXSDKInstance, jSONArray.getString(0), JSONUtils.toJSON(jSONArray.get(1)), jSONArray.getString(2)).executeAction();
                        break;
                    }
                    break;
                case "beginBatchMark":
                    if (jSONArray != null) {
                        graphicActionBatchBegin = new GraphicActionBatchBegin(this.mWXSDKInstance, jSONArray.size() >= 1 ? jSONArray.getString(0) : null);
                        graphicActionBatchBegin.executeActionOnRender();
                        break;
                    }
                    break;
                case "endBatchMark":
                    graphicActionBatchBegin = new GraphicActionBatchEnd(this.mWXSDKInstance, jSONArray.size() >= 1 ? jSONArray.getString(0) : null);
                    graphicActionBatchBegin.executeActionOnRender();
                    break;
                default:
                    WXLogUtils.m5037e("Unknown dom action.");
                    break;
            }
        } catch (ClassCastException unused) {
            str2 = "Dom module call arguments format error!!";
            WXLogUtils.m5037e(str2);
            return null;
        } catch (IndexOutOfBoundsException e) {
            e.printStackTrace();
            str2 = "Dom module call miss arguments.";
            WXLogUtils.m5037e(str2);
            return null;
        }
        return null;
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
}
