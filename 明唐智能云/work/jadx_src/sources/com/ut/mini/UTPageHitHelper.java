package com.ut.mini;

import android.app.Activity;
import android.net.Uri;
import android.os.SystemClock;
import android.text.TextUtils;
import android.util.Log;
import com.alibaba.mtl.log.d.i;
import com.taobao.accs.common.Constants;
import com.ut.mini.base.UTMIVariables;
import java.util.HashMap;
import java.util.LinkedList;
import java.util.List;
import java.util.Map;
import java.util.Queue;
import org.android.agoo.common.AgooConstants;

/* JADX INFO: loaded from: classes2.dex */
public class UTPageHitHelper {
    private static UTPageHitHelper a = new UTPageHitHelper();
    private boolean O = false;
    private Map<String, String> z = new HashMap();
    private Map<String, UTPageEventObject> A = new HashMap();
    private String al = null;
    private Map<String, String> B = new HashMap();
    private String am = null;

    /* JADX INFO: renamed from: a, reason: collision with other field name */
    private Queue<UTPageEventObject> f462a = new LinkedList();
    private Map<Object, String> C = new HashMap();

    public static class UTPageEventObject {
        private Map<String, String> z = new HashMap();
        private long A = 0;
        private Uri a = null;
        private String an = null;
        private String ao = null;

        /* JADX INFO: renamed from: a, reason: collision with other field name */
        private UTPageStatus f463a = null;
        private boolean P = false;
        private boolean Q = false;
        private boolean R = false;
        private String ap = null;

        public void setCacheKey(String str) {
            this.ap = str;
        }

        public String getCacheKey() {
            return this.ap;
        }

        public void resetPropertiesWithoutSkipFlagAndH5Flag() {
            this.z = new HashMap();
            this.A = 0L;
            this.a = null;
            this.an = null;
            this.ao = null;
            UTPageStatus uTPageStatus = this.f463a;
            if (uTPageStatus == null || uTPageStatus != UTPageStatus.UT_H5_IN_WebView) {
                this.f463a = null;
            }
            this.P = false;
            this.R = false;
        }

        public boolean isH5Called() {
            return this.R;
        }

        public void setH5Called() {
            this.R = true;
        }

        public void setToSkipPage() {
            this.Q = true;
        }

        public boolean isSkipPage() {
            return this.Q;
        }

        public void setPageAppearCalled() {
            this.P = true;
        }

        public boolean isPageAppearCalled() {
            return this.P;
        }

        public void setPageStatus(UTPageStatus uTPageStatus) {
            this.f463a = uTPageStatus;
        }

        public UTPageStatus getPageStatus() {
            return this.f463a;
        }

        public Map<String, String> getPageProperties() {
            return this.z;
        }

        public void setPageProperties(Map<String, String> map) {
            this.z = map;
        }

        public long getPageStayTimstamp() {
            return this.A;
        }

        public void setPageStayTimstamp(long j) {
            this.A = j;
        }

        public Uri getPageUrl() {
            return this.a;
        }

        public void setPageUrl(Uri uri) {
            this.a = uri;
        }

        public void setPageName(String str) {
            this.an = str;
        }

        public String getPageName() {
            return this.an;
        }

        public void setRefPage(String str) {
            this.ao = str;
        }

        public String getRefPage() {
            return this.ao;
        }
    }

    public static UTPageHitHelper getInstance() {
        return a;
    }

    synchronized Map<String, String> c() {
        if (this.B == null || this.B.size() <= 0) {
            return null;
        }
        HashMap map = new HashMap();
        map.putAll(this.B);
        this.B.clear();
        return map;
    }

    synchronized void a(UTPageEventObject uTPageEventObject) {
        uTPageEventObject.resetPropertiesWithoutSkipFlagAndH5Flag();
        if (!this.f462a.contains(uTPageEventObject)) {
            this.f462a.add(uTPageEventObject);
        }
        if (this.f462a.size() > 200) {
            for (int i = 0; i < 100; i++) {
                UTPageEventObject uTPageEventObjectPoll = this.f462a.poll();
                if (uTPageEventObjectPoll != null && this.A.containsKey(uTPageEventObjectPoll.getCacheKey())) {
                    this.A.remove(uTPageEventObjectPoll.getCacheKey());
                }
            }
        }
    }

    @Deprecated
    public synchronized void turnOffAutoPageTrack() {
        this.O = true;
    }

    public String getCurrentPageName() {
        return this.am;
    }

