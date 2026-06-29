package io.dcloud.p036e.p037b;

import android.R;
import android.app.Activity;
import android.graphics.Rect;
import android.util.DisplayMetrics;
import android.view.View;
import io.dcloud.common.DHInterface.IAppInfo;
import io.dcloud.common.DHInterface.IOnCreateSplashView;
import io.dcloud.common.DHInterface.IWebAppRootView;
import io.dcloud.common.adapter.util.C1955SP;
import io.dcloud.common.adapter.util.MessageHandler;
import io.dcloud.common.adapter.util.PermissionUtil;
import io.dcloud.common.adapter.util.ViewRect;
import io.dcloud.common.util.AppStatusBarManager;
import io.dcloud.common.util.BaseInfo;
import io.dcloud.common.util.PdrUtil;

/* JADX INFO: renamed from: io.dcloud.e.b.f */
/* JADX INFO: loaded from: classes2.dex */
public class C2060f implements IAppInfo {

    /* JADX INFO: renamed from: m */
    AppStatusBarManager f5478m;

    /* JADX INFO: renamed from: a */
    protected Activity f5466a = null;

    /* JADX INFO: renamed from: b */
    protected IWebAppRootView f5467b = null;

    /* JADX INFO: renamed from: c */
    private IOnCreateSplashView f5468c = null;

    /* JADX INFO: renamed from: d */
    public int f5469d = 0;

    /* JADX INFO: renamed from: e */
    public int f5470e = 0;

    /* JADX INFO: renamed from: f */
    public int f5471f = 0;

    /* JADX INFO: renamed from: g */
    public int f5472g = 0;

    /* JADX INFO: renamed from: h */
    public int f5473h = 0;

    /* JADX INFO: renamed from: i */
    protected boolean f5474i = false;

    /* JADX INFO: renamed from: j */
    private boolean f5475j = false;

    /* JADX INFO: renamed from: k */
    private int f5476k = 0;

    /* JADX INFO: renamed from: l */
    ViewRect f5477l = new ViewRect();

    /* JADX INFO: renamed from: n */
    public String f5479n = "none";

    /* JADX INFO: renamed from: o */
    public String f5480o = null;

    /* JADX INFO: renamed from: p */
    protected boolean f5481p = false;

    /* JADX INFO: renamed from: q */
    protected boolean f5482q = false;

    /* JADX INFO: renamed from: io.dcloud.e.b.f$a */
    class a implements MessageHandler.IMessages {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ String f5483a;

        a(String str) {
            this.f5483a = str;
        }

        @Override // io.dcloud.common.adapter.util.MessageHandler.IMessages
        public void execute(Object obj) {
            if ("landscape".equals(this.f5483a)) {
                C2060f.this.f5466a.setRequestedOrientation(6);
                return;
            }
            if ("landscape-primary".equals(this.f5483a)) {
                C2060f.this.f5466a.setRequestedOrientation(0);
                return;
            }
            if ("landscape-secondary".equals(this.f5483a)) {
                C2060f.this.f5466a.setRequestedOrientation(8);
                return;
            }
            if ("portrait".equals(this.f5483a)) {
                C2060f.this.f5466a.setRequestedOrientation(7);
                return;
            }
            if ("portrait-primary".equals(this.f5483a)) {
                C2060f.this.f5466a.setRequestedOrientation(1);
            } else if ("portrait-secondary".equals(this.f5483a)) {
                C2060f.this.f5466a.setRequestedOrientation(9);
            } else {
                C2060f.this.f5466a.setRequestedOrientation(4);
            }
        }
    }

    public int checkSelfPermission(String str, String str2) {
        return PermissionUtil.checkSelfPermission(this.f5466a, str, str2);
    }

    @Override // io.dcloud.common.DHInterface.IAppInfo
    public void clearMaskLayerCount() {
        this.f5476k = 0;
    }

    @Override // io.dcloud.common.DHInterface.IAppInfo
    public Activity getActivity() {
        return this.f5466a;
    }

    @Override // io.dcloud.common.DHInterface.IAppInfo
    public ViewRect getAppViewRect() {
        return this.f5477l;
    }

    @Override // io.dcloud.common.DHInterface.IAppInfo, io.dcloud.common.DHInterface.IType_IntValue
    public int getInt(int i) {
        if (i == 0) {
            return this.f5469d;
        }
        if (i == 1) {
            return this.f5473h;
        }
        if (i != 2) {
            return -1;
        }
        return this.f5470e;
    }

    @Override // io.dcloud.common.DHInterface.IAppInfo
    public int getMaskLayerCount() {
        return this.f5476k;
    }

    @Override // io.dcloud.common.DHInterface.IAppInfo
    public IOnCreateSplashView getOnCreateSplashView() {
        return this.f5468c;
    }

    @Override // io.dcloud.common.DHInterface.IAppInfo
    public int getRequestedOrientation() {
        return this.f5466a.getRequestedOrientation();
    }

    @Override // io.dcloud.common.DHInterface.IAppInfo
    public boolean isFullScreen() {
        return this.f5474i;
    }

    @Override // io.dcloud.common.DHInterface.IAppInfo
    public boolean isVerticalScreen() {
        return this.f5466a.getResources().getConfiguration().orientation == 1;
    }

