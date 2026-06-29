package io.dcloud.feature.p054ui;

import android.content.SharedPreferences;
import com.taobao.weex.p023el.parse.Operators;
import com.taobao.weex.performance.WXInstanceApm;
import io.dcloud.application.DCLoudApplicationImpl;
import io.dcloud.common.DHInterface.AbsMgr;
import io.dcloud.common.DHInterface.IActivityHandler;
import io.dcloud.common.DHInterface.IApp;
import io.dcloud.common.DHInterface.IFrameView;
import io.dcloud.common.DHInterface.IMgr;
import io.dcloud.common.DHInterface.ISysEventListener;
import io.dcloud.common.DHInterface.IWebview;
import io.dcloud.common.adapter.p029ui.AdaFrameItem;
import io.dcloud.common.adapter.util.AnimOptions;
import io.dcloud.common.adapter.util.DeviceInfo;
import io.dcloud.common.adapter.util.Logger;
import io.dcloud.common.constant.AbsoluteConst;
import io.dcloud.common.util.BaseInfo;
import io.dcloud.common.util.PdrUtil;
import io.dcloud.common.util.StringUtil;
import io.src.dcloud.adapter.DCloudAdapterUtil;
import java.io.File;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashMap;
import java.util.List;
import java.util.Locale;
import org.json.JSONArray;

/* JADX INFO: renamed from: io.dcloud.feature.ui.a */
/* JADX INFO: loaded from: classes2.dex */
public class C2267a implements ISysEventListener {

    /* JADX INFO: renamed from: d */
    AbsMgr f5949d;

    /* JADX INFO: renamed from: f */
    IApp f5951f;

    /* JADX INFO: renamed from: g */
    IActivityHandler f5952g;

    /* JADX INFO: renamed from: k */
    SharedPreferences f5956k;

    /* JADX INFO: renamed from: l */
    private C2269c f5957l;

    /* JADX INFO: renamed from: a */
    IWebview f5946a = null;

    /* JADX INFO: renamed from: b */
    List<C2269c> f5947b = null;

    /* JADX INFO: renamed from: c */
    List<C2269c> f5948c = new ArrayList(1);

    /* JADX INFO: renamed from: e */
    HashMap<String, AbstractC2268b> f5950e = new HashMap<>();

    /* JADX INFO: renamed from: h */
    boolean f5953h = false;

    /* JADX INFO: renamed from: i */
    boolean f5954i = false;

    /* JADX INFO: renamed from: j */
    boolean f5955j = false;

    /* JADX INFO: renamed from: m */
    private List<String> f5958m = new ArrayList();

    /* JADX INFO: renamed from: n */
    boolean f5959n = false;

    /* JADX INFO: renamed from: o */
    ArrayList<C2269c> f5960o = null;

    /* JADX INFO: renamed from: p */
    private a f5961p = new a();

    /* JADX INFO: renamed from: q */
    StringBuffer f5962q = new StringBuffer();

    /* JADX INFO: renamed from: r */
    HashMap<String, Integer> f5963r = new HashMap<>();

    /* JADX INFO: renamed from: io.dcloud.feature.ui.a$a */
    class a implements Comparator<C2269c> {
        a() {
        }

        @Override // java.util.Comparator
        /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
        public int compare(C2269c c2269c, C2269c c2269c2) {
            int i = c2269c.f5991F - c2269c2.f5991F;
            return i == 0 ? c2269c.f6016v > c2269c2.f6016v ? 1 : -1 : i;
        }
    }

    C2267a(AbsMgr absMgr, IApp iApp) {
        this.f5951f = null;
        this.f5952g = null;
        Logger.m5247e("IAN", "new AppWidgetMgr   " + System.currentTimeMillis() + "appid==" + iApp.obtainAppId());
        this.f5949d = absMgr;
        this.f5951f = iApp;
        this.f5956k = DCLoudApplicationImpl.self().getContext().getApplicationContext().getSharedPreferences("pdr", 0);
        IActivityHandler iActivityHandler = DCloudAdapterUtil.getIActivityHandler(iApp.getActivity());
        if (iActivityHandler != null) {
            this.f5952g = iActivityHandler;
        }
        iApp.registerSysEventListener(this, ISysEventListener.SysEventType.onKeyUp);
        iApp.registerSysEventListener(this, ISysEventListener.SysEventType.onKeyDown);
        iApp.registerSysEventListener(this, ISysEventListener.SysEventType.onKeyLongPress);
        iApp.registerSysEventListener(this, ISysEventListener.SysEventType.onWebAppSrcUpZip);
    }

