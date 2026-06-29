package com.alibaba.android.bindingx.core.internal;

import com.alibaba.android.bindingx.core.LogProxy;
import com.taobao.weex.p024ui.component.richtext.node.RichTextNode;
import io.dcloud.common.constant.AbsoluteConst;
import java.util.ArrayList;
import java.util.Map;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;
import org.json.JSONTokener;

/* JADX INFO: loaded from: classes.dex */
class Expression {
    private JSONObject root;

    Expression(String str) {
        try {
            this.root = (JSONObject) new JSONTokener(str).nextValue();
        } catch (Throwable th) {
            LogProxy.m708e("[Expression] expression is illegal. \n ", th);
        }
    }

    Expression(JSONObject jSONObject) {
        this.root = jSONObject;
    }

    private boolean equal(Object obj, Object obj2) {
        return ((obj instanceof JSObjectInterface) && (obj2 instanceof JSObjectInterface)) ? obj == obj2 : ((obj instanceof String) && (obj2 instanceof String)) ? obj.equals(obj2) : ((obj instanceof Boolean) && (obj2 instanceof Boolean)) ? toBoolean(obj) == toBoolean(obj2) : toNumber(obj) == toNumber(obj2);
    }

    private Object execute(JSONObject jSONObject, Map<String, Object> map) throws JSONException {
        JSONArray jSONArrayOptJSONArray;
        int i;
        String string = jSONObject.getString("type");
        jSONArrayOptJSONArray = jSONObject.optJSONArray(RichTextNode.CHILDREN);
        string.hashCode();
        string.hashCode();
        switch (string) {
            case "CallExpression":
                JSFunctionInterface jSFunctionInterface = (JSFunctionInterface) execute(jSONArrayOptJSONArray.getJSONObject(0), map);
                ArrayList<Object> arrayList = new ArrayList<>();
                JSONArray jSONArray = jSONArrayOptJSONArray.getJSONObject(1).getJSONArray(RichTextNode.CHILDREN);
                for (i = 0; i < jSONArray.length(); i++) {
                    arrayList.add(execute(jSONArray.getJSONObject(i), map));
                }
                return jSFunctionInterface.execute(arrayList);
            case "!":
                return Boolean.valueOf(!toBoolean(execute(jSONArrayOptJSONArray.getJSONObject(0), map)));
            case "%":
                return Double.valueOf(toNumber(execute(jSONArrayOptJSONArray.getJSONObject(0), map)) % toNumber(execute(jSONArrayOptJSONArray.getJSONObject(1), map)));
            case "*":
                return Double.valueOf(toNumber(execute(jSONArrayOptJSONArray.getJSONObject(0), map)) * toNumber(execute(jSONArrayOptJSONArray.getJSONObject(1), map)));
            case "+":
                return Double.valueOf(toNumber(execute(jSONArrayOptJSONArray.getJSONObject(0), map)) + toNumber(execute(jSONArrayOptJSONArray.getJSONObject(1), map)));
            case "-":
                return Double.valueOf(toNumber(execute(jSONArrayOptJSONArray.getJSONObject(0), map)) - toNumber(execute(jSONArrayOptJSONArray.getJSONObject(1), map)));
            case "/":
                return Double.valueOf(toNumber(execute(jSONArrayOptJSONArray.getJSONObject(0), map)) / toNumber(execute(jSONArrayOptJSONArray.getJSONObject(1), map)));
            case "<":
                return Boolean.valueOf(toNumber(execute(jSONArrayOptJSONArray.getJSONObject(0), map)) < toNumber(execute(jSONArrayOptJSONArray.getJSONObject(1), map)));
            case ">":
                return Boolean.valueOf(toNumber(execute(jSONArrayOptJSONArray.getJSONObject(0), map)) > toNumber(execute(jSONArrayOptJSONArray.getJSONObject(1), map)));
            case "?":
                return ((Boolean) execute(jSONArrayOptJSONArray.getJSONObject(0), map)).booleanValue() ? execute(jSONArrayOptJSONArray.getJSONObject(1), map) : execute(jSONArrayOptJSONArray.getJSONObject(2), map);
            case "!=":
                return Boolean.valueOf(!equal(execute(jSONArrayOptJSONArray.getJSONObject(0), map), execute(jSONArrayOptJSONArray.getJSONObject(1), map)));
            case "&&":
                Object objExecute = execute(jSONArrayOptJSONArray.getJSONObject(0), map);
                return !toBoolean(objExecute) ? objExecute : execute(jSONArrayOptJSONArray.getJSONObject(1), map);
            case "**":
                return Double.valueOf(Math.pow(toNumber(execute(jSONArrayOptJSONArray.getJSONObject(0), map)), toNumber(execute(jSONArrayOptJSONArray.getJSONObject(1), map))));
            case "<=":
                return Boolean.valueOf(toNumber(execute(jSONArrayOptJSONArray.getJSONObject(0), map)) <= toNumber(execute(jSONArrayOptJSONArray.getJSONObject(1), map)));
            case "==":
                return Boolean.valueOf(equal(execute(jSONArrayOptJSONArray.getJSONObject(0), map), execute(jSONArrayOptJSONArray.getJSONObject(1), map)));
            case ">=":
                return Boolean.valueOf(toNumber(execute(jSONArrayOptJSONArray.getJSONObject(0), map)) >= toNumber(execute(jSONArrayOptJSONArray.getJSONObject(1), map)));
            case "||":
                Object objExecute2 = execute(jSONArrayOptJSONArray.getJSONObject(0), map);
                return toBoolean(objExecute2) ? objExecute2 : execute(jSONArrayOptJSONArray.getJSONObject(1), map);
            case "!==":
                return Boolean.valueOf(!strictlyEqual(execute(jSONArrayOptJSONArray.getJSONObject(0), map), execute(jSONArrayOptJSONArray.getJSONObject(1), map)));
            case "===":
                return Boolean.valueOf(strictlyEqual(execute(jSONArrayOptJSONArray.getJSONObject(0), map), execute(jSONArrayOptJSONArray.getJSONObject(1), map)));
            case "NumericLiteral":
                return Double.valueOf(jSONObject.getDouble("value"));
            case "Identifier":
                return map.get(jSONObject.getString("value"));
            case "StringLiteral":
                return jSONObject.getString("value");
            case "BooleanLiteral":
                return Boolean.valueOf(jSONObject.getBoolean("value"));
            default:
                return null;
        }
    }

