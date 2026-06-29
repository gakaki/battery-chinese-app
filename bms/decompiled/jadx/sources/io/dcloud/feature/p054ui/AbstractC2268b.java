package io.dcloud.feature.p054ui;

import android.content.Context;
import io.dcloud.common.DHInterface.IWebview;
import io.dcloud.common.adapter.p029ui.AdaFrameItem;
import io.dcloud.common.adapter.util.Logger;
import io.dcloud.common.adapter.util.ViewRect;
import io.dcloud.common.constant.AbsoluteConst;
import io.dcloud.common.util.Deprecated_JSUtil;
import io.dcloud.common.util.JSONUtil;
import io.dcloud.common.util.JSUtil;
import io.dcloud.common.util.JsEventUtil;
import io.dcloud.common.util.PdrUtil;
import io.dcloud.common.util.StringUtil;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import org.json.JSONArray;
import org.json.JSONObject;

/* JADX INFO: renamed from: io.dcloud.feature.ui.b */
/* JADX INFO: loaded from: classes2.dex */
public abstract class AbstractC2268b {

    /* JADX INFO: renamed from: a */
    public static byte f5965a = ViewRect.POSITION_STATIC;

    /* JADX INFO: renamed from: b */
    public static byte f5966b = ViewRect.POSITION_ABSOLUTE;

    /* JADX INFO: renamed from: c */
    public static byte f5967c = ViewRect.POSITION_DOCK;

    /* JADX INFO: renamed from: d */
    public static byte f5968d = ViewRect.DOCK_LEFT;

    /* JADX INFO: renamed from: e */
    public static byte f5969e = ViewRect.DOCK_RIGHT;

    /* JADX INFO: renamed from: f */
    public static byte f5970f = ViewRect.DOCK_TOP;

    /* JADX INFO: renamed from: g */
    public static byte f5971g = ViewRect.DOCK_BOTTOM;

    /* JADX INFO: renamed from: i */
    protected HashMap<String, String> f5973i;

    /* JADX INFO: renamed from: k */
    protected String f5975k;

    /* JADX INFO: renamed from: s */
    private Context f5983s;

    /* JADX INFO: renamed from: h */
    protected C2269c f5972h = null;

    /* JADX INFO: renamed from: j */
    protected C2267a f5974j = null;

    /* JADX INFO: renamed from: l */
    protected String f5976l = null;

    /* JADX INFO: renamed from: m */
    protected String f5977m = null;

    /* JADX INFO: renamed from: n */
    protected String f5978n = null;

    /* JADX INFO: renamed from: o */
    protected JSONObject f5979o = null;

    /* JADX INFO: renamed from: p */
    protected IWebview f5980p = null;

    /* JADX INFO: renamed from: q */
    private byte f5981q = f5966b;

    /* JADX INFO: renamed from: r */
    private byte f5982r = f5970f;

    /* JADX INFO: renamed from: t */
    protected HashMap<String, ArrayList<String[]>> f5984t = null;

    public AbstractC2268b(String str) {
        this.f5973i = null;
        this.f5975k = str;
        this.f5973i = new HashMap<>();
    }

    /* JADX INFO: renamed from: a */
    public final Context m6227a() {
        return this.f5983s;
    }

    /* JADX INFO: renamed from: a */
    public abstract String mo6228a(IWebview iWebview, String str, JSONArray jSONArray);

    /* JADX INFO: renamed from: a */
    public abstract void mo6229a(int i, int i2, int i3, int i4, int i5, int i6);

    /* JADX INFO: renamed from: b */
    public final byte m6235b() {
        return this.f5982r;
    }

    /* JADX INFO: renamed from: c */
    public final byte m6237c() {
        return this.f5981q;
    }

    /* JADX INFO: renamed from: d */
    public abstract AdaFrameItem mo6238d();

    /* JADX INFO: renamed from: e */
    protected abstract void mo6239e();

    /* JADX INFO: renamed from: g */
    protected void m6241g() {
        Iterator<C2269c> it = this.f5974j.f5948c.iterator();
        while (it.hasNext()) {
            m6226a(this, it.next().f5984t);
        }
    }

    /* JADX INFO: renamed from: h */
    public String mo6242h() {
        return StringUtil.format("(function(){return {uuid:'%s',identity:'%s',option:%s}})()", this.f5976l, this.f5975k, this.f5979o);
    }

