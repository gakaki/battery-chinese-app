package io.dcloud.p058h.p066c.p070c.p072b;

import android.content.Context;
import android.os.Bundle;
import android.text.TextUtils;
import com.facebook.common.callercontext.ContextChain;
import com.taobao.weex.p024ui.component.WXComponent;
import com.taobao.weex.performance.WXInstanceApm;
import io.dcloud.p058h.p059a.p064e.C2477e;
import io.dcloud.p058h.p066c.C2482a;
import io.dcloud.p058h.p066c.p070c.p071a.C2487a;
import io.dcloud.p058h.p066c.p070c.p072b.p074c.C2497a;
import io.dcloud.p058h.p066c.p070c.p072b.p075d.C2504g;
import io.dcloud.p058h.p066c.p070c.p076c.InterfaceC2508c;
import io.dcloud.sdk.core.util.AOLErrorUtil;
import io.dcloud.sdk.core.util.Const;
import io.dcloud.sdk.poly.api.Platform;
import io.dcloud.sdk.poly.base.utils.C2664a;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Map;
import java.util.Queue;
import java.util.Set;
import java.util.concurrent.ConcurrentLinkedQueue;
import java.util.concurrent.atomic.AtomicBoolean;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: renamed from: io.dcloud.h.c.c.b.a */
/* JADX INFO: loaded from: classes.dex */
public class C2491a implements InterfaceC2508c.a {

    /* JADX INFO: renamed from: a */
    private static volatile C2491a f6492a;

    /* JADX INFO: renamed from: e */
    private JSONObject f6496e;

    /* JADX INFO: renamed from: h */
    private Context f6499h;

    /* JADX INFO: renamed from: b */
    private final AtomicBoolean f6493b = new AtomicBoolean(false);

    /* JADX INFO: renamed from: c */
    private final Queue<a> f6494c = new ConcurrentLinkedQueue();

    /* JADX INFO: renamed from: d */
    private final Map<String, Platform> f6495d = new HashMap();

    /* JADX INFO: renamed from: f */
    private final Map<String, C2487a> f6497f = new HashMap();

    /* JADX INFO: renamed from: g */
    private String f6498g = "";

    /* JADX INFO: renamed from: i */
    private final String f6500i = "uniad_config";

    /* JADX INFO: renamed from: j */
    private final String f6501j = "S_C";

    /* JADX INFO: renamed from: k */
    private final String f6502k = "pap";

    /* JADX INFO: renamed from: l */
    private final String f6503l = "dpap";

    /* JADX INFO: renamed from: io.dcloud.h.c.c.b.a$a */
    public static abstract class a {

        /* JADX INFO: renamed from: a */
        String f6504a;

        public a(String str) {
            this.f6504a = str;
        }

        /* JADX INFO: renamed from: a */
        public abstract void mo6625a(int i, String str);

        /* JADX INFO: renamed from: a */
        public abstract void mo6626a(JSONObject jSONObject);
    }

    /* JADX INFO: renamed from: io.dcloud.h.c.c.b.a$b */
    public static abstract class b extends a {

        /* JADX INFO: renamed from: b */
        private boolean f6505b;

        public b(String str) {
            super(str);
            this.f6505b = false;
        }

        @Override // io.dcloud.p058h.p066c.p070c.p072b.C2491a.a
        /* JADX INFO: renamed from: a */
        public void mo6625a(int i, String str) {
            this.f6505b = true;
        }

        /* JADX INFO: renamed from: a */
        public abstract void mo6757a(JSONArray jSONArray);

        /* JADX INFO: renamed from: a */
        public abstract void mo6758a(JSONArray jSONArray, boolean z);

        @Override // io.dcloud.p058h.p066c.p070c.p072b.C2491a.a
        /* JADX INFO: renamed from: a */
        public void mo6626a(JSONObject jSONObject) {
            this.f6505b = true;
        }