    /* JADX INFO: renamed from: h */
    private void m6196h() {
        for (C2269c c2269c : this.f5948c) {
            if (c2269c.f5990E) {
                c2269c.f6020z.obtainWebView().loadUrl(c2269c.f5986A);
                c2269c.f5990E = false;
            }
        }
    }

    /* JADX INFO: renamed from: a */
    void m6203a(String str, AbstractC2268b abstractC2268b) {
        this.f5950e.put(str, abstractC2268b);
    }

    /* JADX INFO: renamed from: b */
    public void m6208b(IFrameView iFrameView) {
        this.f5949d.processEvent(IMgr.MgrType.WindowMgr, 8, iFrameView);
    }

    /* JADX INFO: renamed from: b */
    boolean m6210b(IWebview iWebview) {
        return this.f5946a == iWebview;
    }

    /* JADX INFO: renamed from: c */
    public void m6214c(IFrameView iFrameView) {
        this.f5949d.processEvent(IMgr.MgrType.WindowMgr, 22, iFrameView);
    }

    /* JADX INFO: renamed from: c */
    void m6215c(IWebview iWebview) {
        this.f5946a = iWebview;
    }

    /* JADX INFO: renamed from: c */
    boolean m6216c(String str) {
        return false;
    }

    /* JADX INFO: renamed from: d */
    C2269c m6217d() {
        return m6198a(3);
    }

    /* JADX INFO: renamed from: e */
    void m6220e(C2269c c2269c) {
        if (this.f5948c.contains(c2269c)) {
            return;
        }
        this.f5948c.add(c2269c);
    }

    /* JADX INFO: renamed from: f */
    void m6221f(C2269c c2269c) {
        if (c2269c.f5989D) {
            return;
        }
        Logger.m5243d("AppWidgetMgr.showMaskLayer " + c2269c.f5986A);
        if (this.f5960o == null) {
            this.f5960o = new ArrayList<>();
        }
        c2269c.f5989D = true;
        this.f5960o.add(c2269c);
        this.f5949d.processEvent(IMgr.MgrType.WindowMgr, 29, c2269c.f6020z);
    }

    /* JADX INFO: renamed from: g */
    void m6222g() {
        this.f5946a = null;
    }

    /* JADX INFO: renamed from: g */
    void m6223g(C2269c c2269c) {
        Logger.m5244d(Logger.MAP_TAG, "sortNWindowByZIndex beign");
        Collections.sort(this.f5948c, this.f5961p);
        Collections.sort(this.f5947b, this.f5961p);
        this.f5949d.processEvent(IMgr.MgrType.WindowMgr, 26, c2269c.f6020z.obtainWebAppRootView());
    }

    /* JADX INFO: renamed from: i */
    void m6224i() {
        IFrameView iFrameView = (IFrameView) this.f5949d.processEvent(IMgr.MgrType.WindowMgr, 44, this.f5951f);
        int frameType = iFrameView.getFrameType();
        if (frameType != 2 && frameType != 4 && frameType != 5) {
            iFrameView.obtainApp().setNeedRefreshApp(true);
            return;
        }
        iFrameView.obtainApp().setNeedRefreshApp(false);
        int size = this.f5948c.size();
        JSONArray jSONArray = new JSONArray();
        for (int i = size - 1; i >= 0; i--) {
            C2269c c2269c = this.f5948c.get(i);
            int frameType2 = c2269c.f6020z.getFrameType();
            if (frameType2 == 2) {
                m6202a(c2269c.f6020z.obtainApp(), c2269c.f6020z.obtainWebView());
            } else if (frameType2 == 4 || frameType2 == 5) {
                c2269c.m6268a(c2269c, true);
            } else {
                c2269c.m6272b(c2269c.f6020z.obtainWebView(), jSONArray, c2269c);
            }
        }
    }

