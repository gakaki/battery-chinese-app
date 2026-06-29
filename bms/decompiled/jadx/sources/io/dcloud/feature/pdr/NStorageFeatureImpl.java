package io.dcloud.feature.pdr;

import com.taobao.weex.p023el.parse.Operators;
import io.dcloud.common.DHInterface.AbsMgr;
import io.dcloud.common.DHInterface.IFeature;
import io.dcloud.common.DHInterface.IWebview;
import io.dcloud.common.util.Deprecated_JSUtil;
import io.dcloud.common.util.JSUtil;
import io.dcloud.common.util.p035db.DCStorage;
import java.util.Iterator;
import java.util.List;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes2.dex */
public class NStorageFeatureImpl implements IFeature {

    /* JADX INFO: renamed from: io.dcloud.feature.pdr.NStorageFeatureImpl$a */
    class RunnableC2249a implements Runnable {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ DCStorage f5843a;

        /* JADX INFO: renamed from: b */
        final /* synthetic */ IWebview f5844b;

        /* JADX INFO: renamed from: c */
        final /* synthetic */ String f5845c;

        /* JADX INFO: renamed from: d */
        final /* synthetic */ String f5846d;

        RunnableC2249a(DCStorage dCStorage, IWebview iWebview, String str, String str2) {
            this.f5843a = dCStorage;
            this.f5844b = iWebview;
            this.f5845c = str;
            this.f5846d = str2;
        }

        @Override // java.lang.Runnable
        public void run() {
            Object obj;
            DCStorage.StorageInfo storageInfoPerformGetItem = this.f5843a.performGetItem(this.f5844b.obtainApp().obtainAppId(), this.f5845c);
            JSONObject jSONObject = new JSONObject();
            int i = storageInfoPerformGetItem.code;
            if (i == 1 && (obj = storageInfoPerformGetItem.f5267v) != null) {
                try {
                    jSONObject.put("data", String.valueOf(obj));
                } catch (JSONException e) {
                    e.printStackTrace();
                }
                JSUtil.execCallback(this.f5844b, this.f5846d, jSONObject, JSUtil.f5263OK, false);
                return;
            }
            try {
                jSONObject.put("code", i);
                jSONObject.put("message", storageInfoPerformGetItem.meg);
            } catch (JSONException e2) {
                e2.printStackTrace();
            }
            JSUtil.execCallback(this.f5844b, this.f5846d, jSONObject, JSUtil.ERROR, false);
        }
    }

    /* JADX INFO: renamed from: io.dcloud.feature.pdr.NStorageFeatureImpl$b */
    class RunnableC2250b implements Runnable {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ DCStorage f5848a;

        /* JADX INFO: renamed from: b */
        final /* synthetic */ IWebview f5849b;

        /* JADX INFO: renamed from: c */
        final /* synthetic */ String f5850c;

        /* JADX INFO: renamed from: d */
        final /* synthetic */ String f5851d;

        /* JADX INFO: renamed from: e */
        final /* synthetic */ String f5852e;

        RunnableC2250b(DCStorage dCStorage, IWebview iWebview, String str, String str2, String str3) {
            this.f5848a = dCStorage;
            this.f5849b = iWebview;
            this.f5850c = str;
            this.f5851d = str2;
            this.f5852e = str3;
        }

        @Override // java.lang.Runnable
        public void run() {
            DCStorage.StorageInfo storageInfoPerformSetItem = this.f5848a.performSetItem(this.f5849b.getActivity(), this.f5849b.obtainApp().obtainAppId(), this.f5850c, this.f5851d);
            int i = JSUtil.ERROR;
            JSONObject jSONObject = new JSONObject();
            int i2 = storageInfoPerformSetItem.code;
            if (i2 == 1) {
                i = JSUtil.f5263OK;
            } else {
                try {
                    jSONObject.put("code", i2);
                    jSONObject.put("message", storageInfoPerformSetItem.meg);
                } catch (JSONException e) {
                    e.printStackTrace();
                }
            }
            JSUtil.execCallback(this.f5849b, this.f5852e, jSONObject, i, false);
        }
    }

    /* JADX INFO: renamed from: io.dcloud.feature.pdr.NStorageFeatureImpl$c */
    class RunnableC2251c implements Runnable {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ DCStorage f5854a;