    @Override // io.dcloud.common.DHInterface.IAppInfo
    public IWebAppRootView obtainWebAppRootView() {
        return this.f5467b;
    }

    public void requestPermissions(String[] strArr, int i) {
        PermissionUtil.requestPermissions(this.f5466a, strArr, i);
    }

    @Override // io.dcloud.common.DHInterface.IAppInfo
    public void setFullScreen(boolean z) {
        if (BaseInfo.sGlobalFullScreen != z) {
            this.f5474i = z;
            AppStatusBarManager appStatusBarManager = this.f5478m;
            if (appStatusBarManager != null) {
                appStatusBarManager.setFullScreen(getActivity(), z);
            }
            updateScreenInfo(this.f5474i ? 2 : 3);
        }
        BaseInfo.sGlobalFullScreen = z;
    }

    @Override // io.dcloud.common.DHInterface.IAppInfo
    public void setMaskLayer(boolean z) {
        this.f5475j = z;
        if (z) {
            this.f5476k++;
            return;
        }
        int i = this.f5476k - 1;
        this.f5476k = i;
        if (i < 0) {
            this.f5476k = 0;
        }
    }

    @Override // io.dcloud.common.DHInterface.IAppInfo
    public void setOnCreateSplashView(IOnCreateSplashView iOnCreateSplashView) {
        this.f5468c = iOnCreateSplashView;
    }

    @Override // io.dcloud.common.DHInterface.IAppInfo
    public void setRequestedOrientation(String str) {
        try {
            MessageHandler.sendMessage(new a(str), 48L, str);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    @Override // io.dcloud.common.DHInterface.IAppInfo
    public void setWebAppRootView(IWebAppRootView iWebAppRootView) {
        this.f5467b = iWebAppRootView;
    }

    /* JADX INFO: renamed from: a */
    void mo5685a(Activity activity) {
        if (this.f5478m == null) {
            this.f5478m = new AppStatusBarManager(activity, this);
        }
        this.f5466a = activity;
    }

    @Override // io.dcloud.common.DHInterface.IAppInfo
    public void updateScreenInfo(int i) {
        if (!this.f5474i && this.f5471f == 0) {
            Rect rect = new Rect();
            this.f5466a.getWindow().getDecorView().getWindowVisibleDisplayFrame(rect);
            int i2 = rect.top;
            this.f5471f = i2;
            if (i2 > 0) {
                C1955SP.setBundleData(getActivity(), BaseInfo.PDR, "StatusBarHeight", String.valueOf(this.f5471f));
            }
        }
        DisplayMetrics displayMetrics = this.f5466a.getResources().getDisplayMetrics();
        int i3 = displayMetrics.widthPixels;
        int i4 = displayMetrics.heightPixels;
        boolean z = i3 < i4;
        boolean zIsAllScreenDevice = PdrUtil.isAllScreenDevice(this.f5466a);
        if (zIsAllScreenDevice) {
            this.f5466a.getWindowManager().getDefaultDisplay().getRealMetrics(displayMetrics);
            int i5 = displayMetrics.widthPixels;
            int i6 = displayMetrics.heightPixels;
            if (i5 <= i6 || !z) {
                AppStatusBarManager appStatusBarManager = this.f5478m;
                if (appStatusBarManager != null && !appStatusBarManager.isFullScreenOrImmersive()) {
                    i6 -= this.f5471f;
                }
                i4 = i6;
                boolean z2 = PdrUtil.isNavigationBarExist(this.f5466a) && !this.f5481p;
                int navigationBarHeight = PdrUtil.getNavigationBarHeight(this.f5466a);
                if (this.f5466a.getResources().getConfiguration().orientation == 1) {
                    if (z2) {
                        i4 -= navigationBarHeight;
                    }
                } else if (z2) {
                    i3 = i5 - navigationBarHeight;
                }
                i3 = i5;
            }
        }
        this.f5470e = i4;
        if (i == 2) {
            if (this.f5482q) {
                View viewFindViewById = this.f5466a.findViewById(R.id.content);
                this.f5469d = viewFindViewById.getMeasuredWidth();
                this.f5473h = viewFindViewById.getMeasuredHeight();
            } else {
                this.f5469d = i3;
                this.f5473h = i4;
            }
        } else if (i == 1) {
            this.f5469d = i3;
            if (zIsAllScreenDevice) {
                this.f5473h = i4;
            } else {
                this.f5473h = i4 - (this.f5478m.isFullScreenOrImmersive() ? 0 : this.f5471f);
            }
        } else {
            IWebAppRootView iWebAppRootView = this.f5467b;
            if (iWebAppRootView != null) {
                this.f5469d = iWebAppRootView.obtainMainView().getWidth();
                this.f5473h = this.f5467b.obtainMainView().getHeight();
            } else {
                this.f5469d = i3;
                this.f5473h = i4;
            }
        }
        int i7 = this.f5470e;
        int i8 = this.f5473h;
        if (i7 < i8) {
            this.f5470e = i8;
        }
        this.f5477l.onScreenChanged(this.f5469d, i8);
    }

    @Override // io.dcloud.common.DHInterface.IAppInfo
    public void setRequestedOrientation(int i) {
        this.f5466a.setRequestedOrientation(i);
    }
}