    @Override // io.dcloud.common.DHInterface.ISysEventListener
    public boolean onExecute(ISysEventListener.SysEventType sysEventType, Object obj) {
        IFrameView iFrameView;
        boolean z = true;
        if (BaseInfo.sDoingAnimation) {
            return true;
        }
        ISysEventListener.SysEventType sysEventType2 = ISysEventListener.SysEventType.onKeyUp;
        boolean zM6194a = false;
        if (sysEventType != sysEventType2 && sysEventType != ISysEventListener.SysEventType.onKeyDown && sysEventType != ISysEventListener.SysEventType.onKeyLongPress) {
            if (sysEventType != ISysEventListener.SysEventType.onStop) {
                if (sysEventType == ISysEventListener.SysEventType.onWebAppSrcUpZip) {
                    m6195f();
                    m6196h();
                }
                return false;
            }
            for (C2269c c2269c : this.f5948c) {
                c2269c.mo6238d().onDispose();
                c2269c.mo6238d().dispose();
            }
            return true;
        }
        int iIntValue = ((Integer) ((Object[]) obj)[0]).intValue();
        if (sysEventType == sysEventType2) {
            if (iIntValue == 4) {
                C2269c c2269cM6217d = m6217d();
                if (c2269cM6217d != null) {
                    iFrameView = c2269cM6217d.f6020z;
                    zM6194a = c2269cM6217d.m6277b("back", StringUtil.format("{keyType:'%s',keyCode:%d}", "back", Integer.valueOf(iIntValue)), false);
                    if (!zM6194a && this.f5948c.size() == 1) {
                        this.f5949d.processEvent(IMgr.MgrType.WindowMgr, 20, this.f5951f);
                        zM6194a = true;
                    }
                } else {
                    iFrameView = (IFrameView) this.f5949d.processEvent(IMgr.MgrType.WindowMgr, 43, this.f5951f);
                }
                if (!zM6194a && iFrameView != null) {
                    IWebview iWebviewObtainWebView = iFrameView.obtainWebView();
                    if (iWebviewObtainWebView.canGoBack()) {
                        iWebviewObtainWebView.goBackOrForward(-1);
                        zM6194a = true;
                    } else if (c2269cM6217d != null) {
                        m6209b(c2269cM6217d);
                        c2269cM6217d.mo6239e();
                    }
                    if (!zM6194a) {
                        Collections.sort(this.f5948c, this.f5961p);
                        Collections.sort(this.f5947b, this.f5961p);
                        AbsMgr absMgr = this.f5949d;
                        IMgr.MgrType mgrType = IMgr.MgrType.WindowMgr;
                        absMgr.processEvent(mgrType, 26, this.f5951f.obtainWebAppRootView());
                        AnimOptions animOptions = ((AdaFrameItem) iFrameView).getAnimOptions();
                        if (PdrUtil.isEmpty(WXInstanceApm.VALUE_ERROR_CODE_DEFAULT)) {
                            animOptions.duration_close = animOptions.duration_show;
                        } else {
                            animOptions.duration_close = PdrUtil.parseInt(WXInstanceApm.VALUE_ERROR_CODE_DEFAULT, animOptions.duration_close);
                        }
                        animOptions.mOption = (byte) 1;
                        animOptions.setCloseAnimType(PdrUtil.isEmpty("none") ? "auto" : "none");
                        this.f5949d.processEvent(mgrType, 2, iFrameView);
                        zM6194a = true;
                    }
                }
                if (!zM6194a) {
                    zM6194a = m6194a("back", sysEventType, "back", iIntValue, false);
                }
            } else if (iIntValue == 82) {
                zM6194a = m6194a(AbsoluteConst.EVENTS_MENU, sysEventType, AbsoluteConst.EVENTS_MENU, iIntValue, false);
            } else if (iIntValue == 24) {
                zM6194a = m6194a(AbsoluteConst.EVENTS_VOLUME_UP, sysEventType, AbsoluteConst.EVENTS_VOLUME_UP, iIntValue, false);
            } else if (iIntValue == 25) {
                zM6194a = m6194a(AbsoluteConst.EVENTS_VOLUME_DOWN, sysEventType, AbsoluteConst.EVENTS_VOLUME_DOWN, iIntValue, false);
            } else if (iIntValue == 84) {
                zM6194a = m6194a("search", sysEventType, "search", iIntValue, false);
            }
        }
        String str = sysEventType == sysEventType2 ? AbsoluteConst.EVENTS_KEY_UP : sysEventType == ISysEventListener.SysEventType.onKeyDown ? AbsoluteConst.EVENTS_KEY_DOWN : sysEventType == ISysEventListener.SysEventType.onKeyLongPress ? AbsoluteConst.EVENTS_LONG_PRESSED : null;
        if (DeviceInfo.isVolumeButtonEnabled || (iIntValue != 24 && iIntValue != 25)) {
            z = zM6194a;
        }
        return z | m6194a(str, sysEventType, str, iIntValue, false);
    }

    /* JADX INFO: renamed from: a */
    AbstractC2268b m6197a(String str) {
        return this.f5950e.get(str);
    }