        /* JADX INFO: renamed from: b */
        final /* synthetic */ IWebview f5855b;

        /* JADX INFO: renamed from: c */
        final /* synthetic */ String f5856c;

        RunnableC2251c(DCStorage dCStorage, IWebview iWebview, String str) {
            this.f5854a = dCStorage;
            this.f5855b = iWebview;
            this.f5856c = str;
        }

        @Override // java.lang.Runnable
        public void run() {
            DCStorage.StorageInfo storageInfoPerformClear = this.f5854a.performClear(this.f5855b.getContext(), this.f5855b.obtainApp().obtainAppId());
            JSONObject jSONObject = new JSONObject();
            int i = storageInfoPerformClear.code;
            if (i == 1) {
                JSUtil.execCallback(this.f5855b, this.f5856c, jSONObject, JSUtil.f5263OK, false);
                return;
            }
            try {
                jSONObject.put("code", i);
                jSONObject.put("message", storageInfoPerformClear.meg);
            } catch (JSONException e) {
                e.printStackTrace();
            }
            JSUtil.execCallback(this.f5855b, this.f5856c, jSONObject, JSUtil.ERROR, false);
        }
    }

    /* JADX INFO: renamed from: io.dcloud.feature.pdr.NStorageFeatureImpl$d */
    class RunnableC2252d implements Runnable {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ DCStorage f5858a;

        /* JADX INFO: renamed from: b */
        final /* synthetic */ IWebview f5859b;

        /* JADX INFO: renamed from: c */
        final /* synthetic */ String f5860c;

        /* JADX INFO: renamed from: d */
        final /* synthetic */ String f5861d;

        RunnableC2252d(DCStorage dCStorage, IWebview iWebview, String str, String str2) {
            this.f5858a = dCStorage;
            this.f5859b = iWebview;
            this.f5860c = str;
            this.f5861d = str2;
        }

        @Override // java.lang.Runnable
        public void run() {
            DCStorage.StorageInfo storageInfoPerformRemoveItem = this.f5858a.performRemoveItem(this.f5859b.getContext(), this.f5859b.obtainApp().obtainAppId(), this.f5860c);
            JSONObject jSONObject = new JSONObject();
            int i = storageInfoPerformRemoveItem.code;
            if (i == 1) {
                JSUtil.execCallback(this.f5859b, this.f5861d, jSONObject, JSUtil.f5263OK, false);
                return;
            }
            if (i == -3) {
                JSUtil.execCallback(this.f5859b, this.f5861d, jSONObject, JSUtil.f5263OK, false);
                return;
            }
            try {
                jSONObject.put("code", i);
                jSONObject.put("message", storageInfoPerformRemoveItem.meg);
            } catch (JSONException e) {
                e.printStackTrace();
            }
            JSUtil.execCallback(this.f5859b, this.f5861d, jSONObject, JSUtil.ERROR, false);
        }
    }

    /* JADX INFO: renamed from: io.dcloud.feature.pdr.NStorageFeatureImpl$e */
    class RunnableC2253e implements Runnable {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ DCStorage f5863a;

        /* JADX INFO: renamed from: b */
        final /* synthetic */ IWebview f5864b;

        /* JADX INFO: renamed from: c */
        final /* synthetic */ String f5865c;

        RunnableC2253e(DCStorage dCStorage, IWebview iWebview, String str) {
            this.f5863a = dCStorage;
            this.f5864b = iWebview;
            this.f5865c = str;
        }

        @Override // java.lang.Runnable
        public void run() {
            Object obj;
            JSONArray jSONArray = new JSONArray();
            JSONObject jSONObject = new JSONObject();
            DCStorage.StorageInfo storageInfoPerformGetAllKeys = this.f5863a.performGetAllKeys(this.f5864b.obtainApp().obtainAppId());
            int i = storageInfoPerformGetAllKeys.code;
            if (i != 1 || (obj = storageInfoPerformGetAllKeys.f5267v) == null) {
                try {
                    jSONObject.put("code", i);
                    jSONObject.put("message", storageInfoPerformGetAllKeys.meg);
                } catch (JSONException e) {
                    e.printStackTrace();
                }
                JSUtil.execCallback(this.f5864b, this.f5865c, jSONObject, JSUtil.ERROR, false);
                return;
            }
            List list = (List) obj;
            if (list.size() > 0) {
                Iterator it = list.iterator();
                while (it.hasNext()) {
                    jSONArray.put((String) it.next());
                }
            }
            try {
                jSONObject.put("keys", jSONArray);
            } catch (JSONException e2) {
                e2.printStackTrace();
            }
            JSUtil.execCallback(this.f5864b, this.f5865c, jSONObject, JSUtil.f5263OK, false);
        }
    }