    /* JADX INFO: renamed from: f */
    protected void m6240f() {
        JSONObject jSONObject = this.f5979o;
        if (!JSONUtil.isNull(jSONObject, "id") && PdrUtil.isEmpty(this.f5977m)) {
            this.f5977m = JSONUtil.getString(jSONObject, "id");
        }
        this.f5978n = jSONObject.optString("tid");
        String string = JSONUtil.getString(jSONObject, "position");
        if (!PdrUtil.isEmpty(string)) {
            if (AbsoluteConst.JSON_VALUE_POSITION_ABSOLUTE.equals(string)) {
                this.f5981q = f5966b;
            } else if ("dock".equals(string)) {
                this.f5981q = f5967c;
            } else if ("static".equals(string)) {
                this.f5981q = f5965a;
            }
        }
        String string2 = JSONUtil.getString(jSONObject, "dock");
        if (PdrUtil.isEmpty(string2)) {
            return;
        }
        if ("bottom".equals(string2)) {
            this.f5982r = f5971g;
            return;
        }
        if ("top".equals(string2)) {
            this.f5982r = f5970f;
        } else if ("left".equals(string2)) {
            this.f5982r = f5968d;
        } else if ("right".equals(string2)) {
            this.f5982r = f5969e;
        }
    }

    /* JADX INFO: renamed from: b */
    protected void m6236b(String str, String str2) {
        ArrayList<String[]> arrayList;
        HashMap<String, ArrayList<String[]>> map = this.f5984t;
        if (map == null || (arrayList = map.get(str2)) == null) {
            return;
        }
        for (String[] strArr : arrayList) {
            if (strArr[0].equals(str)) {
                arrayList.remove(strArr);
            }
        }
        if (arrayList.size() == 0) {
            this.f5984t.remove(str2);
        }
    }

    /* JADX INFO: renamed from: a */
    protected void m6230a(Context context, C2267a c2267a, IWebview iWebview, String str, JSONObject jSONObject) {
        this.f5974j = c2267a;
        this.f5983s = context;
        this.f5980p = iWebview;
        this.f5976l = str;
        if (jSONObject == null) {
            jSONObject = JSONUtil.createJSONObject("{}");
        }
        this.f5979o = jSONObject;
        m6240f();
    }

    /* JADX INFO: renamed from: a */
    protected void m6231a(String str, String str2, String str3) {
        if (this.f5984t == null) {
            this.f5984t = new HashMap<>(2);
        }
        ArrayList<String[]> arrayList = this.f5984t.get(str2);
        if (arrayList == null) {
            arrayList = new ArrayList<>(2);
            this.f5984t.put(str2, arrayList);
        }
        arrayList.add(new String[]{str, str3});
    }

    /* JADX INFO: renamed from: a */
    private static void m6226a(AbstractC2268b abstractC2268b, HashMap<String, ArrayList<String[]>> map) {
        if (map != null) {
            for (ArrayList<String[]> arrayList : map.values()) {
                if (arrayList != null) {
                    for (int size = arrayList.size() - 1; size >= 0; size--) {
                        String str = arrayList.get(size)[0];
                        if (abstractC2268b.f5974j.m6200a(str, str, (String) null) == abstractC2268b) {
                            arrayList.remove(size);
                        }
                    }
                }
            }
        }
    }

    /* JADX INFO: renamed from: a */
    protected boolean m6232a(String str) {
        ArrayList<String[]> arrayList;
        HashMap<String, ArrayList<String[]>> map = this.f5984t;
        if (map == null || (arrayList = map.get(str)) == null) {
            return false;
        }
        return !arrayList.isEmpty();
    }

    /* JADX INFO: renamed from: a */
    public final boolean m6233a(String str, String str2) {
        return m6234a(str, str2, true);
    }

    /* JADX INFO: renamed from: a */
    public boolean m6234a(String str, String str2, boolean z) {
        ArrayList<String[]> arrayList;
        IWebview iWebviewObtainWebView;
        Logger.m5243d("execCallback pEventType=" + str + ";");
        HashMap<String, ArrayList<String[]>> map = this.f5984t;
        if (map == null || (arrayList = map.get(str)) == null) {
            return false;
        }
        int size = arrayList.size();
        String strEventListener_format = JsEventUtil.eventListener_format(str, str2, z);
        boolean z2 = false;
        for (int i = size - 1; i >= 0; i--) {
            String[] strArr = arrayList.get(i);
            String str3 = strArr[0];
            String str4 = strArr[1];
            C2269c c2269cM6200a = this.f5974j.m6200a(str3, str3, (String) null);
            if (c2269cM6200a != null && !c2269cM6200a.f5996K && (iWebviewObtainWebView = c2269cM6200a.f6020z.obtainWebView()) != null) {
                Deprecated_JSUtil.execCallback(iWebviewObtainWebView, str4, strEventListener_format, JSUtil.f5263OK, true, true);
                z2 = true;
            }
        }
        return z2;
    }
}
