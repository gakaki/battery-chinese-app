package io.dcloud.sdk.core.module;

import android.app.Activity;
import android.view.View;
import io.dcloud.sdk.core.entry.DCloudAOLSlot;
import io.dcloud.sdk.core.interfaces.AOLLoader;
import io.dcloud.sdk.core.util.TidUtil;
import io.dcloud.sdk.poly.base.utils.C2668e;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public abstract class DCBaseAOL {

    /* JADX INFO: renamed from: a */
    private final DCloudAOLSlot f7120a;

    /* JADX INFO: renamed from: b */
    private final Activity f7121b;

    /* JADX INFO: renamed from: c */
    private int f7122c = -1;

    /* JADX INFO: renamed from: d */
    protected int f7123d = -1;

    /* JADX INFO: renamed from: e */
    protected int f7124e = -1;

    /* JADX INFO: renamed from: f */
    private boolean f7125f = false;

    /* JADX INFO: renamed from: g */
    protected int f7126g;

    /* JADX INFO: renamed from: h */
    private String f7127h;

    /* JADX INFO: renamed from: i */
    private String f7128i;

    /* JADX INFO: renamed from: j */
    private String f7129j;

    /* JADX INFO: renamed from: k */
    private String f7130k;

    /* JADX INFO: renamed from: l */
    private int f7131l;

    /* JADX INFO: renamed from: m */
    private String f7132m;

    /* JADX INFO: renamed from: n */
    private String f7133n;

    /* JADX INFO: renamed from: o */
    private int f7134o;

    /* JADX INFO: renamed from: p */
    private boolean f7135p;

    /* JADX INFO: renamed from: q */
    private JSONObject f7136q;

    /* JADX INFO: renamed from: r */
    private int f7137r;

    /* JADX INFO: renamed from: s */
    protected String f7138s;

    /* JADX INFO: renamed from: t */
    protected AOLLoader.VAOLInteractionListener f7139t;

    /* JADX INFO: renamed from: u */
    protected AOLLoader.FeedAOLInteractionListener f7140u;

    public DCBaseAOL(DCloudAOLSlot dCloudAOLSlot, Activity activity) {
        this.f7120a = dCloudAOLSlot;
        this.f7121b = activity;
    }

    /* JADX INFO: renamed from: a */
    public void m7424a(int i) {
        this.f7137r = i;
    }

    /* JADX INFO: renamed from: a */
    public final void m7425a(AOLLoader.FeedAOLInteractionListener feedAOLInteractionListener) {
        this.f7140u = feedAOLInteractionListener;
    }

    /* JADX INFO: renamed from: a */
    public final void m7426a(AOLLoader.VAOLInteractionListener vAOLInteractionListener) {
        this.f7139t = vAOLInteractionListener;
    }

    /* JADX INFO: renamed from: a */
    public void m7427a(JSONObject jSONObject) {
        this.f7136q = jSONObject;
    }

    /* JADX INFO: renamed from: a */
    public void m7428a(boolean z) {
        this.f7135p = z;
    }

    /* JADX INFO: renamed from: b */
    public void m7429b(int i) {
        this.f7134o = i;
    }

    /* JADX INFO: renamed from: b */
    public final void m7430b(String str) {
        this.f7128i = str;
    }

    /* JADX INFO: renamed from: b */
    public void m7431b(boolean z) {
        this.f7125f = z;
    }

    public void biddingFail(int i, int i2, int i3) {
        C2668e.m7495b("uniAd", "bidding fail:" + getType() + ",Win:" + i + ",second:" + i2 + ",slot:" + getSlotId());
    }

    public void biddingSuccess(int i, int i2) {
        C2668e.m7495b("uniAd", "bidding success:" + getType() + ",Win:" + i + ",second:" + i2 + ",slot:" + getSlotId());
    }

    /* JADX INFO: renamed from: c */
    public void m7432c(String str) {
        this.f7129j = str;
    }

    /* JADX INFO: renamed from: d */
    public void m7433d(String str) {
        this.f7130k = str;
    }

    public abstract void destroy();

    /* JADX INFO: renamed from: e */
    public void m7434e(String str) {
        this.f7132m = str;
    }

    /* JADX INFO: renamed from: f */
    public void m7435f(String str) {
        this.f7133n = str;
    }

    /* JADX INFO: renamed from: g */
    public final void m7436g(String str) {
        this.f7127h = str;
    }

    public int getAcpt() {
        return this.f7137r;
    }

    public Activity getActivity() {
        return this.f7121b;
    }

    public int getAdStatus() {
        return -1;
    }

    public int getAdType() {
        return this.f7126g;
    }

    public String getDCloudId() {
        return this.f7120a.getAdpid();
    }

    public View getExpressAdView(Activity activity) {
        return null;
    }

    public AOLLoader.FeedAOLInteractionListener getFeedAdCallback() {
        return this.f7140u;
    }

    public int getFeedType() {
        return this.f7131l;
    }

    public String getMiniRequestType() {
        return this.f7132m;
    }

    public int getMiniType() {
        return this.f7134o;
    }

    public JSONObject getParams() {
        return this.f7136q;
    }

    public String getPath() {
        return this.f7133n;
    }

    public DCloudAOLSlot getSlot() {
        return this.f7120a;
    }

    public String getSlotId() {
        return this.f7127h;
    }

    public String getTid() {
        return TidUtil.getTid(getType(), getAdType());
    }

    public String getType() {
        return this.f7138s;
    }

    public AOLLoader.VAOLInteractionListener getVideoAdCallback() {
        return this.f7139t;
    }

    public boolean isEnd() {
        return this.f7135p;
    }

    public boolean isSlotSupportBidding() {
        return this.f7125f;
    }

    public abstract boolean isValid();

    /* JADX INFO: renamed from: p */
    public String mo6634p() {
        return this.f7128i;
    }

    /* JADX INFO: renamed from: q */
    protected String m7437q() {
        return this.f7129j;
    }

    /* JADX INFO: renamed from: r */
    public int mo6894r() {
        return this.f7122c;
    }

    public void render() {
    }

    /* JADX INFO: renamed from: s */
    public String m7438s() {
        return this.f7120a.getEI();
    }

    public final void setBiddingECPM(int i) {
        if (i > 0) {
            C2668e.m7496c(getType() + " current cpm:" + i);
            this.f7122c = i;
        }
    }

    public void setFeedType(int i) {
        this.f7131l = i;
    }

    public void startLoadTime() {
    }

    /* JADX INFO: renamed from: t */
    public String m7439t() {
        return this.f7130k;
    }

    /* JADX INFO: renamed from: u */
    public int m7440u() {
        return this.f7123d;
    }

    /* JADX INFO: renamed from: v */
    public boolean mo6895v() {
        return false;
    }
}