    /* JADX INFO: renamed from: a */
    void m6134a(IWebview iWebview, String str, String str2) {
        try {
            DCStorage dCStorage = DCStorage.getDCStorage(iWebview.getContext());
            if (dCStorage != null) {
                dCStorage.execute(new RunnableC2249a(dCStorage, iWebview, str, str2));
            }
        } catch (Exception unused) {
        }
    }

    /* JADX INFO: renamed from: b */
    String m6137b(IWebview iWebview, String str) {
        DCStorage.StorageInfo storageInfoPerformGetItem;
        Object obj;
        try {
            DCStorage dCStorage = DCStorage.getDCStorage(iWebview.getContext());
            if (dCStorage == null || (storageInfoPerformGetItem = dCStorage.performGetItem(iWebview.obtainApp().obtainAppId(), str)) == null || storageInfoPerformGetItem.code != 1 || (obj = storageInfoPerformGetItem.f5267v) == null) {
                return null;
            }
            return (String) obj;
        } catch (Exception unused) {
            return null;
        }
    }

    /* JADX INFO: renamed from: c */
    void m6141c(IWebview iWebview, String str, String str2) {
        try {
            DCStorage dCStorage = DCStorage.getDCStorage(iWebview.getContext());
            if (dCStorage != null) {
                dCStorage.performSetItem(iWebview.getActivity(), iWebview.obtainApp().obtainAppId(), str, str2);
            }
        } catch (Exception unused) {
        }
    }

    /* JADX INFO: renamed from: d */
    void m6142d(IWebview iWebview, String str) {
        try {
            DCStorage dCStorage = DCStorage.getDCStorage(iWebview.getContext());
            if (dCStorage != null) {
                dCStorage.performRemoveItem(iWebview.getContext(), iWebview.obtainApp().obtainAppId(), str);
            }
        } catch (Exception unused) {
        }
    }