    void pageAppearByAuto(Activity activity) {
        if (this.O) {
            return;
        }
        pageAppear(activity);
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    private String m227a(Object obj) {
        String simpleName;
        if (obj instanceof String) {
            simpleName = (String) obj;
        } else {
            simpleName = obj.getClass().getSimpleName();
        }
        return simpleName + obj.hashCode();
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    synchronized boolean m230a(Object obj) {
        if (obj != null) {
            UTPageEventObject uTPageEventObjectA = a(obj);
            if (uTPageEventObjectA.getPageStatus() != null) {
                if (uTPageEventObjectA.getPageStatus() == UTPageStatus.UT_H5_IN_WebView) {
                    return true;
                }
            }
        }
        return false;
    }

    /* JADX INFO: renamed from: a, reason: collision with other method in class */
    synchronized void m229a(Object obj) {
        if (obj != null) {
            UTPageEventObject uTPageEventObjectA = a(obj);
            if (uTPageEventObjectA.getPageStatus() != null) {
                uTPageEventObjectA.setH5Called();
            }
        }
    }

    private synchronized UTPageEventObject a(Object obj) {
        String strM227a = m227a(obj);
        if (this.A.containsKey(strM227a)) {
            return this.A.get(strM227a);
        }
        UTPageEventObject uTPageEventObject = new UTPageEventObject();
        this.A.put(strM227a, uTPageEventObject);
        uTPageEventObject.setCacheKey(strM227a);
        return uTPageEventObject;
    }

    private synchronized void a(String str, UTPageEventObject uTPageEventObject) {
        this.A.put(str, uTPageEventObject);
    }

    private synchronized void b(UTPageEventObject uTPageEventObject) {
        if (this.A.containsKey(uTPageEventObject.getCacheKey())) {
            this.A.remove(uTPageEventObject.getCacheKey());
        }
    }

    /* JADX INFO: renamed from: b, reason: collision with other method in class */
    private synchronized void m228b(Object obj) {
        String strM227a = m227a(obj);
        if (this.A.containsKey(strM227a)) {
            this.A.remove(strM227a);
        }
    }

    @Deprecated
    public synchronized void pageAppear(Object obj) {
        a(obj, null, false);
    }

    synchronized void a(Object obj, String str, boolean z) {
        if (obj != null) {
            String strM227a = m227a(obj);
            if (strM227a != null && strM227a.equals(this.al)) {
                return;
            }
            if (this.al != null) {
                i.a("lost 2001", "Last page requires leave(" + this.al + ").");
            }
            UTPageEventObject uTPageEventObjectA = a(obj);
            if (!z && uTPageEventObjectA.isSkipPage()) {
                i.a("skip page[pageAppear]", "page name:" + obj.getClass().getSimpleName());
                return;
            }
            String h5Url = UTMIVariables.getInstance().getH5Url();
            if (h5Url != null) {
                try {
                    this.z.put("spm", Uri.parse(h5Url).getQueryParameter("spm"));
                } catch (Throwable th) {
                    th.printStackTrace();
                }
                UTMIVariables.getInstance().setH5Url(null);
            }
            String strB = b(obj);
            if (TextUtils.isEmpty(str)) {
                str = strB;
            }
            if (!TextUtils.isEmpty(uTPageEventObjectA.getPageName())) {
                str = uTPageEventObjectA.getPageName();
            }
            this.am = str;
            uTPageEventObjectA.setPageName(str);
            uTPageEventObjectA.setPageStayTimstamp(SystemClock.elapsedRealtime());
            uTPageEventObjectA.setRefPage(UTMIVariables.getInstance().getRefPage());
            uTPageEventObjectA.setPageAppearCalled();
            if (this.B != null) {
                Map<String, String> pageProperties = uTPageEventObjectA.getPageProperties();
                if (pageProperties == null) {
                    uTPageEventObjectA.setPageProperties(this.B);
                } else {
                    HashMap map = new HashMap();
                    map.putAll(pageProperties);
                    map.putAll(this.B);
                    uTPageEventObjectA.setPageProperties(map);
                }
            }
            this.B = null;
            this.al = m227a(obj);
            b(uTPageEventObjectA);
            a(m227a(obj), uTPageEventObjectA);
        } else {
            i.a("pageAppear", "The page object should not be null");
        }
    }

    synchronized void pageAppear(Object obj, String str) {
        a(obj, str, false);
    }

    @Deprecated
    public synchronized void updatePageProperties(Map<String, String> map) {
        if (map != null) {
            this.z.putAll(map);
        }
    }

    synchronized void updatePageProperties(Object obj, Map<String, String> map) {
        if (obj != null && map != null) {
            if (map.size() != 0) {
                HashMap map2 = new HashMap();
                map2.putAll(map);
                UTPageEventObject uTPageEventObjectA = a(obj);
                Map<String, String> pageProperties = uTPageEventObjectA.getPageProperties();
                if (pageProperties == null) {
                    uTPageEventObjectA.setPageProperties(map2);
                } else {
                    HashMap map3 = new HashMap();
                    map3.putAll(pageProperties);
                    map3.putAll(map2);
                    uTPageEventObjectA.setPageProperties(map3);
                }
                return;
            }
        }
        i.a("updatePageProperties", "failed to update project, parameters should not be null and the map should not be empty");
    }

    synchronized void updatePageName(Object obj, String str) {
        if (obj != null) {
            if (!TextUtils.isEmpty(str)) {
                a(obj).setPageName(str);
                this.am = str;
            }
        }
    }

    synchronized void updatePageUrl(Object obj, Uri uri) {
        if (obj == null || uri == null) {
            return;
        }
        Log.i("url", "url" + uri.toString());
        a(obj).setPageUrl(uri);
    }

    synchronized void updatePageStatus(Object obj, UTPageStatus uTPageStatus) {
        if (obj == null || uTPageStatus == null) {
            return;
        }
        a(obj).setPageStatus(uTPageStatus);
    }

    synchronized void updateNextPageProperties(Map<String, String> map) {
        if (map != null) {
            HashMap map2 = new HashMap();
            map2.putAll(map);
            this.B = map2;
        }
    }

    void pageDisAppearByAuto(Activity activity) {
        if (this.O) {
            return;
        }
        pageDisAppear(activity);
    }

    synchronized void skipPage(Object obj) {
        if (obj == null) {
            return;
        }
        a(obj).setToSkipPage();
    }

    /* JADX WARN: Removed duplicated region for block: B:60:0x00e4 A[Catch: all -> 0x0132, TryCatch #0 {all -> 0x0132, blocks: (B:52:0x00b4, B:54:0x00c5, B:58:0x00de, B:60:0x00e4, B:62:0x00ed, B:66:0x00fc, B:67:0x0106, B:69:0x0112, B:70:0x0117, B:72:0x0121, B:73:0x0128, B:75:0x012e, B:57:0x00db), top: B:100:0x00b4, outer: #2, inners: #1 }] */
    /* JADX WARN: Removed duplicated region for block: B:69:0x0112 A[Catch: all -> 0x0132, TryCatch #0 {all -> 0x0132, blocks: (B:52:0x00b4, B:54:0x00c5, B:58:0x00de, B:60:0x00e4, B:62:0x00ed, B:66:0x00fc, B:67:0x0106, B:69:0x0112, B:70:0x0117, B:72:0x0121, B:73:0x0128, B:75:0x012e, B:57:0x00db), top: B:100:0x00b4, outer: #2, inners: #1 }] */
    /* JADX WARN: Removed duplicated region for block: B:72:0x0121 A[Catch: all -> 0x0132, TryCatch #0 {all -> 0x0132, blocks: (B:52:0x00b4, B:54:0x00c5, B:58:0x00de, B:60:0x00e4, B:62:0x00ed, B:66:0x00fc, B:67:0x0106, B:69:0x0112, B:70:0x0117, B:72:0x0121, B:73:0x0128, B:75:0x012e, B:57:0x00db), top: B:100:0x00b4, outer: #2, inners: #1 }] */
    /* JADX WARN: Removed duplicated region for block: B:75:0x012e A[Catch: all -> 0x0132, TRY_LEAVE, TryCatch #0 {all -> 0x0132, blocks: (B:52:0x00b4, B:54:0x00c5, B:58:0x00de, B:60:0x00e4, B:62:0x00ed, B:66:0x00fc, B:67:0x0106, B:69:0x0112, B:70:0x0117, B:72:0x0121, B:73:0x0128, B:75:0x012e, B:57:0x00db), top: B:100:0x00b4, outer: #2, inners: #1 }] */
    @java.lang.Deprecated
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public synchronized void pageDisAppear(java.lang.Object r12) {
        /*
            Method dump skipped, instruction units count: 446
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.ut.mini.UTPageHitHelper.pageDisAppear(java.lang.Object):void");
    }

    private static String a(Uri uri) {
        List<String> queryParameters;
        if (uri == null || (queryParameters = uri.getQueryParameters(Constants.KEY_TTID)) == null) {
            return null;
        }
        for (String str : queryParameters) {
            if (!str.contains("@") && !str.contains("%40")) {
                return str;
            }
        }
        return null;
    }

    private static String b(Object obj) {
        String simpleName = obj.getClass().getSimpleName();
        return (simpleName == null || !simpleName.toLowerCase().endsWith(AgooConstants.OPEN_ACTIIVTY_NAME)) ? simpleName : simpleName.substring(0, simpleName.length() - 8);
    }
}
