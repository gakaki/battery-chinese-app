package io.dcloud.p093js.map.amap;

import android.text.TextUtils;
import io.dcloud.common.DHInterface.AbsMgr;
import io.dcloud.common.DHInterface.IMgr;
import io.dcloud.common.DHInterface.IWebview;
import io.dcloud.common.constant.AbsoluteConst;
import io.dcloud.common.util.JSONUtil;
import io.dcloud.feature.weex_amap.adapter.Constant;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.LinkedHashMap;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes2.dex */
public class JsMapManager {
    private static JsMapManager mJsMapManager;
    private AbsMgr mFeatureMgr;
    private HashMap<String, JsMapObject> mJsMapObjects = new HashMap<>();
    private HashMap<String, JsMapRoute> mMapRoutes = new HashMap<>();
    private HashMap<String, LinkedHashMap<String, JsMapView>> mJsMapViews = new HashMap<>();

    public void setFeatureMgr(AbsMgr pFeatureMgr) {
        this.mFeatureMgr = pFeatureMgr;
    }

    private JsMapManager() {
    }

    public static JsMapManager getJsMapManager() {
        if (mJsMapManager == null) {
            mJsMapManager = new JsMapManager();
        }
        return mJsMapManager;
    }

    public void dispose(String appid) {
        LinkedHashMap<String, JsMapView> linkedHashMapRemove = this.mJsMapViews.remove(appid);
        if (linkedHashMapRemove != null) {
            Iterator<String> it = linkedHashMapRemove.keySet().iterator();
            while (it.hasNext()) {
                linkedHashMapRemove.get(it.next()).dispose();
            }
            linkedHashMapRemove.clear();
        }
    }

    public JsMapView getJsMapViewById(String appid, String id) {
        if (!this.mJsMapViews.containsKey(appid)) {
            return null;
        }
        LinkedHashMap<String, JsMapView> linkedHashMap = this.mJsMapViews.get(appid);
        for (String str : linkedHashMap.keySet()) {
            String str2 = linkedHashMap.get(str).mJsId;
            if (!TextUtils.isEmpty(str2) && id.equals(str2)) {
                return linkedHashMap.get(str);
            }
        }
        return null;
    }

    public JsMapView getJsMapViewByUuid(String appid, String uuid) {
        if (!this.mJsMapViews.containsKey(appid)) {
            return null;
        }
        LinkedHashMap<String, JsMapView> linkedHashMap = this.mJsMapViews.get(appid);
        if (linkedHashMap.containsKey(uuid)) {
            return linkedHashMap.get(uuid);
        }
        return null;
    }

    public void putJsMapView(String appid, String uuid, JsMapView mapView) {
        if (!this.mJsMapViews.containsKey(appid)) {
            this.mJsMapViews.put(appid, new LinkedHashMap<>());
        }
        if (this.mJsMapViews.get(appid).containsKey(uuid)) {
            return;
        }
        this.mJsMapViews.get(appid).put(uuid, mapView);
    }

    public void removeJsMapView(String appid, String uuid) {
        if (this.mJsMapViews.containsKey(appid)) {
            LinkedHashMap<String, JsMapView> linkedHashMap = this.mJsMapViews.get(appid);
            if (linkedHashMap.containsKey(uuid)) {
                linkedHashMap.remove(uuid);
            }
        }
    }

    public void putJsObject(String pId, JsMapObject pJsMapObjects) {
        this.mJsMapObjects.put(pId, pJsMapObjects);
    }

    public JsMapObject getJsObject(String pId) {
        return this.mJsMapObjects.get(pId);
    }

    public JsMapObject removeJsObject(String appid, String uuid) {
        JsMapObject jsMapObjectRemove = this.mJsMapObjects.remove(uuid);
        if (jsMapObjectRemove instanceof JsMapView) {
            removeJsMapView(appid, uuid);
        }
        return jsMapObjectRemove;
    }

    public JsMapPoint getMapPoint(IWebview pWebview, JSONObject _json) {
        if (_json == null) {
            return null;
        }
        try {
            return new JsMapPoint(pWebview, _json.getString(Constant.JSONKEY.LATITUDE), _json.getString(Constant.JSONKEY.LONGITUDE));
        } catch (JSONException e) {
            e.printStackTrace();
            return null;
        }
    }

    public ArrayList<JsMapPoint> getJsToPointArry(IWebview pWebview, String pJson) {
        ArrayList<JsMapPoint> arrayList = new ArrayList<>();
        if (pJson != null) {
            try {
                JSONArray jSONArray = new JSONArray(pJson);
                for (int i = 0; i < jSONArray.length(); i++) {
                    jSONArray.get(i);
                    arrayList.add(getMapPoint(pWebview, JSONUtil.getJSONObject(jSONArray, i)));
                }
            } catch (JSONException e) {
                e.printStackTrace();
            }
        }
        return arrayList;
    }

    public static ArrayList<String> getStrToStrArry(String pJson) {
        String string;
        ArrayList<String> arrayList = new ArrayList<>();
        if (pJson != null) {
            try {
                JSONArray jSONArray = new JSONArray(pJson);
                for (int i = 0; i < jSONArray.length(); i++) {
                    if (jSONArray.get(i) instanceof String) {
                        string = (String) jSONArray.get(i);
                    } else {
                        string = jSONArray.get(i).toString();
                    }
                    arrayList.add(string);
                }
            } catch (JSONException e) {
                e.printStackTrace();
            }
        }
        return arrayList;
    }

    public static int hexString2Int(String pString) {
        if (pString == null) {
            return 0;
        }
        String strTrim = pString.trim();
        if (strTrim.startsWith("#")) {
            strTrim = strTrim.substring(1);
        }
        if (strTrim.length() == 8) {
            strTrim = strTrim.substring(2);
        }
        try {
            return Integer.valueOf(strTrim, 16).intValue();
        } catch (NumberFormatException unused) {
            return 0;
        }
    }

    /* JADX WARN: Type inference fix 'apply assigned field type' failed
    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$ArrayArg
    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:593)
    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
     */
    public IWebview findWebviewByUuid(IWebview webview, String uuid) {
        Object objProcessEvent;
        AbsMgr absMgr = this.mFeatureMgr;
        if (absMgr == null || (objProcessEvent = absMgr.processEvent(IMgr.MgrType.FeatureMgr, 10, new Object[]{webview, AbsoluteConst.F_UI, "findWebview", new String[]{webview.obtainApp().obtainAppId(), uuid}})) == null) {
            return null;
        }
        return (IWebview) objProcessEvent;
    }
}
