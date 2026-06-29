package io.dcloud.invocation;

import android.content.Intent;
import android.os.Build;
import android.text.TextUtils;
import android.util.Log;
import androidx.core.app.ActivityCompat;
import androidx.core.content.PermissionChecker;
import com.taobao.weex.p023el.parse.Operators;
import io.dcloud.common.DHInterface.AbsMgr;
import io.dcloud.common.DHInterface.IApp;
import io.dcloud.common.DHInterface.IEventCallback;
import io.dcloud.common.DHInterface.IFeature;
import io.dcloud.common.DHInterface.ISysEventListener;
import io.dcloud.common.DHInterface.IWebview;
import io.dcloud.common.DHInterface.message.action.PermissionRequestAction;
import io.dcloud.common.adapter.p028io.DHFile;
import io.dcloud.common.adapter.p029ui.AdaFrameView;
import io.dcloud.common.adapter.p029ui.AdaUniWebView;
import io.dcloud.common.adapter.util.PermissionUtil;
import io.dcloud.common.constant.AbsoluteConst;
import io.dcloud.common.core.permission.PermissionControler;
import io.dcloud.common.util.Deprecated_JSUtil;
import io.dcloud.common.util.JSONUtil;
import io.dcloud.common.util.JSUtil;
import io.dcloud.common.util.PdrUtil;
import io.dcloud.common.util.StringUtil;
import io.dcloud.feature.internal.sdk.SDK;
import java.lang.reflect.Array;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Map;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;
import org.json.JSONStringer;

/* JADX INFO: renamed from: io.dcloud.invocation.a */
/* JADX INFO: loaded from: classes2.dex */
public class C2537a implements IEventCallback {

    /* JADX INFO: renamed from: a */
    static HashMap<Integer, HashMap<String, C2539c>> f6661a = new HashMap<>(2);

    /* JADX INFO: renamed from: b */
    static C2537a f6662b = null;

    /* JADX INFO: renamed from: c */
    ArrayList<Integer> f6663c = new ArrayList<>();

    /* JADX INFO: renamed from: io.dcloud.invocation.a$a */
    class a extends PermissionUtil.Request {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ JSONArray f6664a;

        /* JADX INFO: renamed from: b */
        final /* synthetic */ IWebview f6665b;

        /* JADX INFO: renamed from: c */
        final /* synthetic */ String[] f6666c;

        /* JADX INFO: renamed from: d */
        final /* synthetic */ JSONArray f6667d;

        /* JADX INFO: renamed from: e */
        final /* synthetic */ JSONArray f6668e;

        /* JADX INFO: renamed from: f */
        final /* synthetic */ JSONArray f6669f;

        a(JSONArray jSONArray, IWebview iWebview, String[] strArr, JSONArray jSONArray2, JSONArray jSONArray3, JSONArray jSONArray4) {
            this.f6664a = jSONArray;
            this.f6665b = iWebview;
            this.f6666c = strArr;
            this.f6667d = jSONArray2;
            this.f6668e = jSONArray3;
            this.f6669f = jSONArray4;
        }

        @Override // io.dcloud.common.adapter.util.PermissionUtil.Request
        public void onDenied(String str) {
            String strConvertNativePermission = PermissionUtil.convertNativePermission(str);
            try {
                if (ActivityCompat.shouldShowRequestPermissionRationale(this.f6665b.getActivity(), strConvertNativePermission)) {
                    this.f6668e.put(strConvertNativePermission);
                } else {
                    this.f6669f.put(strConvertNativePermission);
                }
            } catch (RuntimeException unused) {
            }
            C2537a.this.m7059a(this.f6665b, this.f6666c, this.f6667d, this.f6664a, this.f6668e, this.f6669f);
        }

        @Override // io.dcloud.common.adapter.util.PermissionUtil.Request
        public void onGranted(String str) {
            this.f6664a.put(PermissionUtil.convertNativePermission(str));
            C2537a.this.m7059a(this.f6665b, this.f6666c, this.f6667d, this.f6664a, this.f6668e, this.f6669f);
        }
    }

    /* JADX INFO: renamed from: io.dcloud.invocation.a$b */
    class b implements ISysEventListener {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ IWebview f6671a;