        /* JADX INFO: renamed from: a */
        public boolean m6759a() {
            return this.f6505b;
        }
    }

    private C2491a() {
    }

    /* JADX INFO: renamed from: b */
    private JSONObject m6749b(Context context) {
        try {
            Bundle bundle = context.getPackageManager().getApplicationInfo(context.getPackageName(), 128).metaData;
            Set<String> setKeySet = bundle.keySet();
            JSONObject jSONObject = new JSONObject();
            JSONObject jSONObject2 = new JSONObject();
            JSONObject jSONObject3 = new JSONObject();
            for (String str : setKeySet) {
                if (str.startsWith("UNIAD")) {
                    if (str.endsWith("APPID")) {
                        m6746a(bundle, str, jSONObject);
                    } else if (str.endsWith("SPLASH")) {
                        m6746a(bundle, str, jSONObject3);
                    } else if (str.endsWith("APPKEY")) {
                        m6746a(bundle, str, jSONObject2);
                    } else if (str.endsWith("ADPID")) {
                        m6746a(bundle, str, jSONObject3);
                    }
                }
            }
            if (bundle.containsKey("com.google.android.gms.ads.APPLICATION_ID")) {
                jSONObject.put(Const.TYPE_GG, bundle.getString("com.google.android.gms.ads.APPLICATION_ID"));
            }
            if (jSONObject3.length() > 0) {
                Iterator<String> itKeys = jSONObject3.keys();
                StringBuilder sb = new StringBuilder();
                sb.append(itKeys.next());
                while (itKeys.hasNext()) {
                    sb.append(",");
                    sb.append(itKeys.next());
                }
                jSONObject3.put("_psp_", sb.toString());
                jSONObject3.put("_adpid_", jSONObject3.optString("adpid"));
                jSONObject3.put("_fs_", bundle.getString("UNIAD_FULL_SPLASH", WXInstanceApm.VALUE_ERROR_CODE_DEFAULT));
            }
            C2497a c2497a = new C2497a();
            c2497a.put("697878616C", jSONObject);
            c2497a.put("697878436D71", jSONObject2);
            c2497a.put("7B7864697B60", jSONObject3);
            return m6750b(c2497a);
        } catch (Exception unused) {
            return null;
        }
    }

    /* JADX INFO: renamed from: a */
    public static C2491a m6744a() {
        if (f6492a == null) {
            synchronized (C2491a.class) {
                if (f6492a == null) {
                    f6492a = new C2491a();
                    return f6492a;
                }
            }
        }
        return f6492a;
    }

