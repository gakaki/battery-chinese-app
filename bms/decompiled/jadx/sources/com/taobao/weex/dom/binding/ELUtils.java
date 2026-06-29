package com.taobao.weex.dom.binding;

import com.alibaba.fastjson.JSON;
import com.alibaba.fastjson.JSONArray;
import com.alibaba.fastjson.JSONObject;
import com.taobao.weex.WXEnvironment;
import com.taobao.weex.p023el.parse.Operators;
import com.taobao.weex.p023el.parse.Parser;
import com.taobao.weex.p023el.parse.Token;
import com.taobao.weex.utils.WXLogUtils;

/* JADX INFO: loaded from: classes2.dex */
public class ELUtils {
    public static final String BINDING = "@binding";
    public static final String COMPONENT_PROPS = "@componentProps";
    public static final String[] EXCLUDES_BINDING = {"clickEventParams"};
    public static final String IS_COMPONENT_ROOT = "@isComponentRoot";

    public static Object bindingBlock(Object obj) {
        Object array;
        if (obj instanceof JSONObject) {
            JSONObject jSONObject = (JSONObject) obj;
            if (jSONObject.containsKey(BINDING)) {
                Object obj2 = jSONObject.get(BINDING);
                if (!(obj2 instanceof Token)) {
                    jSONObject.put(BINDING, (Object) Parser.parse(obj2.toString()));
                }
            }
            for (String str : jSONObject.keySet()) {
                if ((jSONObject.get(str) instanceof JSONObject) && ((JSONObject) jSONObject.get(str)).containsKey(BINDING)) {
                    JSONObject jSONObject2 = (JSONObject) jSONObject.get(str);
                    Object obj3 = jSONObject2.get(BINDING);
                    if (!(obj3 instanceof Token)) {
                        jSONObject2.put(BINDING, (Object) Parser.parse(obj3.toString()));
                    }
                }
            }
        } else if (obj instanceof JSONArray) {
            JSONArray jSONArray = (JSONArray) obj;
            for (int i = 0; i < jSONArray.size(); i++) {
                bindingBlock(jSONArray.get(i));
            }
        } else if (obj instanceof String) {
            String string = obj.toString();
            if (string.startsWith(Operators.BLOCK_START_STR)) {
                array = JSON.parseObject(string);
            } else if (string.startsWith(Operators.ARRAY_START_STR)) {
                array = JSON.parseArray(string);
            }
            return bindingBlock(array);
        }
        return obj;
    }

    public static boolean isBinding(Object obj) {
        if (obj instanceof JSONObject) {
            return ((JSONObject) obj).containsKey(BINDING);
        }
        if (!(obj instanceof JSONArray)) {
            return (obj instanceof String) && ((String) obj).indexOf(BINDING) >= 0;
        }
        JSONArray jSONArray = (JSONArray) obj;
        for (int i = 0; i < jSONArray.size(); i++) {
            if (isBinding(jSONArray.get(i))) {
                return true;
            }
        }
        return false;
    }

    public static Object vforBlock(Object obj) {
        if (obj instanceof JSONObject) {
            JSONObject jSONObject = (JSONObject) obj;
            if (jSONObject.containsKey(WXStatement.WX_FOR_LIST)) {
                Object obj2 = jSONObject.get(WXStatement.WX_FOR_LIST);
                if (!(obj2 instanceof Token)) {
                    jSONObject.put(WXStatement.WX_FOR_LIST, (Object) Parser.parse(obj2.toString()));
                }
            }
        } else {
            if (obj instanceof String) {
                return vforBlock(JSONObject.parseObject(obj.toString()));
            }
            if (WXEnvironment.isApkDebugable()) {
                WXLogUtils.m5038e("weex", "weex vfor is illegal " + obj);
            }
        }
        return obj;
    }
}
