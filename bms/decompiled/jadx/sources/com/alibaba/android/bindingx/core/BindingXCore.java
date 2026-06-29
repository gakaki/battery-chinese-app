package com.alibaba.android.bindingx.core;

import android.content.Context;
import android.text.TextUtils;
import com.alibaba.android.bindingx.core.internal.BindingXConstants;
import com.alibaba.android.bindingx.core.internal.BindingXOrientationHandler;
import com.alibaba.android.bindingx.core.internal.BindingXTimingHandler;
import com.alibaba.android.bindingx.core.internal.BindingXTouchHandler;
import com.alibaba.android.bindingx.core.internal.ExpressionPair;
import com.alibaba.android.bindingx.core.internal.Utils;
import com.taobao.weex.p023el.parse.Operators;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.UUID;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public class BindingXCore {
    private static final Map<String, ObjectCreator<IEventHandler, Context, PlatformManager>> sGlobalEventHandlerCreatorMap = new HashMap(4);
    private Map<String, Map<String, IEventHandler>> mBindingCouples;
    private final Map<String, ObjectCreator<IEventHandler, Context, PlatformManager>> mInternalEventHandlerCreatorMap = new HashMap(8);
    private final PlatformManager mPlatformManager;

    public interface JavaScriptCallback {
        void callback(Object obj);
    }

    public interface ObjectCreator<Type, ParamA, ParamB> {
        Type createWith(ParamA parama, ParamB paramb, Object... objArr);
    }

    public BindingXCore(PlatformManager platformManager) {
        this.mPlatformManager = platformManager;
        registerEventHandler("pan", new ObjectCreator<IEventHandler, Context, PlatformManager>() { // from class: com.alibaba.android.bindingx.core.BindingXCore.1
            @Override // com.alibaba.android.bindingx.core.BindingXCore.ObjectCreator
            public IEventHandler createWith(Context context, PlatformManager platformManager2, Object... objArr) {
                return new BindingXTouchHandler(context, platformManager2, objArr);
            }
        });
        registerEventHandler("orientation", new ObjectCreator<IEventHandler, Context, PlatformManager>() { // from class: com.alibaba.android.bindingx.core.BindingXCore.2
            @Override // com.alibaba.android.bindingx.core.BindingXCore.ObjectCreator
            public IEventHandler createWith(Context context, PlatformManager platformManager2, Object... objArr) {
                return new BindingXOrientationHandler(context, platformManager2, objArr);
            }
        });
        registerEventHandler(BindingXEventType.TYPE_TIMING, new ObjectCreator<IEventHandler, Context, PlatformManager>() { // from class: com.alibaba.android.bindingx.core.BindingXCore.3
            @Override // com.alibaba.android.bindingx.core.BindingXCore.ObjectCreator
            public IEventHandler createWith(Context context, PlatformManager platformManager2, Object... objArr) {
                return new BindingXTimingHandler(context, platformManager2, objArr);
            }
        });
    }

    private IEventHandler createEventHandler(Context context, String str, String str2) {
        if (this.mInternalEventHandlerCreatorMap.isEmpty() || this.mPlatformManager == null) {
            return null;
        }
        ObjectCreator<IEventHandler, Context, PlatformManager> objectCreator = this.mInternalEventHandlerCreatorMap.get(str2);
        if (objectCreator == null) {
            objectCreator = sGlobalEventHandlerCreatorMap.get(str2);
        }
        if (objectCreator != null) {
            return objectCreator.createWith(context, this.mPlatformManager, str);
        }
        return null;
    }

    private String generateToken() {
        return UUID.randomUUID().toString();
    }

    public static void registerGlobalEventHandler(String str, ObjectCreator<IEventHandler, Context, PlatformManager> objectCreator) {
        if (TextUtils.isEmpty(str) || objectCreator == null) {
            return;
        }
        sGlobalEventHandlerCreatorMap.put(str, objectCreator);
    }

    public static boolean unregisterGlobalEventHandler(String str) {
        return sGlobalEventHandlerCreatorMap.remove(str) != null;
    }

    public String doBind(Context context, String str, Map<String, Object> map, JavaScriptCallback javaScriptCallback, Object... objArr) {
        Map<String, Object> map2;
        String stringValue = Utils.getStringValue(map, BindingXConstants.KEY_EVENT_TYPE);
        String stringValue2 = Utils.getStringValue(map, "instanceId");
        LogProxy.enableLogIfNeeded(map);
        Object obj = map.get("options");
        if (obj == null || !(obj instanceof Map)) {
            map2 = null;
        } else {
            try {
                map2 = Utils.toMap(new JSONObject((Map) obj));
            } catch (Exception e) {
                LogProxy.m708e("parse external config failed.\n", e);
                map2 = null;
            }
        }
        ExpressionPair expressionPair = Utils.getExpressionPair(map, BindingXConstants.KEY_EXIT_EXPRESSION);
        return doBind(Utils.getStringValue(map, "anchor"), stringValue2, stringValue, map2, expressionPair, Utils.getRuntimeProps(map), Utils.getCustomInterceptors(map), javaScriptCallback, context, str, objArr);
    }

    public String doBind(String str, String str2, String str3, Map<String, Object> map, ExpressionPair expressionPair, List<Map<String, Object>> list, Map<String, ExpressionPair> map2, JavaScriptCallback javaScriptCallback, Context context, String str4, Object... objArr) {
        String str5;
        Map<String, Map<String, IEventHandler>> map3;
        Map<String, IEventHandler> map4;
        Map<String, IEventHandler> map5;
        IEventHandler iEventHandler = null;
        if (TextUtils.isEmpty(str3) || list == null) {
            LogProxy.m707e("doBind failed,illegal argument.[" + str3 + "," + list + Operators.ARRAY_END_STR);
            return null;
        }
        if (this.mBindingCouples != null && !TextUtils.isEmpty(str) && (map5 = this.mBindingCouples.get(str)) != null) {
            iEventHandler = map5.get(str3);
        }
        IEventHandler iEventHandler2 = iEventHandler;
        if (iEventHandler2 == null) {
            LogProxy.m705d("binding not enabled,try auto enable it.[sourceRef:" + str + ",eventType:" + str3 + Operators.ARRAY_END_STR);
            String strDoPrepare = doPrepare(context, str4, str, str2, str3, map);
            if (!TextUtils.isEmpty(strDoPrepare) && (map3 = this.mBindingCouples) != null && (map4 = map3.get(strDoPrepare)) != null) {
                iEventHandler2 = map4.get(str3);
            }
            str5 = strDoPrepare;
        } else {
            str5 = str;
        }
        if (iEventHandler2 != null) {
            iEventHandler2.onBindExpression(str3, map, expressionPair, list, javaScriptCallback);
            LogProxy.m705d("createBinding success.[exitExp:" + expressionPair + ",args:" + list + Operators.ARRAY_END_STR);
            iEventHandler2.setInterceptors(map2);
            iEventHandler2.setExtensionParams(objArr);
        } else {
            LogProxy.m707e("internal error.binding failed for ref:" + str + ",type:" + str3);
        }
        return str5;
    }

    public String doPrepare(Context context, String str, String str2, String str3, String str4, Map<String, Object> map) {
        StringBuilder sb;
        String string;
        StringBuilder sb2;
        IEventHandler iEventHandler;
        if (TextUtils.isEmpty(str4)) {
            string = "[doPrepare] failed. can not found eventType";
        } else {
            if (context != null) {
                if (TextUtils.isEmpty(str2)) {
                    str2 = generateToken();
                }
                if (this.mBindingCouples == null) {
                    this.mBindingCouples = new HashMap();
                }
                Map<String, IEventHandler> map2 = this.mBindingCouples.get(str2);
                if (map2 == null || (iEventHandler = map2.get(str4)) == null) {
                    if (map2 == null) {
                        map2 = new HashMap<>(4);
                        this.mBindingCouples.put(str2, map2);
                    }
                    IEventHandler iEventHandlerCreateEventHandler = createEventHandler(context, str, str4);
                    if (iEventHandlerCreateEventHandler != null) {
                        iEventHandlerCreateEventHandler.setAnchorInstanceId(str3);
                        iEventHandlerCreateEventHandler.setToken(str2);
                        iEventHandlerCreateEventHandler.setGlobalConfig(map);
                        if (iEventHandlerCreateEventHandler.onCreate(str2, str4)) {
                            iEventHandlerCreateEventHandler.onStart(str2, str4);
                            map2.put(str4, iEventHandlerCreateEventHandler);
                            sb2 = new StringBuilder("enableBinding success.[token:");
                        } else {
                            sb = new StringBuilder("expression enabled failed. [token:");
                            sb.append(str2);
                            sb.append(",type:");
                            sb.append(str4);
                            sb.append(Operators.ARRAY_END_STR);
                        }
                    } else {
                        sb = new StringBuilder("unknown eventType: ");
                        sb.append(str4);
                    }
                    string = sb.toString();
                } else {
                    LogProxy.m705d("you have already enabled binding,[token:" + str2 + ",type:" + str4 + Operators.ARRAY_END_STR);
                    iEventHandler.onStart(str2, str4);
                    sb2 = new StringBuilder("enableBinding success.[token:");
                }
                sb2.append(str2);
                sb2.append(",type:");
                sb2.append(str4);
                sb2.append(Operators.ARRAY_END_STR);
                LogProxy.m705d(sb2.toString());
                return str2;
            }
            string = "[doPrepare] failed. context or wxInstance is null";
        }
        LogProxy.m707e(string);
        return null;
    }

    public void doRelease() {
        Map<String, Map<String, IEventHandler>> map = this.mBindingCouples;
        if (map != null) {
            try {
                for (Map<String, IEventHandler> map2 : map.values()) {
                    if (map2 != null && !map2.isEmpty()) {
                        for (IEventHandler iEventHandler : map2.values()) {
                            if (iEventHandler != null) {
                                iEventHandler.onDestroy();
                            }
                        }
                    }
                }
                this.mBindingCouples.clear();
                this.mBindingCouples = null;
            } catch (Exception e) {
                LogProxy.m708e("release failed", e);
            }
        }
    }

    public void doUnbind(String str, String str2) {
        StringBuilder sb;
        String str3;
        StringBuilder sb2;
        LogProxy.m705d("disable binding [" + str + "," + str2 + Operators.ARRAY_END_STR);
        if (TextUtils.isEmpty(str) || TextUtils.isEmpty(str2)) {
            sb = new StringBuilder();
            str3 = "disable binding failed(0x1) [";
        } else {
            Map<String, Map<String, IEventHandler>> map = this.mBindingCouples;
            if (map == null || map.isEmpty()) {
                sb = new StringBuilder();
                str3 = "disable binding failed(0x2) [";
            } else {
                Map<String, IEventHandler> map2 = this.mBindingCouples.get(str);
                if (map2 == null || map2.isEmpty()) {
                    sb = new StringBuilder();
                    str3 = "disable binding failed(0x3) [";
                } else {
                    IEventHandler iEventHandler = map2.get(str2);
                    if (iEventHandler != null) {
                        if (iEventHandler.onDisable(str, str2)) {
                            this.mBindingCouples.remove(str);
                            sb2 = new StringBuilder("disable binding success[");
                        } else {
                            sb2 = new StringBuilder("disabled failed(0x4) [");
                        }
                        sb2.append(str);
                        sb2.append(",");
                        sb2.append(str2);
                        sb2.append(Operators.ARRAY_END_STR);
                        LogProxy.m705d(sb2.toString());
                        return;
                    }
                    sb = new StringBuilder();
                    str3 = "disable binding failed(0x4) [";
                }
            }
        }
        sb.append(str3);
        sb.append(str);
        sb.append(",");
        sb.append(str2);
        sb.append(Operators.ARRAY_END_STR);
        LogProxy.m705d(sb.toString());
    }

    public void doUnbind(Map<String, Object> map) {
        if (map == null) {
            return;
        }
        doUnbind(Utils.getStringValue(map, BindingXConstants.KEY_TOKEN), Utils.getStringValue(map, BindingXConstants.KEY_EVENT_TYPE));
    }

    public void onActivityPause() {
        Map<String, Map<String, IEventHandler>> map = this.mBindingCouples;
        if (map == null) {
            return;
        }
        try {
            Iterator<Map<String, IEventHandler>> it = map.values().iterator();
            while (it.hasNext()) {
                Iterator<IEventHandler> it2 = it.next().values().iterator();
                while (it2.hasNext()) {
                    try {
                        it2.next().onActivityPause();
                    } catch (Exception e) {
                        LogProxy.m708e("execute activity pause failed.", e);
                    }
                }
            }
        } catch (Exception e2) {
            LogProxy.m708e("activity pause failed", e2);
        }
    }

    public void onActivityResume() {
        Map<String, Map<String, IEventHandler>> map = this.mBindingCouples;
        if (map == null) {
            return;
        }
        try {
            Iterator<Map<String, IEventHandler>> it = map.values().iterator();
            while (it.hasNext()) {
                Iterator<IEventHandler> it2 = it.next().values().iterator();
                while (it2.hasNext()) {
                    try {
                        it2.next().onActivityResume();
                    } catch (Exception e) {
                        LogProxy.m708e("execute activity pause failed.", e);
                    }
                }
            }
        } catch (Exception e2) {
            LogProxy.m708e("activity pause failed", e2);
        }
    }

    public void registerEventHandler(String str, ObjectCreator<IEventHandler, Context, PlatformManager> objectCreator) {
        if (TextUtils.isEmpty(str) || objectCreator == null) {
            return;
        }
        this.mInternalEventHandlerCreatorMap.put(str, objectCreator);
    }
}