    /* JADX INFO: renamed from: a */
    public void m6753a(Context context, int i, a aVar) {
        JSONObject jSONObject;
        C2497a c2497a;
        if (TextUtils.isEmpty(aVar.f6504a) && i != 1 && i != 3) {
            aVar.mo6625a(-5001, AOLErrorUtil.getErrorMsg(-5001));
            return;
        }
        if (i == 3) {
            JSONObject jSONObject2 = this.f6496e;
            if (jSONObject2 != null && jSONObject2.has("frsplash")) {
                aVar.mo6626a(this.f6496e.optJSONObject("frsplash"));
                return;
            } else {
                aVar.mo6625a(-5015, AOLErrorUtil.getErrorMsg(-5015));
                return;
            }
        }
        if (i != 1) {
            if (this.f6497f.size() > 0 && (jSONObject = this.f6496e) != null && jSONObject.length() > 0) {
                if (!TextUtils.isEmpty(aVar.f6504a)) {
                    if (this.f6496e.has(aVar.f6504a)) {
                        aVar.mo6626a(this.f6496e.optJSONObject(aVar.f6504a));
                        return;
                    }
                    aVar.mo6625a(-5002, AOLErrorUtil.getErrorMsg(-5002) + aVar.f6504a);
                    return;
                }
                aVar.mo6625a(-5001, AOLErrorUtil.getErrorMsg(-5001));
                return;
            }
            this.f6494c.add(aVar);
            if (this.f6493b.get()) {
                return;
            }
            m6745a(context, i);
            return;
        }
        JSONObject jSONObject3 = this.f6496e;
        if (jSONObject3 != null) {
            if (!jSONObject3.has("splash")) {
                aVar.mo6625a(-5019, AOLErrorUtil.getErrorMsg(-5019));
                return;
            } else if (C2664a.m7483d(context)) {
                aVar.mo6626a(this.f6496e.optJSONObject("splash"));
                this.f6494c.add(aVar);
                return;
            } else {
                aVar.mo6626a(this.f6496e.optJSONObject("splash"));
                this.f6494c.add(aVar);
                return;
            }
        }
        String strM6555a = C2477e.m6555a(context, "uniad_config", "S_C");
        if (TextUtils.isEmpty(strM6555a)) {
            JSONObject jSONObjectM6749b = m6749b(context);
            if (jSONObjectM6749b == null) {
                aVar.mo6625a(-5000, "");
            } else {
                aVar.mo6626a(jSONObjectM6749b);
            }
        } else {
            try {
                c2497a = new C2497a(C2504g.m6817c(strM6555a));
            } catch (JSONException unused) {
                c2497a = null;
            }
            if (c2497a != null && c2497a.length() > 0) {
                if (!c2497a.has("7B78") && !c2497a.has("697878436D71")) {
                    m6748a(c2497a.m6785c("697878616C"));
                    if (C2664a.m7483d(context)) {
                        JSONObject jSONObjectM6785c = c2497a.m6785c("7B7864697B60");
                        if (jSONObjectM6785c != null) {
                            aVar.mo6626a(jSONObjectM6785c);
                        }
                    } else {
                        JSONObject jSONObjectM6785c2 = c2497a.m6785c("7B7864697B60");
                        if (jSONObjectM6785c2 != null) {
                            aVar.mo6626a(jSONObjectM6785c2);
                        }
                    }
                } else {
                    JSONObject jSONObjectM6750b = m6750b(c2497a);
                    if (jSONObjectM6750b != null) {
                        aVar.mo6626a(jSONObjectM6750b);
                    }
                }
            }
        }
        this.f6494c.add(aVar);
        if (this.f6493b.get()) {
            return;
        }
        m6745a(context, i);
    }

