package com.amap.api.col.p1093sl;

import android.content.Context;
import android.os.Message;
import android.text.TextUtils;
import android.util.Pair;
import com.amap.api.col.p1093sl.C0717ii;
import com.amap.api.col.p1093sl.C0881v;
import com.amap.api.maps.AMapException;
import com.amap.api.maps.MapsInitializer;
import com.amap.api.maps.interfaces.IGlOverlayLayer;
import com.autonavi.amap.mapcore.AMapEngineUtils;
import com.autonavi.base.amap.api.mapcore.IAMapDelegate;
import com.autonavi.base.amap.mapcore.tools.GLFileUtil;
import com.autonavi.extra.C1134b;
import com.taobao.weex.common.Constants;
import java.lang.ref.WeakReference;
import java.util.Map;
import org.json.JSONObject;

/* JADX INFO: renamed from: com.amap.api.col.3sl.u */
/* JADX INFO: compiled from: AuthTask.java */
/* JADX INFO: loaded from: classes.dex */
public final class C0880u extends Thread {

    /* JADX INFO: renamed from: a */
    WeakReference<IAMapDelegate> f2713a;

    /* JADX INFO: renamed from: b */
    private Context f2714b;

    public C0880u(Context context, IAMapDelegate iAMapDelegate) {
        this.f2713a = null;
        this.f2714b = context;
        this.f2713a = new WeakReference<>(iAMapDelegate);
    }