        /* JADX INFO: renamed from: b */
        final /* synthetic */ String f6672b;

        b(IWebview iWebview, String str) {
            this.f6671a = iWebview;
            this.f6672b = str;
        }

        @Override // io.dcloud.common.DHInterface.ISysEventListener
        public boolean onExecute(ISysEventListener.SysEventType sysEventType, Object obj) {
            if (sysEventType != ISysEventListener.SysEventType.onActivityResult) {
                return false;
            }
            Object[] objArr = (Object[]) obj;
            int iIntValue = ((Integer) objArr[0]).intValue();
            int iIntValue2 = ((Integer) objArr[1]).intValue();
            Intent intent = (Intent) objArr[2];
            StringBuffer stringBuffer = new StringBuffer(Operators.ARRAY_START_STR);
            stringBuffer.append(iIntValue);
            stringBuffer.append(",").append(iIntValue2);
            if (intent != null) {
                stringBuffer.append(",").append(C2537a.m7051a(this.f6671a, intent));
            }
            stringBuffer.append(Operators.ARRAY_END_STR);
            Deprecated_JSUtil.execCallback(this.f6671a, this.f6672b, stringBuffer.toString(), JSUtil.f5263OK, true, true);
            return true;
        }
    }

    /* JADX INFO: renamed from: io.dcloud.invocation.a$c */
    class c implements IEventCallback {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ IWebview f6674a;

        /* JADX INFO: renamed from: b */
        final /* synthetic */ ISysEventListener f6675b;

        c(IWebview iWebview, ISysEventListener iSysEventListener) {
            this.f6674a = iWebview;
            this.f6675b = iSysEventListener;
        }

        @Override // io.dcloud.common.DHInterface.IEventCallback
        public Object onCallBack(String str, Object obj) {
            if (!PdrUtil.isEquals(str, AbsoluteConst.EVENTS_WINDOW_CLOSE) && !PdrUtil.isEquals(str, AbsoluteConst.EVENTS_CLOSE)) {
                return null;
            }
            this.f6674a.obtainApp().unregisterSysEventListener(this.f6675b, ISysEventListener.SysEventType.onActivityResult);
            return null;
        }
    }