    /* JADX INFO: renamed from: b */
    private JSONObject m6750b(C2497a c2497a) {
        C2487a c2487a;
        JSONObject jSONObjectM6784b = c2497a.m6784b("appid");
        JSONObject jSONObjectM6784b2 = c2497a.m6784b("appKey");
        JSONObject jSONObjectM6784b3 = c2497a.m6784b("splash");
        JSONObject jSONObjectM6784b4 = c2497a.m6784b("sp");
        HashMap map = new HashMap();
        if (jSONObjectM6784b != null) {
            Iterator<String> itKeys = jSONObjectM6784b.keys();
            while (itKeys.hasNext()) {
                String next = itKeys.next();
                C2487a c2487a2 = new C2487a();
                c2487a2.m6661c(next);
                c2487a2.m6656a(jSONObjectM6784b.optString(next));
                if (jSONObjectM6784b2 != null && jSONObjectM6784b2.has(next)) {
                    c2487a2.m6659b(jSONObjectM6784b.optString(next));
                }
                map.put(next, c2487a2);
            }
        }
        if (jSONObjectM6784b4 != null) {
            Iterator<String> itKeys2 = jSONObjectM6784b4.keys();
            while (itKeys2.hasNext()) {
                String next2 = itKeys2.next();
                JSONObject jSONObjectOptJSONObject = jSONObjectM6784b4.optJSONObject(next2);
                if (jSONObjectOptJSONObject != null) {
                    if (map.containsKey(next2)) {
                        c2487a = (C2487a) map.get(next2);
                    } else {
                        c2487a = new C2487a();
                        c2487a.m6661c(next2);
                    }
                    Platform platform = new Platform();
                    platform.setType(next2);
                    platform.setPlatJson(jSONObjectOptJSONObject);
                    c2487a.m6655a(platform);
                    map.put(next2, c2487a);
                }
            }
        }
        this.f6497f.putAll(map);
        JSONObject jSONObject = null;
        if (jSONObjectM6784b3 != null) {
            String strOptString = jSONObjectM6784b3.optString("_psp_");
            if (TextUtils.isEmpty(strOptString)) {
                return null;
            }
            JSONObject jSONObject2 = new JSONObject();
            try {
                jSONObject2.put("adpid", jSONObjectM6784b3.optString("_adpid_"));
                jSONObject2.put("type", 1);
                jSONObject2.put("cpadpid", jSONObjectM6784b3.optString("cp_adp_id"));
                jSONObject2.put("fs", jSONObjectM6784b3.optString("_fs_"));
                jSONObject2.put("fwt", jSONObjectM6784b3.optString("_fwt_"));
                jSONObject2.put("ord", jSONObjectM6784b3.optString("_ord_"));
                jSONObject2.put("sr", jSONObjectM6784b3.optString("_sr_"));
                JSONObject jSONObjectOptJSONObject2 = jSONObjectM6784b3.optJSONObject("_w_");
                if (jSONObjectOptJSONObject2 == null) {
                    jSONObjectOptJSONObject2 = new JSONObject();
                }
                JSONObject jSONObjectOptJSONObject3 = jSONObjectM6784b3.optJSONObject("_m_");
                if (jSONObjectOptJSONObject3 == null) {
                    jSONObjectOptJSONObject3 = new JSONObject();
                }
                String[] strArrSplit = TextUtils.split(strOptString, ",");
                JSONArray jSONArray = new JSONArray();
                for (String str : strArrSplit) {
                    JSONObject jSONObject3 = new JSONObject();
                    jSONObject3.put(ContextChain.TAG_PRODUCT, str);
                    jSONObject3.put("sid", jSONObjectM6784b3.optString(str));
                    if (jSONObjectOptJSONObject2.has(str)) {
                        jSONObject3.put(WXComponent.PROP_FS_WRAP_CONTENT, jSONObjectOptJSONObject2.optString(str));
                    }
                    if (jSONObjectOptJSONObject3.has(str)) {
                        jSONObject3.put(WXComponent.PROP_FS_MATCH_PARENT, jSONObjectOptJSONObject3.optString(str));
                    }
                    jSONArray.put(jSONObject3);
                }
                jSONObject2.put("cfgs", jSONArray);
                jSONObject = jSONObject2;
            } catch (JSONException e) {
                e.printStackTrace();
                jSONObject = jSONObject2;
            }
        }
        return jSONObject;
    }

    /* JADX INFO: renamed from: a */
    private void m6745a(Context context, int i) {
        this.f6499h = context.getApplicationContext();
        this.f6493b.set(true);
        C2482a.m6616d().m6617a().mo6771a(context, i, this);
    }