    @Override // java.lang.Thread, java.lang.Runnable
    public final void run() {
        JSONObject jSONObjectOptJSONObject;
        WeakReference<IAMapDelegate> weakReference;
        WeakReference<IAMapDelegate> weakReference2;
        JSONObject jSONObjectOptJSONObject2;
        JSONObject jSONObjectOptJSONObject3;
        C0728it c0728itM1529a;
        JSONObject jSONObjectOptJSONObject4;
        try {
            if (MapsInitializer.getNetWorkEnable()) {
                C0722in.m2574a().m2579a(this.f2714b);
                StringBuilder sb = new StringBuilder();
                sb.append("14S");
                sb.append(";");
                sb.append("11K");
                sb.append(";");
                sb.append("001");
                sb.append(";");
                sb.append("14M");
                sb.append(";");
                sb.append("14L");
                sb.append(";");
                sb.append("16V");
                sb.append(";");
                sb.append("14Z");
                sb.append(";");
                sb.append("154");
                sb.append(";");
                sb.append("156");
                sb.append(";");
                sb.append("15C");
                sb.append(";");
                sb.append("16G");
                sb.append(";");
                sb.append("17W");
                sb.append(";");
                sb.append("17E");
                sb.append(";");
                sb.append("1A1");
                try {
                    WeakReference<IAMapDelegate> weakReference3 = this.f2713a;
                    if (weakReference3 != null && weakReference3.get() != null) {
                        IAMapDelegate iAMapDelegate = this.f2713a.get();
                        if (iAMapDelegate.getAMapExtraInterfaceManager() != null) {
                            String strM4772g = iAMapDelegate.getAMapExtraInterfaceManager().m4772g();
                            if (!TextUtils.isEmpty(strM4772g)) {
                                if (strM4772g.indexOf(";") == 0) {
                                    sb.append(strM4772g);
                                } else {
                                    sb.append(";");
                                    sb.append(strM4772g);
                                }
                            }
                        }
                    }
                } catch (Throwable unused) {
                }
                Pair<JSONObject, C0717ii.b.a> pairM3665a = m3665a(sb);
                if (pairM3665a != null && pairM3665a.first != null && (jSONObjectOptJSONObject4 = ((JSONObject) pairM3665a.first).optJSONObject("154")) != null && C0717ii.m2441a(jSONObjectOptJSONObject4.getString("able"), true)) {
                    String strOptString = jSONObjectOptJSONObject4.optString("mc");
                    String strOptString2 = jSONObjectOptJSONObject4.optString("si");
                    String strOptString3 = jSONObjectOptJSONObject4.optString("te");
                    if (!TextUtils.isEmpty(strOptString)) {
                        C0588do.m1453a(this.f2714b, "approval_number", "mc", (Object) strOptString);
                    }
                    if (!TextUtils.isEmpty(strOptString2)) {
                        C0588do.m1453a(this.f2714b, "approval_number", "si", (Object) strOptString2);
                    }
                    if (!TextUtils.isEmpty(strOptString3)) {
                        C0588do.m1453a(this.f2714b, "approval_number", "te", (Object) strOptString3);
                    }
                }
                if (pairM3665a != null && pairM3665a.second != null && (c0728itM1529a = C0598dy.m1529a()) != null) {
                    c0728itM1529a.m2634a(((C0717ii.b.a) pairM3665a.second).f1515a);
                }
                if (pairM3665a != null) {
                    m3667a((C0717ii.b.a) pairM3665a.second);
                }
                if (pairM3665a != null) {
                    try {
                        if (pairM3665a.first != null && (jSONObjectOptJSONObject = ((JSONObject) pairM3665a.first).optJSONObject("14M")) != null && jSONObjectOptJSONObject.has("able") && C0717ii.m2441a(jSONObjectOptJSONObject.getString("able"), true)) {
                            if (System.currentTimeMillis() - C0588do.m1451a(this.f2714b, "Map3DCache", Constants.Value.TIME, (Long) 0L).longValue() > (jSONObjectOptJSONObject.has(Constants.Value.TIME) ? Math.max(60, jSONObjectOptJSONObject.getInt(Constants.Value.TIME)) : 2592000) * 1000 && (weakReference = this.f2713a) != null && weakReference.get() != null) {
                                this.f2713a.get().clearTileCache();
                            }
                        }
                    } catch (Throwable th) {
                        th.printStackTrace();
                    }
                }
                if (pairM3665a != null && pairM3665a.first != null) {
                    try {
                        JSONObject jSONObjectOptJSONObject5 = ((JSONObject) pairM3665a.first).optJSONObject("14L");
                        if (jSONObjectOptJSONObject5 != null && jSONObjectOptJSONObject5.has("able")) {
                            boolean zM2441a = C0717ii.m2441a(jSONObjectOptJSONObject5.getString("able"), false);
                            WeakReference<IAMapDelegate> weakReference4 = this.f2713a;
                            if (weakReference4 != null && weakReference4.get() != null) {
                                this.f2713a.get().setHideLogoEnble(!zM2441a);
                            }
                        }
                    } catch (Throwable th2) {
                        th2.printStackTrace();
                    }
                }
                if (pairM3665a != null && pairM3665a.first != null && (jSONObjectOptJSONObject3 = ((JSONObject) pairM3665a.first).optJSONObject("156")) != null) {
                    C0586dm.m1435a(C0717ii.m2441a(jSONObjectOptJSONObject3.optString("able"), false));
                }
                if (pairM3665a != null && pairM3665a.first != null) {
                    m3666a(this.f2714b, C0598dy.m1529a(), (JSONObject) pairM3665a.first);
                }
                if (pairM3665a != null && pairM3665a.first != null && (jSONObjectOptJSONObject2 = ((JSONObject) pairM3665a.first).optJSONObject("15C")) != null) {
                    final boolean zM2441a2 = C0717ii.m2441a(jSONObjectOptJSONObject2.optString("able"), false);
                    final String strOptString4 = jSONObjectOptJSONObject2.optString("logo_day_url");
                    final String strOptString5 = jSONObjectOptJSONObject2.optString("logo_day_md5");
                    final String strOptString6 = jSONObjectOptJSONObject2.optString("logo_night_url");
                    final String strOptString7 = jSONObjectOptJSONObject2.optString("logo_night_md5");
                    final String strOptString8 = jSONObjectOptJSONObject2.optString("logo_day_ipv6_url");
                    final String strOptString9 = jSONObjectOptJSONObject2.optString("logo_night_ipv6_url");
                    C0596dw.m1505a().m1508a(new AbstractRunnableC0821me() { // from class: com.amap.api.col.3sl.u.1
                        @Override // com.amap.api.col.p1093sl.AbstractRunnableC0821me
                        public final void runTask() {
                            if (!TextUtils.isEmpty(strOptString5) && !TextUtils.isEmpty(strOptString4)) {
                                boolean z = zM2441a2;
                                String str = AMapEngineUtils.LOGO_CUSTOM_ICON_DAY_NAME;
                                String str2 = strOptString4;
                                String str3 = strOptString5;
                                String str4 = strOptString8;
                                if (z) {
                                    C0881v.d dVar = new C0881v.d(str2, str3, str4, str);
                                    dVar.m3683a("amap_web_logo", "md5_day");
                                    Context context = C0880u.this.f2714b;
                                    C0598dy.m1529a();
                                    new C0881v(context, dVar).m3673a();
                                }
                                if (C0880u.this.f2713a != null && C0880u.this.f2713a.get() != null) {
                                    C0880u.this.f2713a.get().changeLogoIconStyle(str, z, 0);
                                }
                            }
                            if (TextUtils.isEmpty(strOptString7) || TextUtils.isEmpty(strOptString6)) {
                                return;
                            }
                            boolean z2 = zM2441a2;
                            String str5 = AMapEngineUtils.LOGO_CUSTOM_ICON_NIGHT_NAME;
                            String str6 = strOptString6;
                            String str7 = strOptString7;
                            String str8 = strOptString9;
                            if (z2) {
                                C0881v.d dVar2 = new C0881v.d(str6, str7, str8, str5);
                                dVar2.m3683a("amap_web_logo", "md5_night");
                                Context context2 = C0880u.this.f2714b;
                                C0598dy.m1529a();
                                new C0881v(context2, dVar2).m3673a();
                            }
                            if (C0880u.this.f2713a == null || C0880u.this.f2713a.get() == null) {
                                return;
                            }
                            C0880u.this.f2713a.get().changeLogoIconStyle(str5, z2, 1);
                        }
                    });
                }
                if (pairM3665a != null) {
                    try {
                        if (pairM3665a.first != null && (weakReference2 = this.f2713a) != null && weakReference2.get() != null) {
                            IAMapDelegate iAMapDelegate2 = this.f2713a.get();
                            if (iAMapDelegate2.getAMapExtraInterfaceManager() != null) {
                                C1134b aMapExtraInterfaceManager = iAMapDelegate2.getAMapExtraInterfaceManager();
                                Object obj = pairM3665a.first;
                                aMapExtraInterfaceManager.m4773h();
                            }
                        }
                    } catch (Throwable unused2) {
                    }
                }
                if (pairM3665a != null && pairM3665a.first != null) {
                    m3670c((JSONObject) pairM3665a.first);
                }
                if (pairM3665a != null && pairM3665a.first != null) {
                    m3671d((JSONObject) pairM3665a.first);
                }
                if (pairM3665a != null && pairM3665a.first != null) {
                    m3668a((JSONObject) pairM3665a.first);
                }
                if (pairM3665a != null && pairM3665a.first != null) {
                    m3669b((JSONObject) pairM3665a.first);
                }
                C0759jx.m2885a(this.f2714b, C0598dy.m1529a());
                interrupt();
                WeakReference<IAMapDelegate> weakReference5 = this.f2713a;
                if (weakReference5 == null || weakReference5.get() == null) {
                    return;
                }
                this.f2713a.get().setRunLowFrame(false);
            }
        } catch (Throwable th3) {
            interrupt();
            C0759jx.m2895c(th3, "AMapDelegateImpGLSurfaceView", "mVerfy");
            th3.printStackTrace();
            C0601ea.m1616b(C0599dz.f719e, "auth exception " + th3.getMessage());
        }
    }

