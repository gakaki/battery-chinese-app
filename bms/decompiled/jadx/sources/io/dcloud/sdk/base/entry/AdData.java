package io.dcloud.sdk.base.entry;

import android.content.Context;
import android.content.Intent;
import android.graphics.RectF;
import android.net.Uri;
import android.os.Parcel;
import android.os.Parcelable;
import android.text.TextUtils;
import android.view.MotionEvent;
import androidx.core.app.JobIntentService;
import com.autonavi.amap.mapcore.AMapEngineUtils;
import com.dcloud.android.widget.dialog.DCloudAlertDialog;
import io.dcloud.common.DHInterface.IWebview;
import io.dcloud.p058h.p059a.p061d.p062b.C2462b;
import io.dcloud.p058h.p059a.p061d.p062b.C2468h;
import io.dcloud.p058h.p059a.p061d.p062b.C2469i;
import io.dcloud.p058h.p059a.p064e.C2474b;
import io.dcloud.p058h.p059a.p064e.C2475c;
import io.dcloud.p058h.p059a.p064e.C2476d;
import io.dcloud.p058h.p059a.p064e.C2478f;
import io.dcloud.sdk.base.service.DownloadService;
import java.io.File;
import java.io.UnsupportedEncodingException;
import java.lang.reflect.Field;
import java.net.URLEncoder;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public class AdData implements Parcelable {
    public static final Parcelable.Creator<AdData> CREATOR = new C2642d();

    /* JADX INFO: renamed from: a */
    private int f7035a;
    private String action;

    /* JADX INFO: renamed from: b */
    private String f7036b;
    private String bundle;

    /* JADX INFO: renamed from: c */
    private byte[] f7037c;

    /* JADX INFO: renamed from: d */
    private String f7038d;
    private String downloadAppName;
    private String dplk;

    /* JADX INFO: renamed from: e */
    private String f7039e;
    private String expires;

    /* JADX INFO: renamed from: f */
    private String f7040f;

    /* JADX INFO: renamed from: g */
    private String f7041g;

    /* JADX INFO: renamed from: h */
    private String f7042h;

    /* JADX INFO: renamed from: i */
    private List<TrackerBean> f7043i;

    /* JADX INFO: renamed from: j */
    private List<TrackerBean> f7044j;

    /* JADX INFO: renamed from: k */
    private List<TrackerBean> f7045k;

    /* JADX INFO: renamed from: l */
    private MotionEvent f7046l;

    /* JADX INFO: renamed from: m */
    private MotionEvent f7047m;

    /* JADX INFO: renamed from: n */
    private boolean f7048n;

    /* JADX INFO: renamed from: o */
    private RectF f7049o;

    /* JADX INFO: renamed from: p */
    protected Context f7050p;
    private String price;
    private String provider;
    private String src;
    private String tid;

    /* JADX INFO: renamed from: ua */
    private String f7051ua;
    private String url;

    /* JADX INFO: loaded from: classes2.dex */
    public static class ExtBean implements Parcelable {
        public static final Parcelable.Creator<ExtBean> CREATOR = new C2637a();

        /* JADX INFO: renamed from: a */
        private String f7052a;

        /* JADX INFO: renamed from: b */
        private int f7053b;

        /* JADX INFO: renamed from: io.dcloud.sdk.base.entry.AdData$ExtBean$a */
        class C2637a implements Parcelable.Creator<ExtBean> {
            C2637a() {
            }

            @Override // android.os.Parcelable.Creator
            /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
            public ExtBean createFromParcel(Parcel parcel) {
                return new ExtBean(parcel);
            }

            @Override // android.os.Parcelable.Creator
            /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
            public ExtBean[] newArray(int i) {
                return new ExtBean[i];
            }
        }

        public ExtBean() {
        }

        @Override // android.os.Parcelable
        public int describeContents() {
            return 0;
        }

        @Override // android.os.Parcelable
        public void writeToParcel(Parcel parcel, int i) {
            parcel.writeString(this.f7052a);
            parcel.writeInt(this.f7053b);
        }

        protected ExtBean(Parcel parcel) {
            this.f7052a = parcel.readString();
            this.f7053b = parcel.readInt();
        }
    }

    /* JADX INFO: renamed from: io.dcloud.sdk.base.entry.AdData$a */
    /* JADX INFO: loaded from: classes2.dex */
    class RunnableC2639a implements Runnable {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ String f7055a;

        /* JADX INFO: renamed from: b */
        final /* synthetic */ InterfaceC2643e f7056b;

        RunnableC2639a(String str, InterfaceC2643e interfaceC2643e) {
            this.f7055a = str;
            this.f7056b = interfaceC2643e;
        }

        @Override // java.lang.Runnable
        public void run() {
            byte[] bArrM6554a = C2476d.m6554a(AdData.this.src, (HashMap<String, String>) null, true, new String[1]);
            if (bArrM6554a == null) {
                InterfaceC2643e interfaceC2643e = this.f7056b;
                if (interfaceC2643e != null) {
                    interfaceC2643e.mo6449a(60009, "图片下载失败");
                    return;
                }
                return;
            }
            AdData.this.f7037c = bArrM6554a;
            C2475c.m6543a(AdData.this.f7037c, 0, this.f7055a);
            AdData.this.f7036b = this.f7055a;
            InterfaceC2643e interfaceC2643e2 = this.f7056b;
            if (interfaceC2643e2 != null) {
                interfaceC2643e2.mo6448a();
            }
        }
    }

    /* JADX INFO: renamed from: io.dcloud.sdk.base.entry.AdData$b */
    /* JADX INFO: loaded from: classes2.dex */
    class RunnableC2640b implements Runnable {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ Context f7058a;

        RunnableC2640b(Context context) {
            this.f7058a = context;
        }

        @Override // java.lang.Runnable
        public void run() {
            Context context = this.f7058a;
            if (context != null) {
                C2462b.m6453a(context, AdData.this.f7040f, AdData.this.tid, "", 50, AdData.this.f7039e, AdData.this.f7042h, AdData.this.f7041g, null);
            }
        }
    }

    /* JADX INFO: renamed from: io.dcloud.sdk.base.entry.AdData$c */
    /* JADX INFO: loaded from: classes2.dex */
    class RunnableC2641c implements Runnable {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ TrackerBean f7060a;

        RunnableC2641c(TrackerBean trackerBean) {
            this.f7060a = trackerBean;
        }

        @Override // java.lang.Runnable
        public void run() {
            try {
                String strM7362a = AdData.this.m7362a(this.f7060a.f7054a);
                HashMap map = new HashMap();
                map.put(IWebview.USER_AGENT, C2469i.m6527e(AdData.this.f7050p));
                C2476d.m6553a(strM7362a, (HashMap<String, String>) map, true);
            } catch (Exception unused) {
            }
        }
    }

    /* JADX INFO: renamed from: io.dcloud.sdk.base.entry.AdData$d */
    /* JADX INFO: loaded from: classes2.dex */
    class C2642d implements Parcelable.Creator<AdData> {
        C2642d() {
        }

        @Override // android.os.Parcelable.Creator
        /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
        public AdData createFromParcel(Parcel parcel) {
            return new AdData(parcel);
        }

        @Override // android.os.Parcelable.Creator
        /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
        public AdData[] newArray(int i) {
            return new AdData[i];
        }
    }

    /* JADX INFO: renamed from: io.dcloud.sdk.base.entry.AdData$e */
    /* JADX INFO: loaded from: classes2.dex */
    public interface InterfaceC2643e {
        /* JADX INFO: renamed from: a */
        void mo6448a();

        /* JADX INFO: renamed from: a */
        void mo6449a(int i, String str);
    }

    public AdData() {
        this.f7035a = 5000;
        this.f7039e = "";
        this.f7043i = new ArrayList();
        this.f7044j = new ArrayList();
        this.f7045k = new ArrayList();
        this.f7048n = false;
        this.f7049o = new RectF();
    }

    /* JADX INFO: renamed from: a */
    public void m7365a(RectF rectF) {
        this.f7049o = rectF;
    }

    /* JADX INFO: renamed from: a */
    public void m7366a(MotionEvent motionEvent) {
        this.f7046l = motionEvent;
    }

    /* JADX INFO: renamed from: b */
    public String m7368b() {
        return this.f7042h;
    }

    /* JADX INFO: renamed from: b */
    public void m7369b(MotionEvent motionEvent) {
        this.f7047m = motionEvent;
    }

    /* JADX INFO: renamed from: c */
    public String m7371c() {
        return this.f7039e;
    }

    /* JADX INFO: renamed from: c */
    public void m7372c(Context context) {
        this.f7050p = context;
    }

    /* JADX INFO: renamed from: d */
    public String m7373d() {
        return this.f7041g;
    }

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    /* JADX INFO: renamed from: e */
    public String m7374e() {
        return this.f7040f;
    }

    /* JADX INFO: renamed from: f */
    public String m7375f() {
        return this.f7036b;
    }

    /* JADX INFO: renamed from: g */
    public byte[] m7376g() {
        return this.f7037c;
    }

    /* JADX INFO: renamed from: h */
    public String m7377h() {
        JSONObject jSONObject = new JSONObject();
        try {
            jSONObject.put("expires", this.expires);
        } catch (JSONException unused) {
        }
        return jSONObject.toString();
    }

    /* JADX INFO: renamed from: i */
    public int m7378i() {
        return this.f7035a;
    }

    /* JADX INFO: renamed from: j */
    public String m7379j() {
        return this.tid;
    }

    /* JADX INFO: renamed from: k */
    public String m7380k() {
        return this.f7038d;
    }

    /* JADX INFO: renamed from: l */
    public String m7381l() {
        return this.url;
    }

    /* JADX INFO: renamed from: n */
    public boolean m7383n() {
        return (TextUtils.isEmpty(this.src) || TextUtils.isEmpty(this.action) || TextUtils.isEmpty(this.url)) ? false : true;
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        parcel.writeString(this.provider);
        parcel.writeString(this.f7051ua);
        parcel.writeString(this.src);
        parcel.writeString(this.action);
        parcel.writeString(this.url);
        parcel.writeString(this.bundle);
        parcel.writeString(this.downloadAppName);
        parcel.writeString(this.dplk);
        parcel.writeString(this.price);
        parcel.writeString(this.tid);
        parcel.writeString(this.expires);
        parcel.writeString(this.f7036b);
        parcel.writeByteArray(this.f7037c);
        parcel.writeString(this.f7038d);
        parcel.writeString(this.f7039e);
        parcel.writeString(this.f7040f);
        parcel.writeString(this.f7041g);
        parcel.writeString(this.f7042h);
        parcel.writeTypedList(this.f7043i);
        parcel.writeTypedList(this.f7044j);
        parcel.writeTypedList(this.f7045k);
        parcel.writeParcelable(this.f7046l, i);
        parcel.writeParcelable(this.f7047m, i);
        parcel.writeByte(this.f7048n ? (byte) 1 : (byte) 0);
        parcel.writeParcelable(this.f7049o, i);
    }

    /* JADX INFO: loaded from: classes2.dex */
    public static class TrackerBean implements Parcelable {
        public static final Parcelable.Creator<TrackerBean> CREATOR = new C2638a();

        /* JADX INFO: renamed from: a */
        private String f7054a;

        /* JADX INFO: renamed from: io.dcloud.sdk.base.entry.AdData$TrackerBean$a */
        class C2638a implements Parcelable.Creator<TrackerBean> {
            C2638a() {
            }

            @Override // android.os.Parcelable.Creator
            /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
            public TrackerBean createFromParcel(Parcel parcel) {
                return new TrackerBean(parcel);
            }

            @Override // android.os.Parcelable.Creator
            /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
            public TrackerBean[] newArray(int i) {
                return new TrackerBean[i];
            }
        }

        public TrackerBean(String str) {
            this.f7054a = str;
        }

        @Override // android.os.Parcelable
        public int describeContents() {
            return 0;
        }

        @Override // android.os.Parcelable
        public void writeToParcel(Parcel parcel, int i) {
            parcel.writeString(this.f7054a);
        }

        protected TrackerBean(Parcel parcel) {
            this.f7054a = parcel.readString();
        }
    }

    /* JADX INFO: renamed from: b */
    void m7370b(JSONObject jSONObject) {
        C2468h.m6515a().m6520a(this.f7050p, this, jSONObject.toString());
    }

    /* JADX INFO: renamed from: a */
    private void m7353a(JSONObject jSONObject, InterfaceC2643e interfaceC2643e) {
        JSONObject jSONObjectOptJSONObject = jSONObject.optJSONObject("data");
        if (jSONObjectOptJSONObject == null) {
            if (interfaceC2643e != null) {
                interfaceC2643e.mo6449a(60007, "无广告填充");
                return;
            }
            return;
        }
        ArrayList<Field> arrayList = new ArrayList(Arrays.asList(getClass().getDeclaredFields()));
        if (getClass().getSuperclass() != null) {
            Field[] declaredFields = getClass().getSuperclass().getDeclaredFields();
            if (declaredFields.length > 0) {
                arrayList.addAll(Arrays.asList(declaredFields));
            }
        }
        for (Field field : arrayList) {
            try {
                if (field.getType() == String.class && jSONObjectOptJSONObject.has(field.getName())) {
                    String strOptString = jSONObjectOptJSONObject.optString(field.getName());
                    field.setAccessible(true);
                    field.set(this, strOptString);
                }
            } catch (IllegalAccessException | Exception unused) {
            }
        }
        if (TextUtils.isEmpty(this.src)) {
            if (interfaceC2643e != null) {
                interfaceC2643e.mo6449a(60008, "图片资源路径异常");
                return;
            }
            return;
        }
        String str = this.f7050p.getCacheDir().getAbsolutePath() + "/dcloud_ad/img/" + this.src.hashCode();
        if (!new File(str).exists()) {
            C2478f.m6557a().m6558a(new RunnableC2639a(str, interfaceC2643e));
            return;
        }
        this.f7036b = str;
        if (interfaceC2643e != null) {
            interfaceC2643e.mo6448a();
        }
    }

    /* JADX INFO: renamed from: b */
    private void m7355b(Context context) {
        m7350a(this.f7044j);
        if (!TextUtils.isEmpty(this.dplk) && C2474b.m6540d(context, this.dplk)) {
            m7350a(this.f7045k);
            C2478f.m6557a().m6558a(new RunnableC2640b(context));
        }
        String str = this.action;
        str.hashCode();
        str.hashCode();
        switch (str) {
            case "url":
                try {
                    Intent intent = new Intent();
                    intent.setClass(context, Class.forName("io.dcloud.sdk.activity.WebViewActivity"));
                    intent.putExtra("url", this.url);
                    intent.setData(Uri.parse(this.url));
                    intent.setAction("android.intent.action.VIEW");
                    intent.setFlags(AMapEngineUtils.MAX_P20_WIDTH);
                    context.startActivity(intent);
                    break;
                } catch (Exception unused) {
                    return;
                }
                break;
            case "browser":
                C2474b.m6539c(context, this.url);
                break;
            case "download":
                Intent intent2 = new Intent();
                intent2.putExtra("url", this.url);
                intent2.putExtra("data", this);
                JobIntentService.enqueueWork(context, (Class<?>) DownloadService.class, 10010, intent2);
                break;
        }
    }

    /* JADX INFO: renamed from: m */
    public boolean m7382m() {
        if (this.f7050p == null) {
            return false;
        }
        return new File(this.f7050p.getCacheDir().getAbsolutePath() + "/dcloud_ad/" + this.src.hashCode()).exists();
    }

    protected AdData(Parcel parcel) {
        this.f7035a = 5000;
        this.f7039e = "";
        this.f7043i = new ArrayList();
        this.f7044j = new ArrayList();
        this.f7045k = new ArrayList();
        this.f7048n = false;
        this.f7049o = new RectF();
        this.provider = parcel.readString();
        this.f7051ua = parcel.readString();
        this.src = parcel.readString();
        this.action = parcel.readString();
        this.url = parcel.readString();
        this.bundle = parcel.readString();
        this.downloadAppName = parcel.readString();
        this.dplk = parcel.readString();
        this.price = parcel.readString();
        this.tid = parcel.readString();
        this.expires = parcel.readString();
        this.f7036b = parcel.readString();
        this.f7037c = parcel.createByteArray();
        this.f7038d = parcel.readString();
        this.f7039e = parcel.readString();
        this.f7040f = parcel.readString();
        this.f7041g = parcel.readString();
        this.f7042h = parcel.readString();
        Parcelable.Creator<TrackerBean> creator = TrackerBean.CREATOR;
        this.f7043i = parcel.createTypedArrayList(creator);
        this.f7044j = parcel.createTypedArrayList(creator);
        this.f7045k = parcel.createTypedArrayList(creator);
        this.f7046l = (MotionEvent) parcel.readParcelable(MotionEvent.class.getClassLoader());
        this.f7047m = (MotionEvent) parcel.readParcelable(MotionEvent.class.getClassLoader());
        this.f7048n = parcel.readByte() != 0;
        this.f7049o = (RectF) parcel.readParcelable(RectF.class.getClassLoader());
    }

    /* JADX INFO: renamed from: a */
    private void m7352a(JSONObject jSONObject) {
        JSONObject jSONObjectOptJSONObject = jSONObject.optJSONObject("report");
        if (jSONObjectOptJSONObject != null) {
            m7351a(jSONObjectOptJSONObject.optJSONArray("imptracker"), this.f7043i);
            m7351a(jSONObjectOptJSONObject.optJSONArray("clktracker"), this.f7044j);
            m7351a(jSONObjectOptJSONObject.optJSONArray("dptracker"), this.f7045k);
        }
    }

    /* JADX INFO: renamed from: a */
    private void m7351a(JSONArray jSONArray, List<TrackerBean> list) {
        if (jSONArray != null) {
            for (int i = 0; i < jSONArray.length(); i++) {
                JSONObject jSONObjectOptJSONObject = jSONArray.optJSONObject(i);
                if (jSONObjectOptJSONObject != null) {
                    list.add(new TrackerBean(jSONObjectOptJSONObject.optString("url")));
                }
            }
        }
    }

    /* JADX INFO: renamed from: a */
    public void m7367a(JSONObject jSONObject, InterfaceC2643e interfaceC2643e, boolean z) {
        this.f7038d = String.valueOf(jSONObject.hashCode());
        m7352a(jSONObject);
        m7353a(jSONObject, interfaceC2643e);
        int iOptInt = jSONObject.optInt("skip", 5000);
        this.f7035a = iOptInt;
        if (iOptInt <= 0) {
            this.f7035a = 5000;
        }
        this.f7039e = jSONObject.optString("appid", "");
        this.f7042h = jSONObject.optString("adpid", "");
        this.tid = jSONObject.optString("tid", "");
        this.f7041g = jSONObject.optString("adid", "");
        this.f7040f = jSONObject.optString("did", "");
        if (m7383n() && z && !TextUtils.isEmpty(this.expires)) {
            m7370b(jSONObject);
        }
    }

    /* JADX INFO: renamed from: a */
    public void m7364a(Context context) {
        m7355b(context);
    }

    /* JADX INFO: renamed from: a */
    String m7362a(String str) {
        try {
            String strReplace = str.replace("${User-Agent}", URLEncoder.encode(C2469i.m6527e(this.f7050p), "utf-8")).replace("${click_id}", "");
            MotionEvent motionEvent = this.f7046l;
            int iRound = DCloudAlertDialog.DARK_THEME;
            String strReplace2 = strReplace.replace("${down_x}", String.valueOf(motionEvent != null ? Math.round(motionEvent.getX()) : DCloudAlertDialog.DARK_THEME));
            MotionEvent motionEvent2 = this.f7046l;
            String strReplace3 = strReplace2.replace("${down_y}", String.valueOf(motionEvent2 != null ? Math.round(motionEvent2.getY()) : DCloudAlertDialog.DARK_THEME));
            MotionEvent motionEvent3 = this.f7047m;
            String strReplace4 = strReplace3.replace("${up_x}", String.valueOf(motionEvent3 != null ? Math.round(motionEvent3.getX()) : DCloudAlertDialog.DARK_THEME));
            MotionEvent motionEvent4 = this.f7047m;
            String strReplace5 = strReplace4.replace("${up_y}", String.valueOf(motionEvent4 != null ? Math.round(motionEvent4.getY()) : DCloudAlertDialog.DARK_THEME));
            MotionEvent motionEvent5 = this.f7046l;
            String strReplace6 = strReplace5.replace("${relative_down_x}", String.valueOf(motionEvent5 != null ? Math.round(motionEvent5.getX() - this.f7049o.left) : DCloudAlertDialog.DARK_THEME));
            MotionEvent motionEvent6 = this.f7046l;
            String strReplace7 = strReplace6.replace("${relative_down_y}", String.valueOf(motionEvent6 != null ? Math.round(motionEvent6.getY() - this.f7049o.top) : DCloudAlertDialog.DARK_THEME));
            MotionEvent motionEvent7 = this.f7047m;
            String strReplace8 = strReplace7.replace("${relative_up_x}", String.valueOf(motionEvent7 != null ? Math.round(motionEvent7.getX() - this.f7049o.left) : DCloudAlertDialog.DARK_THEME));
            MotionEvent motionEvent8 = this.f7047m;
            if (motionEvent8 != null) {
                iRound = Math.round(motionEvent8.getY() - this.f7049o.top);
            }
            return strReplace8.replace("${relative_up_y}", String.valueOf(iRound)).replace("${ts}", String.valueOf(System.currentTimeMillis()));
        } catch (UnsupportedEncodingException unused) {
            return str;
        }
    }

    /* JADX INFO: renamed from: a */
    private void m7350a(List<TrackerBean> list) {
        Iterator<TrackerBean> it = list.iterator();
        while (it.hasNext()) {
            C2478f.m6557a().m6558a(new RunnableC2641c(it.next()));
        }
    }

    /* JADX INFO: renamed from: a */
    public void mo7363a() {
        m7350a(this.f7043i);
    }
}
