package io.dcloud.p093js.map.amap;

import com.taobao.weex.p023el.parse.Operators;
import io.dcloud.common.DHInterface.IWebview;
import io.dcloud.common.adapter.p029ui.AdaUniWebView;
import io.dcloud.common.constant.AbsoluteConst;
import io.dcloud.common.util.PdrUtil;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes2.dex */
public class MapJsUtil {
    public static void execCallback(IWebview pWebViewImpl, String pCallbackId, String pMessage) {
        if (pWebViewImpl != null) {
            pWebViewImpl.executeScript((pWebViewImpl instanceof AdaUniWebView ? AbsoluteConst.JS_RUNTIME_V8_BASE : "var p=((window.__html5plus__&&__html5plus__.isReady)?__html5plus__:(navigator.plus&&navigator.plus.isReady)?navigator.plus:window.plus);") + "p.maps.__bridge__.execCallback('" + pCallbackId + "'," + pMessage + ");");
        }
    }

    public static void create_Js_Var(StringBuffer pDestScript, String pJsVar, String pJsConstructor, String pJsConParams) {
        boolean zIsEmpty = PdrUtil.isEmpty(pJsVar);
        if (!zIsEmpty) {
            pDestScript.append("var ").append(pJsVar).append("=");
        }
        StringBuffer stringBufferAppend = pDestScript.append("new ").append(pJsConstructor).append(Operators.BRACKET_START_STR);
        if (pJsConParams == null) {
            pJsConParams = "";
        }
        stringBufferAppend.append(pJsConParams).append(Operators.BRACKET_END_STR);
        if (zIsEmpty) {
            return;
        }
        pDestScript.append(";");
    }

    public static String wrapJsEvalString(String pScript, String pJsVar) {
        StringBuffer stringBuffer = new StringBuffer("(function(){");
        stringBuffer.append(pScript).append(";return ").append(pJsVar).append(";})()");
        return stringBuffer.toString();
    }

    public static void assignJsVar(StringBuffer pDestScript, String pJsVar, String pJsVarProperty, String pJsAssignValue, boolean isString) {
        pDestScript.append(pJsVar);
        if (!PdrUtil.isEmpty(pJsVarProperty)) {
            pDestScript.append(Operators.DOT_STR).append(pJsVarProperty);
        }
        pDestScript.append("=");
        if (isString) {
            pDestScript.append("'").append(pJsAssignValue).append("'").append(";");
        } else {
            pDestScript.append(pJsAssignValue).append(";");
        }
    }

    public static void assignJsVar(StringBuffer pDestScript, String pJsVar, String pJsVarProperty, String pJsAssignValue) {
        assignJsVar(pDestScript, pJsVar, pJsVarProperty, pJsAssignValue, true);
    }

    public static void assignJsVar(StringBuffer pDestScript, String pJsVar, String pJsVarProperty, double pJsAssignValue) {
        assignJsVar(pDestScript, pJsVar, pJsVarProperty, String.valueOf(pJsAssignValue), false);
    }

    public static void assignJsVar(StringBuffer pDestScript, String pJsVar, String pJsVarProperty, JSONArray pJsAssignValue) {
        StringBuffer stringBuffer = new StringBuffer(Operators.ARRAY_START_STR);
        try {
            int length = pJsAssignValue.length();
            for (int i = 0; i < length; i++) {
                stringBuffer.append(pJsAssignValue.getString(i));
                if (i != length - 1) {
                    stringBuffer.append(",");
                }
            }
        } catch (JSONException e) {
            e.printStackTrace();
        }
        stringBuffer.append(Operators.ARRAY_END_STR);
        assignJsVar(pDestScript, pJsVar, pJsVarProperty, stringBuffer.toString(), false);
    }

    public static void assignJsVar(StringBuffer pDestScript, String pJsVar, String pJsVarProperty, JSONObject pJsAssignValue) {
        assignJsVar(pDestScript, pJsVar, pJsVarProperty, pJsAssignValue.toString(), false);
    }
}