    /* JADX INFO: renamed from: a */
    private static void m3668a(JSONObject jSONObject) {
        if (jSONObject == null) {
            return;
        }
        try {
            C0601ea.m1614a(jSONObject.optJSONObject("17E"));
        } catch (Throwable unused) {
        }
    }

    /* JADX INFO: renamed from: b */
    private void m3669b(JSONObject jSONObject) {
        IAMapDelegate iAMapDelegate;
        IAMapDelegate iAMapDelegate2;
        IAMapDelegate iAMapDelegate3;
        if (jSONObject == null) {
            return;
        }
        try {
            C0884y.m3695a().m3697a(jSONObject.optJSONObject("1A1"));
            if (!C0884y.m3695a().m3698a("feature_terrain") && (iAMapDelegate3 = this.f2713a.get()) != null) {
                iAMapDelegate3.setTerrainAuth(false);
                C0598dy.m1540a(new AMapException(AMapException.FEATURE_TERRAIN_NOT_SUPPORT));
            }
            if (!C0884y.m3695a().m3698a("feature_gltf") && (iAMapDelegate2 = this.f2713a.get()) != null) {
                IGlOverlayLayer glOverlayLayer = iAMapDelegate2.getGlOverlayLayer();
                if (glOverlayLayer != null) {
                    glOverlayLayer.clearOverlayByType("GLTFOVERLAY");
                }
                C0598dy.m1540a(new AMapException(AMapException.FEATURE_GLTF_NOT_SUPPORT));
            }
            if (C0884y.m3695a().m3698a("feature_mvt") || (iAMapDelegate = this.f2713a.get()) == null) {
                return;
            }
            IGlOverlayLayer glOverlayLayer2 = iAMapDelegate.getGlOverlayLayer();
            if (glOverlayLayer2 != null) {
                glOverlayLayer2.clearOverlayByType("MVTTILEOVERLAY");
            }
            C0598dy.m1540a(new AMapException(AMapException.FEATURE_MVT_NOT_SUPPORT));
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    /* JADX INFO: renamed from: c */
    private static void m3670c(JSONObject jSONObject) {
        if (jSONObject == null) {
            return;
        }
        try {
            JSONObject jSONObjectOptJSONObject = jSONObject.optJSONObject("16G");
            boolean zM2441a = C0717ii.m2441a(jSONObjectOptJSONObject.optString("able", ""), false);
            boolean zM2441a2 = C0717ii.m2441a(jSONObjectOptJSONObject.optString("removeCache", ""), false);
            boolean zM2441a3 = C0717ii.m2441a(jSONObjectOptJSONObject.optString("uploadInfo", ""), false);
            C0589dp.m1455a(zM2441a);
            C0589dp.m1457b(zM2441a2);
            C0589dp.m1459c(zM2441a3);
        } catch (Throwable unused) {
        }
    }

    /* JADX INFO: renamed from: a */
    private static void m3666a(Context context, C0728it c0728it, JSONObject jSONObject) {
        if (jSONObject == null) {
            return;
        }
        try {
            JSONObject jSONObjectOptJSONObject = jSONObject.optJSONObject("16V");
            boolean zM2441a = C0717ii.m2441a(jSONObjectOptJSONObject.optString("di", ""), false);
            String strOptString = jSONObjectOptJSONObject.optString("dis", "");
            boolean zM2441a2 = C0717ii.m2441a(jSONObjectOptJSONObject.optString("able", ""), false);
            boolean zM2441a3 = C0717ii.m2441a(jSONObjectOptJSONObject.optString("isFilter", ""), true);
            if (!zM2441a || C0729iu.m2677e(strOptString)) {
                C0761jz.m2916a(c0728it).m2917a(context, zM2441a2, zM2441a3);
            }
        } catch (Throwable unused) {
        }
    }

    /* JADX INFO: renamed from: d */
    private void m3671d(JSONObject jSONObject) {
        if (jSONObject == null) {
            return;
        }
        try {
            C0588do.m1453a(this.f2714b, "amap_param", "overlay_use_old_type", Boolean.valueOf(!C0717ii.m2441a(jSONObject.optJSONObject("17W").optString("able", ""), false)));
        } catch (Throwable unused) {
        }
    }

    /* JADX INFO: renamed from: a */
    private void m3667a(C0717ii.b.a aVar) {
        if (aVar != null) {
            try {
                C0594du.m1482a(this.f2714b, "maploc", "ue", Boolean.valueOf(aVar.f1515a));
                JSONObject jSONObject = aVar.f1517c;
                int iOptInt = jSONObject.optInt("fn", 1000);
                int iOptInt2 = jSONObject.optInt("mpn", 0);
                if (iOptInt2 > 500) {
                    iOptInt2 = 500;
                }
                if (iOptInt2 < 30) {
                    iOptInt2 = 30;
                }
                C0800lk.m3193a(iOptInt, C0717ii.m2441a(jSONObject.optString("igu"), false));
                C0594du.m1482a(this.f2714b, "maploc", "opn", Integer.valueOf(iOptInt2));
            } catch (Throwable th) {
                C0759jx.m2895c(th, "AuthUtil", "loadConfigDataUploadException");
            }
        }
    }

    @Override // java.lang.Thread
    public final void interrupt() {
        super.interrupt();
    }

    /* JADX INFO: renamed from: a */
    private Pair<JSONObject, C0717ii.b.a> m3665a(StringBuilder sb) {
        String string;
        JSONObject jSONObject;
        C0717ii.b.a aVar;
        WeakReference<IAMapDelegate> weakReference;
        try {
            long jLongValue = C0588do.m1451a(this.f2714b, "cloud_config_pull", "cloud_config_pull_timestamp", (Long) 0L).longValue();
            long jCurrentTimeMillis = System.currentTimeMillis();
            if (Math.abs(jCurrentTimeMillis - jLongValue) >= 86400000) {
                string = sb.toString();
                string.replaceAll(";;", ";");
                C0588do.m1453a(this.f2714b, "cloud_config_pull", "cloud_config_pull_timestamp", (Object) new Long(jCurrentTimeMillis));
            } else {
                string = "";
            }
            C0717ii.b bVarM2420a = C0717ii.m2420a(this.f2714b, C0598dy.m1529a(), string, (Map<String, String>) null);
            if (C0717ii.f1476a != 1 && string != "" && bVarM2420a != null && (weakReference = this.f2713a) != null && weakReference.get() != null) {
                Message messageObtainMessage = this.f2713a.get().getMainHandler().obtainMessage();
                messageObtainMessage.what = 2;
                if (bVarM2420a.f1508c != null) {
                    messageObtainMessage.obj = bVarM2420a.f1508c;
                }
                this.f2713a.get().getMainHandler().sendMessage(messageObtainMessage);
            }
            String str = GLFileUtil.getCacheDir(this.f2714b).getAbsolutePath() + "/authCustomConfigName";
            if (!TextUtils.isEmpty(string) && bVarM2420a != null && bVarM2420a.f1511f != null) {
                jSONObject = bVarM2420a.f1511f;
                GLFileUtil.writeDatasToFile(str, bVarM2420a.f1511f.toString().getBytes());
            } else {
                jSONObject = new JSONObject(new String(GLFileUtil.readFileContents(str)));
            }
            String str2 = GLFileUtil.getCacheDir(this.f2714b).getAbsolutePath() + "/authLogConfigName";
            if (!TextUtils.isEmpty(string) && bVarM2420a != null && bVarM2420a.f1512g != null) {
                JSONObject jSONObject2 = new JSONObject();
                jSONObject2.put("IsExceptionUpdate", bVarM2420a.f1512g.f1515a);
                jSONObject2.put("mOfflineLoc", bVarM2420a.f1512g.f1517c);
                GLFileUtil.writeDatasToFile(str2, jSONObject2.toString().getBytes());
                aVar = bVarM2420a.f1512g;
            } else {
                byte[] fileContents = GLFileUtil.readFileContents(str2);
                C0717ii.b.a aVar2 = new C0717ii.b.a();
                JSONObject jSONObject3 = new JSONObject(new String(fileContents));
                aVar2.f1515a = jSONObject3.getBoolean("IsExceptionUpdate");
                if (jSONObject3.has("mOfflineLoc")) {
                    aVar2.f1517c = jSONObject3.getJSONObject("mOfflineLoc");
                }
                aVar = aVar2;
            }
            return new Pair<>(jSONObject, aVar);
        } catch (Throwable unused) {
            return null;
        }
    }
}