    @Override // io.dcloud.p058h.p066c.p070c.p076c.InterfaceC2508c.a
    /* JADX INFO: renamed from: a */
    public void mo6754a(C2497a c2497a) {
        this.f6493b.set(false);
        if (c2497a.has("786978")) {
            C2664a.m7481b(this.f6499h, c2497a.optString("786978", WXInstanceApm.VALUE_ERROR_CODE_DEFAULT));
        }
        if (c2497a.has("6C786978")) {
            String strOptString = c2497a.optString("6C786978", WXInstanceApm.VALUE_ERROR_CODE_DEFAULT);
            this.f6498g = strOptString;
            C2477e.m6556a(this.f6499h, "uniad_config", "dpap", strOptString);
        }
        C2497a c2497aOptJSONObject = c2497a.optJSONObject("6C697C69");
        if (c2497aOptJSONObject != null && c2497aOptJSONObject.has("7D6661696C")) {
            C2497a c2497aOptJSONObject2 = c2497aOptJSONObject.optJSONObject("7D6661696C");
            if (c2497aOptJSONObject2 != null && c2497aOptJSONObject2.length() > 0) {
                JSONObject jSONObjectM6785c = c2497aOptJSONObject2.has("6B606966666D64") ? c2497aOptJSONObject2.m6785c("6B606966666D64") : new JSONObject();
                this.f6497f.clear();
                m6748a(jSONObjectM6785c);
                JSONArray jSONArrayOptJSONArray = c2497aOptJSONObject2.has("787A") ? c2497aOptJSONObject2.optJSONArray("787A") : null;
                JSONObject jSONObjectM6785c2 = c2497aOptJSONObject2.m6785c("696C78616C7B");
                this.f6496e = jSONObjectM6785c2;
                JSONObject jSONObjectOptJSONObject = jSONObjectM6785c2 != null ? jSONObjectM6785c2.optJSONObject("splash") : null;
                C2497a c2497a2 = new C2497a();
                try {
                    c2497a2.put("697878616C", jSONObjectM6785c);
                    c2497a2.put("7B7864697B60", jSONObjectOptJSONObject);
                } catch (JSONException unused) {
                }
                m6747a(c2497a2.toString(), this.f6499h);
                JSONArray jSONArrayOptJSONArray2 = c2497a.optJSONArray("787B697B");
                ArrayList<b> arrayList = new ArrayList();
                JSONObject jSONObject = this.f6496e;
                if (jSONObject != null && jSONObject.length() > 0) {
                    Iterator<a> it = this.f6494c.iterator();
                    while (it.hasNext()) {
                        a next = it.next();
                        if (next instanceof b) {
                            arrayList.add((b) next);
                        } else if (this.f6496e.has(next.f6504a)) {
                            next.mo6626a(this.f6496e.optJSONObject(next.f6504a));
                        } else {
                            next.mo6625a(-5002, AOLErrorUtil.getErrorMsg(-5002) + next.f6504a);
                        }
                        it.remove();
                    }
                } else {
                    Iterator<a> it2 = this.f6494c.iterator();
                    while (it2.hasNext()) {
                        a next2 = it2.next();
                        if (next2 instanceof b) {
                            arrayList.add((b) next2);
                        } else {
                            next2.mo6625a(-5007, AOLErrorUtil.getErrorMsg(-5007));
                        }
                        it2.remove();
                    }
                }
                for (b bVar : arrayList) {
                    if (!bVar.f6505b) {
                        if (C2664a.m7483d(this.f6499h)) {
                            if (jSONObjectOptJSONObject != null && jSONObjectOptJSONObject.length() > 0) {
                                bVar.mo6626a(jSONObjectOptJSONObject);
                            } else {
                                bVar.mo6625a(-5007, AOLErrorUtil.getErrorMsg(-5007));
                            }
                        } else {
                            bVar.mo6626a(jSONObjectOptJSONObject);
                        }
                    }
                    bVar.mo6758a(jSONArrayOptJSONArray2, true);
                    bVar.mo6757a(jSONArrayOptJSONArray);
                }
                return;
            }
            Iterator<a> it3 = this.f6494c.iterator();
            while (it3.hasNext()) {
                a next3 = it3.next();
                if (next3 instanceof b) {
                    b bVar2 = (b) next3;
                    if (!bVar2.m6759a()) {
                        next3.mo6625a(-5007, AOLErrorUtil.getErrorMsg(-5007));
                    }
                    bVar2.mo6758a((JSONArray) null, false);
                } else {
                    next3.mo6625a(-5007, AOLErrorUtil.getErrorMsg(-5007));
                }
                it3.remove();
            }
            return;
        }
        Iterator<a> it4 = this.f6494c.iterator();
        while (it4.hasNext()) {
            a next4 = it4.next();
            if (next4 instanceof b) {
                b bVar3 = (b) next4;
                if (!bVar3.m6759a()) {
                    next4.mo6625a(-5007, AOLErrorUtil.getErrorMsg(-5007));
                }
                bVar3.mo6758a((JSONArray) null, false);
            } else {
                next4.mo6625a(-5007, AOLErrorUtil.getErrorMsg(-5007));
            }
            it4.remove();
        }
    }