    @Override // io.dcloud.common.DHInterface.IFeature
    public void dispose(String str) {
        DCStorage dCStorage = DCStorage.getDCStorage(null);
        if (dCStorage != null) {
            dCStorage.close();
        }
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    @Override // io.dcloud.common.DHInterface.IFeature
    public String execute(IWebview iWebview, String str, String[] strArr) {
        str.hashCode();
        str.hashCode();
        switch (str) {
            case "clearAsync":
                m6133a(iWebview, strArr[0]);
                return null;
            case "setItemAsync":
                m6135a(iWebview, strArr[1], strArr[2], strArr[0]);
                return null;
            case "getItem":
                String strM6137b = m6137b(iWebview, strArr[0]);
                if (strM6137b == null) {
                    return "null:";
                }
                return "string:" + strM6137b;
            case "removeItemAsync":
                m6138b(iWebview, strArr[1], strArr[0]);
                return null;
            case "key":
                return Deprecated_JSUtil.wrapJsVar(m6131a(iWebview, Integer.parseInt(strArr[0])), true);
            case "clear":
                m6132a(iWebview);
                return null;
            case "getAllKeys":
                return m6136b(iWebview);
            case "getLength":
                return JSUtil.wrapJsVar(m6139c(iWebview));
            case "removeItem":
                m6142d(iWebview, strArr[0]);
                return null;
            case "getAllKeysAsync":
                m6140c(iWebview, strArr[0]);
                return null;
            case "setItem":
                m6141c(iWebview, strArr[0], strArr[1]);
                return null;
            case "getItemAsync":
                m6134a(iWebview, strArr[1], strArr[0]);
                return null;
            default:
                return null;
        }
    }

    @Override // io.dcloud.common.DHInterface.IFeature
    public void init(AbsMgr absMgr, String str) {
    }

    /* JADX INFO: renamed from: a */
    void m6135a(IWebview iWebview, String str, String str2, String str3) {
        try {
            DCStorage dCStorage = DCStorage.getDCStorage(iWebview.getContext());
            if (dCStorage != null) {
                dCStorage.execute(new RunnableC2250b(dCStorage, iWebview, str, str2, str3));
            }
        } catch (Exception unused) {
        }
    }

    /* JADX INFO: renamed from: c */
    void m6140c(IWebview iWebview, String str) {
        try {
            DCStorage dCStorage = DCStorage.getDCStorage(iWebview.getContext());
            if (dCStorage != null) {
                dCStorage.execute(new RunnableC2253e(dCStorage, iWebview, str));
            }
        } catch (Exception unused) {
        }
    }

    /* JADX INFO: renamed from: b */
    void m6138b(IWebview iWebview, String str, String str2) {
        try {
            DCStorage dCStorage = DCStorage.getDCStorage(iWebview.getContext());
            if (dCStorage != null) {
                dCStorage.execute(new RunnableC2252d(dCStorage, iWebview, str, str2));
            }
        } catch (Exception unused) {
        }
    }

    /* JADX INFO: renamed from: a */
    void m6132a(IWebview iWebview) {
        try {
            DCStorage dCStorage = DCStorage.getDCStorage(iWebview.getContext());
            if (dCStorage != null) {
                dCStorage.performClear(iWebview.getContext(), iWebview.obtainApp().obtainAppId());
            }
        } catch (Exception unused) {
        }
    }

    /* JADX INFO: renamed from: c */
    int m6139c(IWebview iWebview) {
        Object obj;
        try {
            DCStorage dCStorage = DCStorage.getDCStorage(iWebview.getContext());
            if (dCStorage == null) {
                return 0;
            }
            DCStorage.StorageInfo storageInfoPerformGetAllKeys = dCStorage.performGetAllKeys(iWebview.obtainApp().obtainAppId());
            if (storageInfoPerformGetAllKeys.code != 1 || (obj = storageInfoPerformGetAllKeys.f5267v) == null) {
                return 0;
            }
            return ((List) obj).size();
        } catch (Exception unused) {
            return 0;
        }
    }

    /* JADX INFO: renamed from: b */
    String m6136b(IWebview iWebview) {
        Object obj;
        try {
            DCStorage dCStorage = DCStorage.getDCStorage(iWebview.getContext());
            if (dCStorage == null) {
                return "";
            }
            DCStorage.StorageInfo storageInfoPerformGetAllKeys = dCStorage.performGetAllKeys(iWebview.obtainApp().obtainAppId());
            if (storageInfoPerformGetAllKeys.code != 1 || (obj = storageInfoPerformGetAllKeys.f5267v) == null) {
                return "";
            }
            List list = (List) obj;
            StringBuffer stringBuffer = new StringBuffer(Operators.ARRAY_START_STR);
            if (list.size() > 0) {
                int size = list.size() - 1;
                for (int i = 0; i < list.size(); i++) {
                    stringBuffer.append("'").append((String) list.get(i)).append("'");
                    if (i == size) {
                        stringBuffer.append(Operators.ARRAY_END_STR);
                    } else {
                        stringBuffer.append(",");
                    }
                }
            } else {
                stringBuffer.append(Operators.ARRAY_END_STR);
            }
            return stringBuffer.toString();
        } catch (Exception unused) {
            return "";
        }
    }

    /* JADX INFO: renamed from: a */
    void m6133a(IWebview iWebview, String str) {
        try {
            DCStorage dCStorage = DCStorage.getDCStorage(iWebview.getContext());
            if (dCStorage != null) {
                dCStorage.execute(new RunnableC2251c(dCStorage, iWebview, str));
            }
        } catch (Exception unused) {
        }
    }

    /* JADX INFO: renamed from: a */
    String m6131a(IWebview iWebview, int i) {
        DCStorage.StorageInfo storageInfoPerformGetAllKeys;
        Object obj;
        List list;
        try {
            DCStorage dCStorage = DCStorage.getDCStorage(iWebview.getContext());
            return (dCStorage == null || (obj = (storageInfoPerformGetAllKeys = dCStorage.performGetAllKeys(iWebview.obtainApp().obtainAppId())).f5267v) == null || !(obj instanceof List) || storageInfoPerformGetAllKeys.code != 1 || (list = (List) obj) == null || i >= list.size()) ? "" : (String) list.get(i);
        } catch (Exception unused) {
            return "";
        }
    }
}