    /* JADX INFO: renamed from: c */
    int m6212c(C2269c c2269c) {
        int size = this.f5947b.size();
        for (int i = size - 1; i >= 0; i--) {
            if (this.f5947b.get(i).f5991F <= c2269c.f5991F) {
                return i + 1;
            }
        }
        return size;
    }

    /* JADX INFO: renamed from: d */
    void m6218d(C2269c c2269c) {
        if (c2269c == null) {
            return;
        }
        Logger.m5243d("AppWidgetMgr.hideMaskLayer " + c2269c.f5986A);
        this.f5949d.processEvent(IMgr.MgrType.WindowMgr, 30, c2269c.f6020z);
        c2269c.f5989D = false;
        ArrayList<C2269c> arrayList = this.f5960o;
        if (arrayList != null) {
            arrayList.remove(c2269c);
        }
    }

    /* JADX INFO: renamed from: a */
    void m6201a() {
        this.f5948c.clear();
    }

    /* JADX INFO: renamed from: b */
    synchronized String m6207b() {
        StringBuffer stringBuffer;
        stringBuffer = new StringBuffer(Operators.ARRAY_START_STR);
        boolean z = false;
        for (C2269c c2269c : this.f5948c) {
            if (!m6205a(c2269c.m6292r()) && !c2269c.m6290p()) {
                stringBuffer.append(c2269c.mo6242h()).append(",");
                z = true;
            }
        }
        if (z) {
            stringBuffer.delete(stringBuffer.length() - 1, stringBuffer.length());
        }
        stringBuffer.append(Operators.ARRAY_END_STR);
        return stringBuffer.toString();
    }

    /* JADX INFO: renamed from: e */
    synchronized String m6219e() {
        StringBuffer stringBuffer;
        stringBuffer = new StringBuffer(Operators.ARRAY_START_STR);
        boolean z = false;
        for (C2269c c2269c : this.f5948c) {
            if (c2269c.m6289o() && !c2269c.m6290p()) {
                stringBuffer.append(c2269c.mo6242h()).append(",");
                z = true;
            }
        }
        if (z) {
            stringBuffer.delete(stringBuffer.length() - 1, stringBuffer.length());
        }
        stringBuffer.append(Operators.ARRAY_END_STR);
        return stringBuffer.toString();
    }

    /* JADX INFO: renamed from: a */
    void m6204a(String str, C2269c c2269c, int i) {
        if (this.f5947b == null) {
            this.f5947b = Collections.synchronizedList(new ArrayList(1));
        }
        if (!this.f5947b.contains(c2269c)) {
            this.f5947b.add(i, c2269c);
        }
        Collections.sort(this.f5948c, this.f5961p);
        Collections.sort(this.f5947b, this.f5961p);
    }

    /* JADX INFO: renamed from: f */
    private void m6195f() {
        m6218d(this.f5957l);
    }

    /* JADX INFO: renamed from: c */
    C2269c m6213c() {
        return m6198a(2);
    }

    /* JADX INFO: renamed from: a */
    boolean m6205a(IWebview iWebview) {
        return iWebview.obtainFrameView().getFrameType() == 6 && !m6210b(iWebview);
    }

    /* JADX INFO: renamed from: a */
    C2269c m6198a(int i) {
        int size = this.f5948c.size();
        for (int i2 = 0; i2 < size; i2++) {
            C2269c c2269c = this.f5948c.get(i2);
            if (c2269c.f6020z.getFrameType() == i) {
                return c2269c;
            }
        }
        return null;
    }

    /* JADX INFO: renamed from: b */
    void m6209b(C2269c c2269c) {
        this.f5947b.remove(c2269c);
        this.f5948c.remove(c2269c);
    }

    /* JADX INFO: renamed from: b */
    public boolean m6211b(String str) {
        boolean z = true;
        if (this.f5952g != null && str != null) {
            if (!PdrUtil.isNetPath(str.toLowerCase(Locale.getDefault())) && m6216c(this.f5951f.obtainAppId()) && BaseInfo.isWap2AppAppid(this.f5951f.obtainAppId())) {
                if (str.startsWith(DeviceInfo.FILE_PROTOCOL)) {
                    str = str.substring(7);
                }
                str = PdrUtil.stripQuery(PdrUtil.stripAnchor(str));
                String strConvert2RelPath = this.f5951f.convert2RelPath(str);
                if (strConvert2RelPath.startsWith(BaseInfo.REL_PRIVATE_WWW_DIR)) {
                    strConvert2RelPath = strConvert2RelPath.substring(5);
                }
                if (!BaseInfo.containsInTemplate(this.f5951f, strConvert2RelPath) && !new File(str).exists()) {
                    z = false;
                }
            }
            Logger.m5243d("hasFile = " + z + ";filePath=" + str);
        }
        return z;
    }