    /* JADX INFO: renamed from: a */
    private void m6748a(JSONObject jSONObject) {
        if (jSONObject == null) {
            return;
        }
        Iterator<String> itKeys = jSONObject.keys();
        while (itKeys.hasNext()) {
            String next = itKeys.next();
            JSONObject jSONObjectOptJSONObject = jSONObject.optJSONObject(next);
            C2487a c2487a = new C2487a();
            c2487a.m6661c(next);
            if (c2487a.m6657a(jSONObjectOptJSONObject)) {
                this.f6497f.put(next, c2487a);
            } else {
                this.f6497f.remove(next);
            }
        }
    }

    @Override // io.dcloud.p058h.p066c.p070c.p076c.InterfaceC2508c.a
    /* JADX INFO: renamed from: a */
    public void mo6752a(int i, String str) {
        int i2;
        String str2;
        String str3;
        this.f6496e = new JSONObject();
        C2477e.m6556a(this.f6499h, "uniad_config", "S_C", "");
        this.f6493b.set(false);
        try {
            i2 = Integer.parseInt(str);
        } catch (Exception unused) {
            i2 = -1;
        }
        Iterator<a> it = this.f6494c.iterator();
        while (it.hasNext()) {
            a next = it.next();
            if (next instanceof b) {
                b bVar = (b) next;
                if (!bVar.m6759a()) {
                    if (i2 != -1) {
                        str3 = "http:" + str;
                    } else {
                        str3 = str;
                    }
                    next.mo6625a(-5007, str3);
                }
                bVar.mo6758a((JSONArray) null, false);
            } else {
                if (i2 != -1) {
                    str2 = "http:" + str;
                } else {
                    str2 = str;
                }
                next.mo6625a(-5007, str2);
            }
            it.remove();
        }
    }

    /* JADX INFO: renamed from: a */
    private void m6747a(String str, Context context) {
        if (context != null) {
            C2477e.m6556a(context, "uniad_config", "S_C", C2504g.m6819e(str));
        }
    }

    /* JADX INFO: renamed from: a */
    private void m6746a(Bundle bundle, String str, JSONObject jSONObject) {
        String string = bundle.getString(str);
        if (TextUtils.isEmpty(string)) {
            return;
        }
        String[] strArrSplit = string.split("_");
        if (strArrSplit.length <= 1 || TextUtils.isEmpty(strArrSplit[0]) || TextUtils.isEmpty(strArrSplit[1])) {
            return;
        }
        try {
            jSONObject.put(strArrSplit[0], strArrSplit[1]);
        } catch (JSONException unused) {
        }
    }

    /* JADX INFO: renamed from: a */
    public C2487a m6751a(String str) {
        if (Const.TYPE_GM.equalsIgnoreCase(str) && !this.f6497f.containsKey(str)) {
            str = Const.TYPE_CSJ;
        }
        if (this.f6497f.size() == 0 || TextUtils.isEmpty(str) || !this.f6497f.containsKey(str)) {
            return null;
        }
        return this.f6497f.get(str);
    }

    /* JADX INFO: renamed from: a */
    public boolean m6755a(Context context) {
        if (TextUtils.isEmpty(this.f6498g)) {
            this.f6498g = C2477e.m6555a(context, "uniad_config", "dpap");
        }
        return "1".equals(this.f6498g);
    }
}