    /* JADX INFO: renamed from: io.dcloud.invocation.a$d */
    static /* synthetic */ class d {

        /* JADX INFO: renamed from: a */
        static final /* synthetic */ int[] f6677a;

        static {
            int[] iArr = new int[ISysEventListener.SysEventType.values().length];
            f6677a = iArr;
            try {
                iArr[ISysEventListener.SysEventType.onActivityResult.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
        }
    }

    public C2537a(AbsMgr absMgr) {
        f6662b = this;
    }

    /* JADX INFO: renamed from: b */
    static void m7064b(Class cls, JSONStringer jSONStringer, ArrayList<String> arrayList) throws JSONException {
        for (Class superclass = cls.getSuperclass(); superclass != null; superclass = superclass.getSuperclass()) {
            String name = superclass.getName();
            if (!arrayList.contains(name)) {
                jSONStringer.value(name);
                arrayList.add(name);
                m7061a(superclass, jSONStringer, arrayList);
            }
            if (superclass == Object.class) {
                return;
            }
        }
    }

    @Override // io.dcloud.common.DHInterface.IEventCallback
    public Object onCallBack(String str, Object obj) {
        if (!PdrUtil.isEquals(str, AbsoluteConst.EVENTS_CLOSE) || !(obj instanceof IWebview)) {
            return null;
        }
        try {
            ((AdaFrameView) ((IWebview) obj).obtainFrameView()).removeFrameViewListener(this);
            this.f6663c.remove(Integer.valueOf(((IWebview) obj).hashCode()));
            HashMap<String, C2539c> mapRemove = f6661a.remove(Integer.valueOf(((IWebview) obj).hashCode()));
            if (mapRemove == null) {
                return null;
            }
            for (Map.Entry<String, C2539c> entry : mapRemove.entrySet()) {
                f6661a.remove(entry.getKey());
                entry.getValue().m7096a();
            }
            return null;
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    /* JADX INFO: renamed from: a */
    public String m7067a(IWebview iWebview, String str, String[] strArr) {
        C2539c c2539cRemove;
        JSONArray jSONArray;
        int i;
        ArrayList arrayList;
        JSONArray jSONArray2;
        String strM7063b;
        Class cls;
        String str2;
        C2539c c2539cM7065a;
        Object objM7073a;
        JSONArray jSONArray3;
        if (!this.f6663c.contains(Integer.valueOf(iWebview.hashCode()))) {
            this.f6663c.add(Integer.valueOf(iWebview.hashCode()));
            ((AdaFrameView) iWebview.obtainFrameView()).addFrameViewListener(this);
        }
        int i2 = 0;
        if ("__Instance".equals(str)) {
            String str3 = strArr[0];
            String str4 = strArr[1];
            if (strArr.length <= 2 || PdrUtil.isEmpty(strArr[2])) {
                jSONArray3 = null;
            } else {
                JSONArray jSONArrayCreateJSONArray = JSONUtil.createJSONArray(strArr[2]);
                JSONObject jSONObject = JSONUtil.getJSONObject(jSONArrayCreateJSONArray, 0);
                zOptBoolean = jSONObject != null ? "boolean".equals(jSONObject.optString("type")) ? jSONObject.optBoolean("value") : true ^ PdrUtil.isEquals("__super__constructor__", JSONUtil.getString(jSONObject, "value")) : true;
                jSONArray3 = jSONArrayCreateJSONArray;
            }
            if (!zOptBoolean) {
                return null;
            }
            try {
                m7057a(iWebview, str3, new C2539c(iWebview, this, C2540d.m7100a(str4), str3, jSONArray3));
                return null;
            } catch (Exception e) {
                String strM7053a = m7053a(e, "new " + str4);
                Log.e("InvProxy", "NativeObject.execMethod __Instance " + str4 + " method ; params=" + jSONArray3 + e);
                return strM7053a;
            }
        }
        if ("release".equals(str) || "__autoCollection".equals(str)) {
            String str5 = strArr[0];
            HashMap<String, C2539c> mapM7055a = m7055a(iWebview);
            if (mapM7055a == null || (c2539cRemove = mapM7055a.remove(str5)) == null) {
                return null;
            }
            c2539cRemove.m7096a();
            return null;
        }
        if ("getWebviewById".equals(str)) {
            return m7063b(iWebview, SDK.obtainWebview(iWebview.obtainFrameView().obtainApp().obtainAppId(), strArr[0]).obtainWebview());
        }
        if ("currentWebview".equals(str)) {
            return iWebview instanceof AdaUniWebView ? "" : m7063b(iWebview, iWebview.obtainWebview());
        }
        if ("getContext".equals(str)) {
            String str6 = strArr[0];
            String strM7063b2 = m7063b(iWebview, iWebview.getActivity());
            m7058a(iWebview, "onActivityResult", str6);
            return strM7063b2;
        }
        if ("importFields".equals(str)) {
            C2539c c2539cM7065a2 = m7065a(iWebview, strArr[0]);
            if (c2539cM7065a2 != null) {
                return JSUtil.wrapJsVar(c2539cM7065a2.m7095a(iWebview, c2539cM7065a2.f6684a));
            }
            return null;
        }
        if ("import".equals(str)) {
            return Deprecated_JSUtil.wrapJsVar(C2540d.m7102a(iWebview, this, strArr[0]), false);
        }
        if ("__plusGetAttribute".equals(str)) {
            String str7 = strArr[0];
            String str8 = strArr[1];
            C2539c c2539cM7065a3 = m7065a(iWebview, str7);
            if (c2539cM7065a3 == null || (objM7073a = C2539c.m7073a(c2539cM7065a3.f6685b, c2539cM7065a3.f6686c, str8)) == null) {
                return null;
            }
            return m7063b(iWebview, objM7073a);
        }
        if ("__plusSetAttribute".equals(str)) {
            String str9 = strArr[0];
            String str10 = strArr[1];
            JSONArray jSONArrayCreateJSONArray2 = JSONUtil.createJSONArray(strArr[2]);
            C2539c c2539cM7065a4 = m7065a(iWebview, str9);
            if (c2539cM7065a4 == null) {
                return null;
            }
            C2539c.m7085b(iWebview, this, c2539cM7065a4.f6685b, c2539cM7065a4.f6686c, str10, jSONArrayCreateJSONArray2);
            return null;
        }
        if ("implements".equals(str)) {
            String str11 = strArr[0];
            C2538b c2538b = new C2538b(iWebview, strArr[1], JSONUtil.createJSONArray(strArr[2]), strArr[3]);
            c2538b.f6678a = str11;
            return m7063b(iWebview, c2538b.m7069a(null));
        }
        if ("__loadDylib".equals(str) || "__release".equals(str)) {
            return null;
        }
        if ("__inheritList".equals(str)) {
            String str12 = strArr[0];
            try {
                String str13 = strArr[1];
                strM7063b = (TextUtils.isEmpty(str13) || (c2539cM7065a = m7065a(iWebview, str13)) == null) ? C2540d.m7111b(str12) : C2540d.m7112c(c2539cM7065a.f6685b);
            } catch (Exception e2) {
                strM7063b = m7053a(e2, "importClass " + str12);
            }
        } else {
            if ("__execCFunction".equals(str)) {
                return null;
            }
            if ("__newObject".equals(str)) {
                String str14 = strArr[0];
                JSONArray jSONArrayCreateJSONArray3 = JSONUtil.createJSONArray(strArr[1]);
                try {
                    strM7063b = m7063b(iWebview, C2539c.m7072a(iWebview, this, C2540d.m7100a(str14), jSONArrayCreateJSONArray3));
                } catch (Exception e3) {
                    String strM7053a2 = m7053a(e3, "newObject " + str14);
                    Log.e("InvProxy", "NativeObject.execMethod __newObject " + str14 + " method ; params=" + jSONArrayCreateJSONArray3 + e3);
                    return strM7053a2;
                }
            } else if ("__execStatic".equals(str)) {
                String str15 = strArr[0];
                String str16 = strArr[1];
                if (m7062a(str15, str16, iWebview)) {
                    return null;
                }
                JSONArray jSONArrayCreateJSONArray4 = (strArr.length <= 2 || PdrUtil.isEmpty(strArr[2])) ? null : JSONUtil.createJSONArray(strArr[2]);
                Class clsM7100a = C2540d.m7100a(str15);
                if (clsM7100a == null) {
                    str2 = str15;
                    cls = String.class;
                } else {
                    cls = clsM7100a;
                    str2 = null;
                }
                try {
                    Object objM7071a = C2539c.m7071a(iWebview, this, cls, str2, str16, jSONArrayCreateJSONArray4);
                    if (objM7071a == null) {
                        return null;
                    }
                    strM7063b = m7063b(iWebview, objM7071a);
                } catch (Exception e4) {
                    String strM7053a3 = m7053a(e4, "static " + cls.getName() + Operators.DOT_STR + str16);
                    Log.e("InvProxy", "NativeObject.execMethod " + str16 + " method ; params=" + cls + e4);
                    return strM7053a3;
                }
            } else {
                if (!"__exec".equals(str)) {
                    if ("__saveContent".equals(str)) {
                        DHFile.writeFile(strArr[1].toString().getBytes(), 0, iWebview.obtainFrameView().obtainApp().convert2AbsFullPath(iWebview.obtainFullUrl(), strArr[0]));
                        return null;
                    }
                    if (!"requestPermissions".equals(str)) {
                        if (!"checkPermission".equals(str)) {
                            return null;
                        }
                        String str17 = strArr[0];
                        int iCheckSelfPermission = PermissionChecker.checkSelfPermission(iWebview.getActivity(), strArr[1]);
                        if (iCheckSelfPermission == -2) {
                            i2 = -2;
                        } else if (iCheckSelfPermission == -1) {
                            i2 = -1;
                        } else if (iCheckSelfPermission != 0) {
                            i2 = iCheckSelfPermission;
                        }
                        Deprecated_JSUtil.execCallback(iWebview, str17, "{checkResult:+" + i2 + Operators.BLOCK_END_STR, JSUtil.f5263OK, true, false);
                        return null;
                    }
                    JSONArray jSONArrayCreateJSONArray5 = JSONUtil.createJSONArray(strArr[1]);
                    ArrayList arrayList2 = new ArrayList();
                    JSONArray jSONArray4 = new JSONArray();
                    JSONArray jSONArray5 = new JSONArray();
                    JSONArray jSONArray6 = new JSONArray();
                    ArrayList arrayList3 = new ArrayList();
                    int i3 = 0;
                    while (i3 < jSONArrayCreateJSONArray5.length()) {
                        String strOptString = jSONArrayCreateJSONArray5.optString(i3);
                        int iCheckSelfPermission2 = PermissionChecker.checkSelfPermission(iWebview.getActivity(), strOptString);
                        arrayList3.add(strOptString);
                        if (iCheckSelfPermission2 == 0) {
                            i = i3;
                            arrayList = arrayList3;
                            jSONArray2 = jSONArray6;
                            jSONArray4.put(strOptString);
                            m7059a(iWebview, strArr, jSONArrayCreateJSONArray5, jSONArray4, jSONArray5, jSONArray6);
                        } else if (iWebview.getActivity().getApplicationInfo().targetSdkVersion < 23 || Build.VERSION.SDK_INT < 23) {
                            jSONArray6.put(strOptString);
                            i = i3;
                            arrayList = arrayList3;
                            jSONArray2 = jSONArray6;
                            m7059a(iWebview, strArr, jSONArrayCreateJSONArray5, jSONArray4, jSONArray5, jSONArray5);
                        } else {
                            arrayList2.add(strOptString);
                            i = i3;
                            arrayList = arrayList3;
                            jSONArray2 = jSONArray6;
                        }
                        i3 = i + 1;
                        jSONArray6 = jSONArray2;
                        arrayList3 = arrayList;
                    }
                    ArrayList arrayList4 = arrayList3;
                    JSONArray jSONArray7 = jSONArray6;
                    PermissionControler.invokeUTSAndroidPermissionRequest(PermissionRequestAction.TYPE_REQUEST, (String[]) arrayList4.toArray(new String[0]));
                    if (arrayList2.size() == 0) {
                        PermissionControler.invokeUTSAndroidPermissionRequest(PermissionRequestAction.TYPE_COMPLETE, (String[]) arrayList4.toArray(new String[0]));
                        return null;
                    }
                    if (jSONArray4.length() > 0 || jSONArray7.length() > 0) {
                        ArrayList arrayList5 = new ArrayList();
                        for (int i4 = 0; i4 < jSONArray4.length(); i4++) {
                            arrayList5.add(jSONArray4.optString(i4));
                        }
                        for (int i5 = 0; i5 < jSONArray7.length(); i5++) {
                            arrayList5.add(jSONArray7.optString(i5));
                        }
                        jSONArray = jSONArray7;
                        PermissionControler.invokeUTSAndroidPermissionRequest(PermissionRequestAction.TYPE_COMPLETE, (String[]) arrayList5.toArray(new String[0]));
                    } else {
                        jSONArray = jSONArray7;
                    }
                    String[] strArr2 = (String[]) arrayList2.toArray(new String[arrayList2.size()]);
                    a aVar = new a(jSONArray4, iWebview, strArr, jSONArrayCreateJSONArray5, jSONArray5, jSONArray);
                    aVar.setTriggerRequestEvent(true);
                    PermissionUtil.requestSystemPermissions(iWebview.getActivity(), strArr2, PermissionUtil.getRequestCode(), aVar, false);
                    return null;
                }
                String str18 = strArr[0];
                String str19 = strArr[1];
                if (m7062a("", str19, iWebview)) {
                    return null;
                }
                JSONArray jSONArrayCreateJSONArray6 = JSONUtil.createJSONArray(strArr[2]);
                C2539c c2539cM7065a5 = m7065a(iWebview, str18);
                if (c2539cM7065a5 == null) {
                    return null;
                }
                try {
                    Object objM7094a = c2539cM7065a5.m7094a(iWebview, str19, jSONArrayCreateJSONArray6);
                    if (objM7094a == null) {
                        return null;
                    }
                    strM7063b = m7063b(iWebview, objM7094a);
                } catch (Exception e5) {
                    String strM7053a4 = m7053a(e5, c2539cM7065a5.f6685b.getName() + Operators.DOT_STR + str19);
                    Log.e("InvProxy", "NativeObject.execMethod " + str19 + " method ; params=" + jSONArrayCreateJSONArray6 + e5);
                    return strM7053a4;
                }
            }
        }
        return strM7063b;
    }

    /* JADX INFO: renamed from: b */
    static String m7063b(IWebview iWebview, Object obj) {
        Class<?> cls = obj.getClass();
        String strM7110b = C2540d.m7110b(cls);
        String str = (C2540d.m7109a((Class) cls) || cls == String.class || cls == CharSequence.class || cls.isArray()) ? "basic" : "object";
        StringBuffer stringBuffer = new StringBuffer();
        m7056a(iWebview, obj, cls, stringBuffer);
        return Deprecated_JSUtil.wrapJsVar(StringUtil.format("{\"type\":\"%s\", \"value\":%s, \"className\":\"%s\",\"superClassNames\":%s}", str, stringBuffer.toString(), strM7110b, m7052a((Class) cls)), false);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: a */
    public void m7059a(IWebview iWebview, String[] strArr, JSONArray jSONArray, JSONArray jSONArray2, JSONArray jSONArray3, JSONArray jSONArray4) {
        if (jSONArray.length() == jSONArray2.length() + jSONArray3.length() + jSONArray4.length()) {
            JSONObject jSONObject = new JSONObject();
            try {
                jSONObject.put("granted", jSONArray2);
                jSONObject.put("deniedPresent", jSONArray3);
                jSONObject.put("deniedAlways", jSONArray4);
            } catch (JSONException e) {
                e.printStackTrace();
            }
            Deprecated_JSUtil.execCallback(iWebview, strArr[0], jSONObject.toString(), JSUtil.f5263OK, true, false);
        }
    }

    /* JADX INFO: renamed from: a */
    private static String m7053a(Exception exc, String str) {
        Exception message;
        Object[] objArr = new Object[1];
        StringBuilder sb = new StringBuilder();
        if (exc.getCause() != null) {
            message = exc.getCause();
        } else {
            boolean zIsEmpty = TextUtils.isEmpty(exc.getMessage());
            message = exc;
            if (!zIsEmpty) {
                message = exc.getMessage();
            }
        }
        sb.append(message);
        sb.append(";at ");
        sb.append(str);
        objArr[0] = sb.toString();
        return StringUtil.format("throw '%s';", objArr);
    }

    /* JADX INFO: renamed from: a */
    private void m7058a(IWebview iWebview, String str, String str2) {
        if (d.f6677a[ISysEventListener.SysEventType.valueOf(str).ordinal()] != 1) {
            return;
        }
        b bVar = new b(iWebview, str2);
        iWebview.obtainApp().registerSysEventListener(bVar, ISysEventListener.SysEventType.onActivityResult);
        iWebview.obtainFrameView().addFrameViewListener(new c(iWebview, bVar));
    }

    /* JADX INFO: renamed from: a */
    static String m7051a(IWebview iWebview, Object obj) {
        String strValueOf;
        Class<?> cls = obj.getClass();
        String strM7110b = C2540d.m7110b(cls);
        if (cls != String.class && cls != CharSequence.class) {
            if (C2540d.m7109a((Class) cls)) {
                strValueOf = String.valueOf(obj);
            } else {
                String strM7054a = m7054a(obj);
                m7050a(iWebview, strM7054a, obj);
                return StringUtil.format("plus.ios.__Tool.New(%s, true)", Deprecated_JSUtil.wrapJsVar(StringUtil.format("{\"type\":\"%s\", \"value\":%s, \"className\":\"%s\",\"superClassNames\":%s}", "object", JSUtil.QUOTE + strM7054a + JSUtil.QUOTE, strM7110b, m7052a((Class) cls)), false));
            }
        } else {
            strValueOf = JSUtil.QUOTE + String.valueOf(obj) + JSUtil.QUOTE;
        }
        return Deprecated_JSUtil.wrapJsVar(StringUtil.format("{\"type\":\"%s\", \"value\":%s, \"className\":\"%s\",\"superClassNames\":%s}", "basic", strValueOf, strM7110b, m7052a((Class) cls)), false);
    }

    /* JADX INFO: renamed from: a */
    static String m7052a(Class cls) {
        JSONStringer jSONStringer = new JSONStringer();
        ArrayList arrayList = new ArrayList();
        try {
            jSONStringer.array();
            m7064b(cls, jSONStringer, arrayList);
            jSONStringer.endArray();
        } catch (JSONException e) {
            e.printStackTrace();
        }
        String string = jSONStringer.toString();
        return string == null ? "[]" : string;
    }

    /* JADX INFO: renamed from: a */
    static void m7061a(Class cls, JSONStringer jSONStringer, ArrayList<String> arrayList) throws JSONException {
        Class<?>[] interfaces = cls.getInterfaces();
        if (interfaces != null) {
            for (Class<?> cls2 : interfaces) {
                String name = cls2.getName();
                if (!arrayList.contains(name)) {
                    jSONStringer.value(name);
                    arrayList.add(name);
                    m7061a(cls2, jSONStringer, arrayList);
                }
            }
        }
    }

    /* JADX INFO: renamed from: a */
    static void m7056a(IWebview iWebview, Object obj, Class cls, StringBuffer stringBuffer) {
        if (cls != String.class && cls != CharSequence.class) {
            if (C2540d.m7109a(cls)) {
                stringBuffer.append(String.valueOf(obj));
                return;
            }
            if (cls.isArray()) {
                int length = Array.getLength(obj);
                stringBuffer.append(Operators.ARRAY_START_STR);
                for (int i = 0; i < length; i++) {
                    stringBuffer.append(m7063b(iWebview, C2540d.m7101a(Array.get(obj, i), cls)));
                    if (i != length - 1) {
                        stringBuffer.append(",");
                    }
                }
                stringBuffer.append(Operators.ARRAY_END_STR);
                return;
            }
            String strM7054a = m7054a(obj);
            m7050a(iWebview, strM7054a, obj);
            stringBuffer.append(JSUtil.QUOTE).append(strM7054a).append(JSUtil.QUOTE);
            return;
        }
        stringBuffer.append(JSONObject.quote(String.valueOf(obj)));
    }

    /* JADX INFO: renamed from: a */
    private static HashMap<String, C2539c> m7055a(IWebview iWebview) {
        HashMap<String, C2539c> map = f6661a.get(Integer.valueOf(iWebview.hashCode()));
        if (map != null) {
            return map;
        }
        HashMap<String, C2539c> map2 = new HashMap<>(2);
        f6661a.put(Integer.valueOf(iWebview.hashCode()), map2);
        return map2;
    }

    /* JADX INFO: renamed from: a */
    C2539c m7066a(HashMap<String, C2539c> map, String str) {
        return map.get(str);
    }

    /* JADX INFO: renamed from: a */
    C2539c m7065a(IWebview iWebview, String str) {
        return m7066a(m7055a(iWebview), str);
    }

    /* JADX INFO: renamed from: a */
    private static void m7057a(IWebview iWebview, String str, C2539c c2539c) {
        m7055a(iWebview).put(str, c2539c);
    }

    /* JADX INFO: renamed from: a */
    private static C2539c m7050a(IWebview iWebview, String str, Object obj) {
        Class<?> cls = obj.getClass();
        cls.getName();
        C2539c c2539c = new C2539c(f6662b, cls, str, obj);
        m7057a(iWebview, str, c2539c);
        return c2539c;
    }

    /* JADX INFO: renamed from: a */
    static String m7054a(Object obj) {
        return IFeature.F_INVOCATION + obj.hashCode();
    }

    /* JADX INFO: renamed from: a */
    private boolean m7062a(String str, String str2, IWebview iWebview) {
        return iWebview != null && !TextUtils.isEmpty(str) && !TextUtils.isEmpty(str2) && Boolean.parseBoolean(iWebview.obtainApp().obtainConfigProperty(IApp.ConfigProperty.CONFIG_USE_ENCRYPTION)) && "setWebContentsDebuggingEnabled".equalsIgnoreCase(str2) && (TextUtils.isEmpty(str) || "WebView".equalsIgnoreCase(str) || "android.webkit.WebView".equalsIgnoreCase(str));
    }

    /* JADX INFO: renamed from: a */
    public void m7068a(String str) {
        TextUtils.isEmpty(str);
    }
}
