package com.alibaba.android.bindingx.core.internal;

import android.content.Context;
import android.text.TextUtils;
import android.view.View;
import com.alibaba.android.bindingx.core.BindingXCore;
import com.alibaba.android.bindingx.core.BindingXJSFunctionRegister;
import com.alibaba.android.bindingx.core.BindingXPropertyInterceptor;
import com.alibaba.android.bindingx.core.IEventHandler;
import com.alibaba.android.bindingx.core.LogProxy;
import com.alibaba.android.bindingx.core.PlatformManager;
import com.taobao.weex.p023el.parse.Operators;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.LinkedList;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public abstract class AbstractEventHandler implements IEventHandler {
    protected String mAnchorInstanceId;
    protected BindingXCore.JavaScriptCallback mCallback;
    protected Context mContext;
    protected ExpressionPair mExitExpressionPair;
    protected volatile Map<String, List<ExpressionHolder>> mExpressionHoldersMap;
    protected Object[] mExtensionParams;
    protected String mInstanceId;
    protected volatile Map<String, ExpressionPair> mInterceptorsMap;
    protected PlatformManager mPlatformManager;
    protected String mToken;
    protected final Map<String, Object> mScope = new HashMap();
    private Cache<String, Expression> mCachedExpressionMap = new Cache<>(16);

    static class Cache<K, V> extends LinkedHashMap<K, V> {
        private int maxSize;

        Cache(int i) {
            super(4, 0.75f, true);
            this.maxSize = Math.max(i, 4);
        }

        @Override // java.util.LinkedHashMap
        protected boolean removeEldestEntry(Map.Entry entry) {
            return size() > this.maxSize;
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:9:0x0026  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public AbstractEventHandler(Context context, PlatformManager platformManager, Object... objArr) {
        String str;
        this.mContext = context;
        this.mPlatformManager = platformManager;
        if (objArr == null || objArr.length <= 0) {
            str = null;
        } else {
            Object obj = objArr[0];
            if (obj instanceof String) {
                str = (String) obj;
            }
        }
        this.mInstanceId = str;
    }

    private void applyFunctionsToScope() {
        JSMath.applyToScope(this.mScope);
        TimingFunctions.applyToScope(this.mScope);
        Map<String, JSFunctionInterface> jSFunctions = BindingXJSFunctionRegister.getInstance().getJSFunctions();
        if (jSFunctions == null || jSFunctions.isEmpty()) {
            return;
        }
        this.mScope.putAll(jSFunctions);
    }

    private void transformArgs(String str, List<Map<String, Object>> list) {
        Map<String, Object> map;
        if (this.mExpressionHoldersMap == null) {
            this.mExpressionHoldersMap = new HashMap();
        }
        for (Map<String, Object> map2 : list) {
            String stringValue = Utils.getStringValue(map2, BindingXConstants.KEY_ELEMENT);
            String stringValue2 = Utils.getStringValue(map2, "instanceId");
            String stringValue3 = Utils.getStringValue(map2, "property");
            ExpressionPair expressionPair = Utils.getExpressionPair(map2, BindingXConstants.KEY_EXPRESSION);
            Object obj = map2.get(BindingXConstants.KEY_CONFIG);
            if (obj == null || !(obj instanceof Map)) {
                map = null;
            } else {
                try {
                    map = Utils.toMap(new JSONObject((Map) obj));
                } catch (Exception e) {
                    LogProxy.m708e("parse config failed", e);
                    map = null;
                }
            }
            Map<String, Object> map3 = map;
            if (TextUtils.isEmpty(stringValue) || TextUtils.isEmpty(stringValue3) || expressionPair == null) {
                LogProxy.m707e("skip illegal binding args[" + stringValue + "," + stringValue3 + "," + expressionPair + Operators.ARRAY_END_STR);
            } else {
                ExpressionHolder expressionHolder = new ExpressionHolder(stringValue, stringValue2, expressionPair, stringValue3, str, map3);
                List<ExpressionHolder> arrayList = this.mExpressionHoldersMap.get(stringValue);
                if (arrayList == null) {
                    arrayList = new ArrayList<>(4);
                    this.mExpressionHoldersMap.put(stringValue, arrayList);
                } else if (!arrayList.contains(expressionHolder)) {
                }
                arrayList.add(expressionHolder);
            }
        }
    }

    private void tryInterceptAllIfNeeded(Map<String, Object> map) {
        if (this.mInterceptorsMap == null || this.mInterceptorsMap.isEmpty()) {
            return;
        }
        for (Map.Entry<String, ExpressionPair> entry : this.mInterceptorsMap.entrySet()) {
            String key = entry.getKey();
            ExpressionPair value = entry.getValue();
            if (!TextUtils.isEmpty(key) && value != null) {
                performInterceptIfNeeded(key, value, map);
            }
        }
    }

    protected void clearExpressions() {
        LogProxy.m705d("all expression are cleared");
        if (this.mExpressionHoldersMap != null) {
            this.mExpressionHoldersMap.clear();
            this.mExpressionHoldersMap = null;
        }
        this.mExitExpressionPair = null;
    }

    protected void consumeExpression(Map<String, List<ExpressionHolder>> map, Map<String, Object> map2, String str) {
        String str2;
        String str3;
        Map<String, Object> map3 = map2;
        tryInterceptAllIfNeeded(map3);
        if (map == null) {
            str3 = "expression args is null";
        } else {
            if (!map.isEmpty()) {
                int i = 2;
                if (LogProxy.sEnableLog) {
                    LogProxy.m705d(String.format(Locale.getDefault(), "consume expression with %d tasks. event type is %s", Integer.valueOf(map.size()), str));
                }
                LinkedList linkedList = new LinkedList();
                Iterator<List<ExpressionHolder>> it = map.values().iterator();
                while (it.hasNext()) {
                    for (ExpressionHolder expressionHolder : it.next()) {
                        if (str.equals(expressionHolder.eventType)) {
                            linkedList.clear();
                            Object[] objArr = this.mExtensionParams;
                            if (objArr != null && objArr.length > 0) {
                                Collections.addAll(linkedList, objArr);
                            }
                            String str4 = TextUtils.isEmpty(expressionHolder.targetInstanceId) ? this.mInstanceId : expressionHolder.targetInstanceId;
                            if (!TextUtils.isEmpty(str4)) {
                                linkedList.add(str4);
                            }
                            ExpressionPair expressionPair = expressionHolder.expressionPair;
                            if (ExpressionPair.isValid(expressionPair)) {
                                Expression expression = this.mCachedExpressionMap.get(expressionPair.transformed);
                                if (expression == null) {
                                    expression = new Expression(expressionPair.transformed);
                                    this.mCachedExpressionMap.put(expressionPair.transformed, expression);
                                }
                                Object objExecute = expression.execute(map3);
                                if (objExecute == null) {
                                    str2 = "failed to execute expression,expression result is null";
                                } else if (((objExecute instanceof Double) && Double.isNaN(((Double) objExecute).doubleValue())) || ((objExecute instanceof Float) && Float.isNaN(((Float) objExecute).floatValue()))) {
                                    str2 = "failed to execute expression,expression result is NaN";
                                } else {
                                    View viewFindViewBy = this.mPlatformManager.getViewFinder().findViewBy(expressionHolder.targetRef, linkedList.toArray());
                                    BindingXPropertyInterceptor bindingXPropertyInterceptor = BindingXPropertyInterceptor.getInstance();
                                    String str5 = expressionHolder.prop;
                                    PlatformManager.IDeviceResolutionTranslator resolutionTranslator = this.mPlatformManager.getResolutionTranslator();
                                    Map<String, Object> map4 = expressionHolder.config;
                                    Object[] objArr2 = new Object[i];
                                    objArr2[0] = expressionHolder.targetRef;
                                    objArr2[1] = str4;
                                    bindingXPropertyInterceptor.performIntercept(viewFindViewBy, str5, objExecute, resolutionTranslator, map4, objArr2);
                                    if (viewFindViewBy == null) {
                                        LogProxy.m707e("failed to execute expression,target view not found.[ref:" + expressionHolder.targetRef + Operators.ARRAY_END_STR);
                                        map3 = map2;
                                        i = 2;
                                    } else {
                                        i = 2;
                                        this.mPlatformManager.getViewUpdater().synchronouslyUpdateViewOnUIThread(viewFindViewBy, expressionHolder.prop, objExecute, this.mPlatformManager.getResolutionTranslator(), expressionHolder.config, expressionHolder.targetRef, str4);
                                        map3 = map2;
                                    }
                                }
                                LogProxy.m707e(str2);
                            }
                        } else {
                            LogProxy.m705d("skip expression with wrong event type.[expected:" + str + ",found:" + expressionHolder.eventType + Operators.ARRAY_END_STR);
                        }
                    }
                    map3 = map2;
                }
                return;
            }
            str3 = "no expression need consumed";
        }
        LogProxy.m707e(str3);
    }

    protected boolean evaluateExitExpression(ExpressionPair expressionPair, Map<String, Object> map) {
        boolean zBooleanValue;
        if (ExpressionPair.isValid(expressionPair)) {
            try {
                zBooleanValue = ((Boolean) new Expression(expressionPair.transformed).execute(map)).booleanValue();
            } catch (Exception e) {
                LogProxy.m708e("evaluateExitExpression failed. ", e);
                zBooleanValue = false;
            }
        } else {
            zBooleanValue = false;
        }
        if (zBooleanValue) {
            clearExpressions();
            try {
                onExit(map);
            } catch (Exception e2) {
                LogProxy.m708e("execute exit expression failed: ", e2);
            }
            LogProxy.m705d("exit = true,consume finished");
        }
        return zBooleanValue;
    }

    @Override // com.alibaba.android.bindingx.core.IEventHandler
    public void onBindExpression(String str, Map<String, Object> map, ExpressionPair expressionPair, List<Map<String, Object>> list, BindingXCore.JavaScriptCallback javaScriptCallback) {
        clearExpressions();
        transformArgs(str, list);
        this.mCallback = javaScriptCallback;
        this.mExitExpressionPair = expressionPair;
        if (!this.mScope.isEmpty()) {
            this.mScope.clear();
        }
        applyFunctionsToScope();
    }

    @Override // com.alibaba.android.bindingx.core.IEventHandler
    public void onDestroy() {
        this.mCachedExpressionMap.clear();
        BindingXPropertyInterceptor.getInstance().clearCallbacks();
    }

    protected abstract void onExit(Map<String, Object> map);

    protected abstract void onUserIntercept(String str, Map<String, Object> map);

    @Override // com.alibaba.android.bindingx.core.IEventInterceptor
    public void performInterceptIfNeeded(String str, ExpressionPair expressionPair, Map<String, Object> map) {
        if (ExpressionPair.isValid(expressionPair)) {
            try {
                if (((Boolean) new Expression(expressionPair.transformed).execute(map)).booleanValue()) {
                    onUserIntercept(str, map);
                }
            } catch (Exception e) {
                LogProxy.m708e("evaluate interceptor [" + str + "] expression failed. ", e);
            }
        }
    }

    @Override // com.alibaba.android.bindingx.core.IEventHandler
    public void setAnchorInstanceId(String str) {
        this.mAnchorInstanceId = str;
    }

    @Override // com.alibaba.android.bindingx.core.IEventHandler
    public void setExtensionParams(Object[] objArr) {
        this.mExtensionParams = objArr;
    }

    @Override // com.alibaba.android.bindingx.core.IEventHandler
    public void setGlobalConfig(Map<String, Object> map) {
    }

    @Override // com.alibaba.android.bindingx.core.IEventInterceptor
    public void setInterceptors(Map<String, ExpressionPair> map) {
        this.mInterceptorsMap = map;
    }

    @Override // com.alibaba.android.bindingx.core.IEventHandler
    public void setToken(String str) {
        this.mToken = str;
    }
}