    /* JADX INFO: renamed from: a */
    C2269c m6199a(IFrameView iFrameView) {
        int size = this.f5948c.size();
        for (int i = 0; i < size; i++) {
            C2269c c2269c = this.f5948c.get(i);
            if (c2269c.f6020z.equals(iFrameView)) {
                return c2269c;
            }
        }
        return null;
    }

    /* JADX INFO: renamed from: a */
    synchronized C2269c m6200a(String str, String str2, String str3) {
        int size = this.f5948c.size();
        for (int i = 0; i < size; i++) {
            C2269c c2269c = this.f5948c.get(i);
            String strValueOf = String.valueOf(c2269c.f6020z.hashCode());
            String strM6287m = c2269c.m6287m();
            if ((PdrUtil.isEquals(str, strValueOf) || PdrUtil.isEquals(str2, c2269c.f5976l) || PdrUtil.isEquals(str3, strM6287m)) && !m6205a(c2269c.m6292r())) {
                return c2269c;
            }
        }
        return null;
    }

    /* JADX INFO: renamed from: a */
    private boolean m6194a(String str, ISysEventListener.SysEventType sysEventType, String str2, int i, boolean z) {
        String str3 = StringUtil.format("{keyType:'%s',keyCode:%d}", str2, Integer.valueOf(i));
        List<C2269c> list = this.f5947b;
        if (list == null) {
            return false;
        }
        int size = list.size();
        Logger.m5244d("AppWidgetMgr", "syncExecBaseEvent windowCount = " + size);
        int i2 = size - 1;
        for (int i3 = i2; i3 >= 0; i3--) {
            C2269c c2269c = this.f5947b.get(i3);
            if (c2269c != null && c2269c.f5972h == null && ((c2269c.m6290p() || c2269c.f5992G) && c2269c.f6020z.getFrameType() != 6 && ((i2 == i3 && "back".equals(str) && c2269c.m6281c(str, str3, z)) || c2269c.m6277b(str, str3, z) || (!BaseInfo.USE_ACTIVITY_HANDLE_KEYEVENT && str2 != null && (c2269c.m6276b(str2) || (sysEventType == ISysEventListener.SysEventType.onKeyDown && ((c2269c.m6276b("back") && i == 4) || ((c2269c.m6276b(AbsoluteConst.EVENTS_MENU) && i == 82) || ((c2269c.m6276b(AbsoluteConst.EVENTS_VOLUME_DOWN) && i == 25) || ((c2269c.m6276b(AbsoluteConst.EVENTS_VOLUME_UP) && i == 24) || (c2269c.m6276b("search") && i == 84))))))))))) {
                return true;
            }
        }
        return false;
    }

    /* JADX INFO: renamed from: a */
    boolean m6206a(C2269c c2269c) {
        if (!m6216c(this.f5951f.obtainAppId())) {
            c2269c.f5990E = false;
        }
        if (c2269c.f5990E && m6211b(c2269c.f5986A)) {
            c2269c.m6292r().loadUrl(c2269c.f5986A);
            c2269c.f5990E = false;
        }
        return c2269c.f5990E;
    }

    /* JADX INFO: renamed from: a */
    void m6202a(IApp iApp, IWebview iWebview) {
        if (!iWebview.getWebviewProperty("plusrequire").equals("none")) {
            iWebview.appendPreloadJsFile(iApp.convert2AbsFullPath(null, "_www/__wap2app.js"));
            iWebview.appendPreloadJsFile(iApp.convert2AbsFullPath(null, "_www/__wap2appconfig.js"));
        }
        iWebview.setPreloadJsFile(iApp.convert2AbsFullPath(iWebview.obtainFullUrl(), "_www/server_index_append.js"), true);
        String strConvert2AbsFullPath = iApp.convert2AbsFullPath(null, "_www/server_index_append.css");
        if (new File(strConvert2AbsFullPath).exists()) {
            iWebview.setCssFile(strConvert2AbsFullPath, null);
            return;
        }
        String strConvert2AbsFullPath2 = iApp.convert2AbsFullPath(null, "_www/__wap2app.css");
        if (new File(strConvert2AbsFullPath2).exists()) {
            iWebview.setCssFile(strConvert2AbsFullPath2, null);
        }
    }
}
