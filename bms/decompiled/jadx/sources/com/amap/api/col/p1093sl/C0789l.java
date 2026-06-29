package com.amap.api.col.p1093sl;

import android.content.Context;
import android.text.TextUtils;
import com.amap.api.col.p1093sl.C0566ct;
import com.amap.api.maps.model.CustomMapStyleOptions;
import com.amap.api.maps.model.MyTrafficStyle;
import com.amap.api.maps.model.amap3dmodeltile.AMap3DModelTileOverlay;
import com.amap.api.maps.model.amap3dmodeltile.AMap3DModelTileOverlayOptions;
import com.amap.api.maps.model.amap3dmodeltile.AMap3DModelTileProvider;
import com.autonavi.amap.mapcore.AMapEngineUtils;
import com.autonavi.base.amap.api.mapcore.IAMapDelegate;
import com.autonavi.base.amap.mapcore.FileUtil;
import com.autonavi.base.amap.mapcore.MapConfig;
import com.autonavi.base.amap.mapcore.tools.GLFileUtil;
import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.util.HashMap;
import java.util.Map;
import java.util.zip.GZIPInputStream;
import org.json.JSONObject;

/* JADX INFO: renamed from: com.amap.api.col.3sl.l */
/* JADX INFO: compiled from: AMapCustomStyleManager.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0789l implements C0566ct.a {

    /* JADX INFO: renamed from: B */
    private boolean f2116B;

    /* JADX INFO: renamed from: D */
    private AMap3DModelTileOverlay f2118D;

    /* JADX INFO: renamed from: F */
    private a f2120F;

    /* JADX INFO: renamed from: b */
    private IAMapDelegate f2122b;

    /* JADX INFO: renamed from: c */
    private CustomMapStyleOptions f2123c;

    /* JADX INFO: renamed from: i */
    private int f2129i;

    /* JADX INFO: renamed from: j */
    private Context f2130j;

    /* JADX INFO: renamed from: q */
    private boolean f2137q;

    /* JADX INFO: renamed from: r */
    private boolean f2138r;

    /* JADX INFO: renamed from: v */
    private C0566ct f2142v;

    /* JADX INFO: renamed from: w */
    private C0566ct f2143w;

    /* JADX INFO: renamed from: a */
    private final String f2121a = "__MACOSX";

    /* JADX INFO: renamed from: d */
    private boolean f2124d = false;

    /* JADX INFO: renamed from: e */
    private boolean f2125e = false;

    /* JADX INFO: renamed from: f */
    private boolean f2126f = false;

    /* JADX INFO: renamed from: g */
    private boolean f2127g = false;

    /* JADX INFO: renamed from: h */
    private boolean f2128h = false;

    /* JADX INFO: renamed from: k */
    private byte[] f2131k = null;

    /* JADX INFO: renamed from: l */
    private byte[] f2132l = null;

    /* JADX INFO: renamed from: m */
    private byte[] f2133m = null;

    /* JADX INFO: renamed from: n */
    private byte[] f2134n = null;

    /* JADX INFO: renamed from: o */
    private byte[] f2135o = null;

    /* JADX INFO: renamed from: p */
    private byte[] f2136p = null;

    /* JADX INFO: renamed from: s */
    private boolean f2139s = false;

    /* JADX INFO: renamed from: t */
    private boolean f2140t = false;

    /* JADX INFO: renamed from: u */
    private boolean f2141u = false;

    /* JADX INFO: renamed from: x */
    private byte[] f2144x = null;

    /* JADX INFO: renamed from: y */
    private byte[] f2145y = null;

    /* JADX INFO: renamed from: z */
    private byte[] f2146z = null;

    /* JADX INFO: renamed from: A */
    private boolean f2115A = false;

    /* JADX INFO: renamed from: C */
    private HashMap<String, byte[]> f2117C = new HashMap<>();

    /* JADX INFO: renamed from: E */
    private MyTrafficStyle f2119E = new MyTrafficStyle();

    /* JADX INFO: renamed from: com.amap.api.col.3sl.l$a */
    /* JADX INFO: compiled from: AMapCustomStyleManager.java */
    public interface a {
        /* JADX INFO: renamed from: a */
        void mo3157a();
    }

    /* JADX INFO: renamed from: a */
    public final void m3150a(a aVar) {
        this.f2120F = aVar;
    }

    /* JADX INFO: renamed from: d */
    public final boolean m3155d() {
        return this.f2123c != null;
    }

    public C0789l(IAMapDelegate iAMapDelegate, Context context, boolean z) {
        this.f2129i = -1;
        this.f2137q = false;
        this.f2138r = false;
        this.f2116B = false;
        this.f2122b = iAMapDelegate;
        this.f2130j = context;
        this.f2137q = false;
        this.f2138r = false;
        this.f2116B = z;
        this.f2129i = iAMapDelegate.getGLMapEngine().getEngineIDWithType(1);
    }

    /* JADX INFO: renamed from: a */
    public final void m3149a() {
        IAMapDelegate iAMapDelegate;
        if (this.f2123c == null || this.f2138r) {
            return;
        }
        try {
            MapConfig mapConfig = this.f2122b.getMapConfig();
            if (mapConfig == null) {
                return;
            }
            synchronized (this) {
                if (mapConfig.isHideLogoEnable() && (iAMapDelegate = this.f2122b) != null && iAMapDelegate.getUiSettings() != null) {
                    if (this.f2122b.getUiSettings().isLogoEnable()) {
                        if (!this.f2123c.isEnable()) {
                            this.f2122b.getUiSettings().setLogoEnable(true);
                        } else if (this.f2140t) {
                            this.f2122b.getUiSettings().setLogoEnable(false);
                        }
                    } else if (!this.f2140t) {
                        this.f2122b.getUiSettings().setLogoEnable(true);
                    }
                }
                if (this.f2124d) {
                    if (this.f2123c.isEnable()) {
                        this.f2122b.getGLMapEngine().setNativeMapModeAndStyle(this.f2129i, 0, 0);
                        mapConfig.setCustomStyleEnable(true);
                        this.f2124d = false;
                    } else {
                        this.f2122b.getGLMapEngine().setNativeMapModeAndStyle(this.f2129i, mapConfig.getMapStyleMode(), mapConfig.getMapStyleTime());
                        this.f2140t = false;
                        if (mapConfig.isCustomStyleEnable()) {
                            if (mapConfig.getMapStyleMode() == 0 && mapConfig.getMapStyleTime() == 0) {
                                m3146g();
                            }
                            m3147h();
                            if (this.f2141u) {
                                m3145f();
                            }
                            mapConfig.setCustomStyleEnable(false);
                        }
                        this.f2124d = false;
                        return;
                    }
                }
                if (this.f2126f) {
                    String styleTexturePath = this.f2123c.getStyleTexturePath();
                    if (this.f2123c.getStyleTextureData() == null && !TextUtils.isEmpty(styleTexturePath)) {
                        this.f2123c.setStyleTextureData(FileUtil.readFileContents(styleTexturePath));
                    }
                    if (this.f2123c.getStyleTextureData() != null) {
                        this.f2115A = true;
                        if (mapConfig.isProFunctionAuthEnable()) {
                            this.f2139s = true;
                            this.f2122b.getGLMapEngine().setCustomStyleTexture(this.f2129i, this.f2123c.getStyleTextureData());
                            mapConfig.setUseProFunction(true);
                        } else {
                            m3147h();
                        }
                    } else {
                        m3147h();
                        this.f2115A = false;
                    }
                    this.f2126f = false;
                }
                if (this.f2125e) {
                    String styleDataPath = this.f2123c.getStyleDataPath();
                    if (this.f2123c.getStyleData() == null && !TextUtils.isEmpty(styleDataPath)) {
                        this.f2123c.setStyleData(FileUtil.readFileContents(styleDataPath));
                    }
                    if (this.f2123c.getStyleData() != null || this.f2144x != null) {
                        if (this.f2135o == null) {
                            this.f2135o = m3144c(FileUtil.readFileContentsFromAssets(this.f2130j, AMapEngineUtils.MAP_CUSTOM_ASSETS_NAME + File.separator + AMapEngineUtils.MAP_MAP_ASSETS_STYLE_DATA_0_FOR_TEXTURE));
                        }
                        byte[] styleData = this.f2144x;
                        if (styleData == null) {
                            styleData = this.f2123c.getStyleData();
                        }
                        if (!m3142b(styleData)) {
                            C0578de.m1414a();
                        } else {
                            this.f2122b.getGLMapEngine().setCustomStyleData(this.f2129i, styleData, this.f2135o);
                            this.f2140t = true;
                            IAMapDelegate iAMapDelegate2 = this.f2122b;
                            if (iAMapDelegate2 != null) {
                                iAMapDelegate2.resetRenderTime();
                            }
                        }
                    } else if (this.f2140t) {
                        this.f2124d = true;
                        this.f2123c.setEnable(false);
                    }
                    this.f2125e = false;
                }
                if (this.f2127g) {
                    String styleExtraPath = this.f2123c.getStyleExtraPath();
                    if (this.f2123c.getStyleExtraData() == null && !TextUtils.isEmpty(styleExtraPath)) {
                        this.f2123c.setStyleExtraData(FileUtil.readFileContents(styleExtraPath));
                    }
                    if (this.f2123c.getStyleExtraData() != null || this.f2145y != null) {
                        byte[] styleExtraData = this.f2145y;
                        if (styleExtraData == null) {
                            styleExtraData = this.f2123c.getStyleExtraData();
                        }
                        if (styleExtraData != null) {
                            m3140a(styleExtraData);
                            this.f2141u = true;
                        }
                    }
                    this.f2127g = false;
                }
                if (this.f2128h) {
                    m3137a(mapConfig);
                    this.f2128h = false;
                }
            }
        } catch (Throwable th) {
            C0759jx.m2895c(th, "AMapCustomStyleManager", "updateStyle");
            C0598dy.m1540a(th);
        }
    }

    /* JADX INFO: renamed from: a */
    private void m3140a(byte[] bArr) {
        C0570cx c0570cxM1388a;
        JSONObject jSONObjectOptJSONObject;
        JSONObject jSONObjectOptJSONObject2;
        if (bArr == null || (c0570cxM1388a = C0574da.m1388a(bArr)) == null || c0570cxM1388a.m1295a() == null) {
            return;
        }
        try {
            JSONObject jSONObject = new JSONObject(c0570cxM1388a.m1295a());
            JSONObject jSONObjectOptJSONObject3 = jSONObject.optJSONObject("mapStyle");
            String strOptString = null;
            boolean zOptBoolean = true;
            if (jSONObjectOptJSONObject3 != null && (jSONObjectOptJSONObject2 = jSONObjectOptJSONObject3.optJSONObject("bg")) != null) {
                zOptBoolean = jSONObjectOptJSONObject2.optBoolean("visible", true);
                strOptString = jSONObjectOptJSONObject2.optString("lineColor", null);
            }
            m3138a(strOptString, zOptBoolean);
            JSONObject jSONObjectOptJSONObject4 = jSONObject.optJSONObject("layer");
            if (jSONObjectOptJSONObject4 != null && (jSONObjectOptJSONObject = jSONObjectOptJSONObject4.optJSONObject("traffic")) != null) {
                JSONObject jSONObjectOptJSONObject5 = jSONObjectOptJSONObject.optJSONObject("multiFillColors");
                if (jSONObjectOptJSONObject.optBoolean("visible") && jSONObjectOptJSONObject5 != null) {
                    int iM1387a = C0574da.m1387a(jSONObjectOptJSONObject5.optString("smooth"));
                    int iM1387a2 = C0574da.m1387a(jSONObjectOptJSONObject5.optString("slow"));
                    int iM1387a3 = C0574da.m1387a(jSONObjectOptJSONObject5.optString("congested"));
                    int iM1387a4 = C0574da.m1387a(jSONObjectOptJSONObject5.optString("seriousCongested"));
                    this.f2119E.setSmoothColor(iM1387a);
                    this.f2119E.setSlowColor(iM1387a2);
                    this.f2119E.setCongestedColor(iM1387a3);
                    this.f2119E.setSeriousCongestedColor(iM1387a4);
                    if (this.f2136p == null) {
                        this.f2136p = FileUtil.readFileContentsFromAssets(this.f2130j, AMapEngineUtils.MAP_MAP_ASSETS_NAME + File.separator + AMapEngineUtils.MAP_MAP_ASSETS_TRL_NAME);
                    }
                    this.f2122b.setTrafficStyleWithTexture(this.f2136p, this.f2119E);
                }
            }
            JSONObject jSONObjectOptJSONObject6 = jSONObject.optJSONObject("third_layer");
            if (jSONObjectOptJSONObject6 != null) {
                m3139a(jSONObjectOptJSONObject6);
            }
            JSONObject jSONObjectOptJSONObject7 = jSONObject.optJSONObject("model_layer");
            if (jSONObjectOptJSONObject7 != null) {
                m3141b(jSONObjectOptJSONObject7.optString("id"));
            }
        } catch (Throwable th) {
            C0759jx.m2895c(th, "AMapCustomStyleManager", "setExtraStyle");
            C0598dy.m1540a(th);
        }
    }

    /* JADX INFO: renamed from: a */
    private void m3139a(JSONObject jSONObject) {
        this.f2122b.getGLMapEngine().setCustomThirdLayerStyle(this.f2129i, jSONObject.toString());
    }

    /* JADX INFO: renamed from: b */
    private void m3141b(String str) {
        AMap3DModelTileProvider aMap3DModelTileProvider = new AMap3DModelTileProvider();
        aMap3DModelTileProvider.setUrl("https://restapi.amap.com/rest/lbs/geohub/3d/tiles?z=%d&x=%d&y=%d&id=" + str);
        AMap3DModelTileOverlayOptions aMap3DModelTileOverlayOptions = new AMap3DModelTileOverlayOptions();
        aMap3DModelTileOverlayOptions.setTileProvider(aMap3DModelTileProvider);
        try {
            this.f2118D = this.f2122b.add3DModelTileOverlay(aMap3DModelTileOverlayOptions);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    /* JADX INFO: renamed from: a */
    private void m3138a(String str, boolean z) {
        int iM1387a = !TextUtils.isEmpty(str) ? C0574da.m1387a(str) : Integer.MIN_VALUE;
        IAMapDelegate iAMapDelegate = this.f2122b;
        if (iAMapDelegate == null || iAMapDelegate.getGLMapEngine() == null) {
            return;
        }
        if (this.f2133m == null) {
            this.f2133m = FileUtil.readFileContentsFromAssets(this.f2130j, AMapEngineUtils.MAP_CUSTOM_ASSETS_NAME + File.separator + AMapEngineUtils.MAP_MAP_ASSETS_CUSTOM_BACKGROUND_NAME);
        }
        byte[] bArr = this.f2133m;
        if (bArr != null) {
            if (z) {
                boolean z2 = iM1387a == Integer.MIN_VALUE;
                this.f2122b.getGLMapEngine().setBackgroundTexture(this.f2129i, C0598dy.m1556a((byte[]) bArr.clone(), 0, iM1387a, z2));
            }
            iM1387a = 0;
            this.f2122b.getGLMapEngine().setBackgroundTexture(this.f2129i, C0598dy.m1556a((byte[]) bArr.clone(), 0, iM1387a, z2));
        }
    }

    /* JADX INFO: renamed from: f */
    private void m3145f() {
        IAMapDelegate iAMapDelegate = this.f2122b;
        if (iAMapDelegate != null && iAMapDelegate.getGLMapEngine() != null && this.f2136p != null) {
            this.f2122b.getGLMapEngine().setTrafficStyleWithTexture(this.f2129i, this.f2136p, new MyTrafficStyle());
        }
        IAMapDelegate iAMapDelegate2 = this.f2122b;
        if (iAMapDelegate2 != null && iAMapDelegate2.getGLMapEngine() != null && this.f2133m != null) {
            this.f2122b.getGLMapEngine().setBackgroundTexture(this.f2129i, this.f2133m);
        }
        AMap3DModelTileOverlay aMap3DModelTileOverlay = this.f2118D;
        if (aMap3DModelTileOverlay != null) {
            aMap3DModelTileOverlay.remove();
        }
        this.f2141u = false;
    }

    /* JADX INFO: renamed from: b */
    private boolean m3142b(byte[] bArr) {
        if (bArr == null) {
            return true;
        }
        try {
            return this.f2122b.getGLMapEngine().checkCustomStyleData(this.f2129i, bArr);
        } catch (Throwable th) {
            C0759jx.m2895c(th, "AMapCustomStyleManager", "checkData");
            C0598dy.m1540a(th);
            return true;
        }
    }

    /* JADX INFO: renamed from: g */
    private void m3146g() {
        if (this.f2116B) {
            if (this.f2132l == null) {
                this.f2132l = m3144c(FileUtil.readFileContentsFromAssets(this.f2130j, AMapEngineUtils.MAP_MAP_ASSETS_NAME + File.separator + AMapEngineUtils.MAP_MAP_ASSETS_STYLE_DATA_ABROAD));
            }
        } else if (this.f2132l == null) {
            this.f2132l = m3144c(FileUtil.readFileContentsFromAssets(this.f2130j, AMapEngineUtils.MAP_MAP_ASSETS_NAME + File.separator + AMapEngineUtils.MAP_MAP_ASSETS_STYLE_DATA));
        }
        this.f2122b.getGLMapEngine().setCustomStyleData(this.f2129i, this.f2132l, this.f2131k);
        this.f2140t = false;
        this.f2117C.clear();
    }

    /* JADX INFO: renamed from: h */
    private void m3147h() {
        if (this.f2139s) {
            if (this.f2134n == null) {
                this.f2134n = FileUtil.readFileContentsFromAssets(this.f2130j, AMapEngineUtils.MAP_CUSTOM_ASSETS_NAME + File.separator + AMapEngineUtils.MAP_MAP_ASSETS_ICON_5_NAME_FOR_CUSTOM);
            }
            this.f2139s = false;
            this.f2122b.getGLMapEngine().setCustomStyleTexture(this.f2129i, this.f2134n);
        }
    }

    /* JADX INFO: renamed from: a */
    public final void m3151a(CustomMapStyleOptions customMapStyleOptions) {
        IAMapDelegate iAMapDelegate;
        if (this.f2123c == null || customMapStyleOptions == null) {
            return;
        }
        synchronized (this) {
            if (!this.f2137q) {
                this.f2137q = true;
                if (this.f2123c.isEnable()) {
                    this.f2124d = true;
                }
            }
            if (this.f2123c.isEnable() != customMapStyleOptions.isEnable()) {
                this.f2123c.setEnable(customMapStyleOptions.isEnable());
                this.f2124d = true;
                C0595dv.m1496b(this.f2130j, customMapStyleOptions.isEnable());
            }
            if (this.f2123c.isEnable()) {
                if (!TextUtils.equals(this.f2123c.getStyleId(), customMapStyleOptions.getStyleId())) {
                    this.f2123c.setStyleId(customMapStyleOptions.getStyleId());
                    String styleId = this.f2123c.getStyleId();
                    if (!TextUtils.isEmpty(styleId) && (iAMapDelegate = this.f2122b) != null && iAMapDelegate.getMapConfig() != null && this.f2122b.getMapConfig().isProFunctionAuthEnable()) {
                        if (this.f2142v == null) {
                            if (this.f2116B) {
                                this.f2142v = new C0566ct(this.f2130j, this, 2, "abroad_sdk_json_sdk_1000_zip");
                            } else {
                                this.f2142v = new C0566ct(this.f2130j, this, 1, "sdk_1000");
                            }
                        }
                        this.f2142v.m1281a(styleId);
                        this.f2142v.m1282b();
                        if (this.f2143w == null) {
                            this.f2143w = new C0566ct(this.f2130j, this, 0, null);
                        }
                        this.f2143w.m1281a(styleId);
                        this.f2143w.m1282b();
                    }
                }
                if (!TextUtils.equals(this.f2123c.getStyleDataPath(), customMapStyleOptions.getStyleDataPath())) {
                    this.f2123c.setStyleDataPath(customMapStyleOptions.getStyleDataPath());
                    this.f2125e = true;
                }
                if (this.f2123c.getStyleData() != customMapStyleOptions.getStyleData()) {
                    this.f2123c.setStyleData(customMapStyleOptions.getStyleData());
                    this.f2125e = true;
                }
                if (!TextUtils.equals(this.f2123c.getStyleTexturePath(), customMapStyleOptions.getStyleTexturePath())) {
                    this.f2123c.setStyleTexturePath(customMapStyleOptions.getStyleTexturePath());
                    this.f2126f = true;
                }
                if (this.f2123c.getStyleTextureData() != customMapStyleOptions.getStyleTextureData()) {
                    this.f2123c.setStyleTextureData(customMapStyleOptions.getStyleTextureData());
                    this.f2126f = true;
                }
                if (!TextUtils.equals(this.f2123c.getStyleExtraPath(), customMapStyleOptions.getStyleExtraPath())) {
                    this.f2123c.setStyleExtraPath(customMapStyleOptions.getStyleExtraPath());
                    this.f2127g = true;
                }
                if (this.f2123c.getStyleExtraData() != customMapStyleOptions.getStyleExtraData()) {
                    this.f2123c.setStyleExtraData(customMapStyleOptions.getStyleExtraData());
                    this.f2127g = true;
                }
                if (!TextUtils.equals(this.f2123c.getStyleResDataPath(), customMapStyleOptions.getStyleResDataPath())) {
                    this.f2123c.setStyleResDataPath(customMapStyleOptions.getStyleResDataPath());
                    this.f2128h = true;
                }
                if (this.f2123c.getStyleResData() != customMapStyleOptions.getStyleResData()) {
                    this.f2123c.setStyleResData(customMapStyleOptions.getStyleResData());
                    this.f2128h = true;
                }
                C0595dv.m1493a(this.f2130j, true);
            } else {
                m3148i();
                C0595dv.m1493a(this.f2130j, false);
            }
        }
    }

    /* JADX INFO: renamed from: b */
    public final void m3153b() {
        if (this.f2123c == null) {
            return;
        }
        synchronized (this) {
            IAMapDelegate iAMapDelegate = this.f2122b;
            if (iAMapDelegate != null && iAMapDelegate.getMapConfig() != null && !this.f2122b.getMapConfig().isProFunctionAuthEnable()) {
                this.f2123c.setStyleId(null);
                this.f2144x = null;
                this.f2145y = null;
                this.f2146z = null;
            }
            this.f2126f = true;
            this.f2125e = true;
            if (this.f2141u) {
                this.f2127g = true;
            }
            this.f2124d = true;
            this.f2128h = true;
        }
    }

    /* JADX INFO: renamed from: c */
    private static byte[] m3144c(byte[] bArr) {
        GZIPInputStream gZIPInputStream;
        if (bArr == null || bArr.length == 0) {
            return null;
        }
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
        ByteArrayInputStream byteArrayInputStream = new ByteArrayInputStream(bArr);
        try {
            gZIPInputStream = new GZIPInputStream(byteArrayInputStream);
            try {
                byte[] bArr2 = new byte[256];
                while (true) {
                    int i = gZIPInputStream.read(bArr2);
                    if (i >= 0) {
                        byteArrayOutputStream.write(bArr2, 0, i);
                    } else {
                        return byteArrayOutputStream.toByteArray();
                    }
                }
            } catch (Throwable th) {
                th = th;
                try {
                    C0598dy.m1540a(th);
                    th.printStackTrace();
                    return null;
                } finally {
                    GLFileUtil.closeQuietly(byteArrayOutputStream);
                    GLFileUtil.closeQuietly(byteArrayInputStream);
                    GLFileUtil.closeQuietly(gZIPInputStream);
                }
            }
        } catch (Throwable th2) {
            th = th2;
            gZIPInputStream = null;
        }
    }

    @Override // com.amap.api.col.p1093sl.C0566ct.a
    /* JADX INFO: renamed from: a */
    public final void mo1283a(byte[] bArr, int i) {
        mo1284b(bArr, i);
    }

    @Override // com.amap.api.col.p1093sl.C0566ct.a
    /* JADX INFO: renamed from: b */
    public final void mo1284b(byte[] bArr, int i) {
        MapConfig mapConfig;
        a aVar;
        if (this.f2123c != null) {
            synchronized (this) {
                IAMapDelegate iAMapDelegate = this.f2122b;
                if (iAMapDelegate != null && (mapConfig = iAMapDelegate.getMapConfig()) != null && mapConfig.isProFunctionAuthEnable()) {
                    mapConfig.setUseProFunction(true);
                    if (i == 1) {
                        this.f2144x = bArr;
                        this.f2125e = true;
                    } else if (i == 0) {
                        this.f2145y = bArr;
                        this.f2127g = true;
                    } else if (i == 2) {
                        String str = this.f2123c.getStyleId() + "_sdk_1000.data";
                        String str2 = this.f2123c.getStyleId() + "_abroad_sdk.json";
                        Map<String, byte[]> mapUncompressToByteWithKeys = FileUtil.uncompressToByteWithKeys(bArr, new String[]{str, str2});
                        if (mapUncompressToByteWithKeys != null) {
                            byte[] bArr2 = mapUncompressToByteWithKeys.get(str);
                            if (bArr2 != null) {
                                this.f2144x = bArr2;
                                this.f2125e = true;
                            }
                            if (mapUncompressToByteWithKeys.get(str2) != null && (aVar = this.f2120F) != null) {
                                aVar.mo3157a();
                            }
                        }
                    }
                }
            }
        }
    }

    /* JADX INFO: renamed from: c */
    private static String m3143c(String str) {
        int iIndexOf;
        return (str == null || (iIndexOf = str.indexOf("99999_")) == -1) ? str : str.substring(0, iIndexOf).replace("99999_", "");
    }

    /* JADX INFO: renamed from: a */
    private void m3137a(MapConfig mapConfig) {
        byte[] bArr;
        if (!mapConfig.isProFunctionAuthEnable()) {
            this.f2117C.clear();
            return;
        }
        String styleResDataPath = this.f2123c.getStyleResDataPath();
        if (this.f2123c.getStyleResData() == null && !TextUtils.isEmpty(styleResDataPath)) {
            this.f2123c.setStyleResData(FileUtil.readFileContents(styleResDataPath));
        }
        if (this.f2123c.getStyleResData() == null && this.f2146z == null) {
            return;
        }
        byte[] styleResData = this.f2146z;
        if (styleResData == null) {
            styleResData = this.f2123c.getStyleResData();
        }
        if (styleResData != null) {
            mapConfig.setUseProFunction(true);
            this.f2117C.clear();
            Map<String, byte[]> mapUncompressToByteWithKeys = FileUtil.uncompressToByteWithKeys(styleResData, null);
            if (mapUncompressToByteWithKeys != null) {
                for (String str : mapUncompressToByteWithKeys.keySet()) {
                    if (str != null && !str.contains("__MACOSX") && (bArr = mapUncompressToByteWithKeys.get(str)) != null) {
                        if (FileUtil.isGzip(bArr)) {
                            this.f2117C.put(str, bArr);
                        } else {
                            this.f2117C.put(str, FileUtil.compress(bArr));
                        }
                    }
                }
            }
        }
    }

    /* JADX INFO: renamed from: a */
    public final byte[] m3152a(String str) {
        MapConfig mapConfig;
        if (str == null || (mapConfig = this.f2122b.getMapConfig()) == null) {
            return null;
        }
        if (!mapConfig.isProFunctionAuthEnable()) {
            return FileUtil.readFileContentsFromAssetsByPreName(this.f2130j, AMapEngineUtils.MAP_MAP_ASSETS_NAME, m3143c(str));
        }
        for (String str2 : this.f2117C.keySet()) {
            if (str.contains(str2)) {
                return this.f2117C.get(str2);
            }
        }
        return null;
    }

    /* JADX INFO: renamed from: c */
    public final void m3154c() {
        if (this.f2123c == null) {
            this.f2123c = new CustomMapStyleOptions();
        }
    }

    /* JADX INFO: renamed from: e */
    public final void m3156e() {
        synchronized (this) {
            CustomMapStyleOptions customMapStyleOptions = this.f2123c;
            if (customMapStyleOptions != null) {
                customMapStyleOptions.setEnable(false);
                m3148i();
                this.f2124d = true;
            }
        }
    }

    /* JADX INFO: renamed from: i */
    private void m3148i() {
        CustomMapStyleOptions customMapStyleOptions = this.f2123c;
        if (customMapStyleOptions != null) {
            customMapStyleOptions.setStyleId(null);
            this.f2123c.setStyleDataPath(null);
            this.f2123c.setStyleData(null);
            this.f2123c.setStyleTexturePath(null);
            this.f2123c.setStyleTextureData(null);
            this.f2123c.setStyleExtraData(null);
            this.f2123c.setStyleExtraPath(null);
        }
    }
}