    private boolean strictlyEqual(Object obj, Object obj2) {
        if ((obj instanceof JSObjectInterface) && !(obj2 instanceof JSObjectInterface)) {
            return false;
        }
        if ((obj instanceof Boolean) && !(obj2 instanceof Boolean)) {
            return false;
        }
        if (!(obj instanceof Double) || (obj2 instanceof Double)) {
            return (!(obj instanceof String) || (obj2 instanceof String)) && obj == obj2;
        }
        return false;
    }

    private boolean toBoolean(Object obj) {
        return obj instanceof String ? "".equals(obj) : obj instanceof Double ? ((Double) obj).doubleValue() != 0.0d : ((Boolean) obj).booleanValue();
    }

    private double toNumber(Object obj) {
        return obj instanceof String ? Double.parseDouble((String) obj) : obj instanceof Boolean ? ((Boolean) obj).booleanValue() ? 1.0d : 0.0d : ((Double) obj).doubleValue();
    }

    private String toString(Object obj) {
        return obj instanceof Boolean ? ((Boolean) obj).booleanValue() ? AbsoluteConst.TRUE : AbsoluteConst.FALSE : obj instanceof Double ? Double.toString(((Double) obj).doubleValue()) : (String) obj;
    }

    Object execute(Map<String, Object> map) {
        return execute(this.root, map);
    }
}
