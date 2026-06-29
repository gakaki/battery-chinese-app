package com.amap.api.col.p1093sl;

import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import android.os.RemoteException;
import com.autonavi.base.amap.api.mapcore.IAMapDelegate;
import com.autonavi.base.amap.api.mapcore.IUiSettingsDelegate;

/* JADX INFO: renamed from: com.amap.api.col.3sl.ah */
/* JADX INFO: compiled from: UiSettingsDelegateImp.java */
/* JADX INFO: loaded from: classes.dex */
final class C0500ah implements IUiSettingsDelegate {

    /* JADX INFO: renamed from: b */
    private IAMapDelegate f203b;

    /* JADX INFO: renamed from: c */
    private boolean f204c = true;

    /* JADX INFO: renamed from: d */
    private boolean f205d = true;

    /* JADX INFO: renamed from: e */
    private boolean f206e = true;

    /* JADX INFO: renamed from: f */
    private boolean f207f = false;

    /* JADX INFO: renamed from: g */
    private boolean f208g = true;

    /* JADX INFO: renamed from: h */
    private boolean f209h = true;

    /* JADX INFO: renamed from: i */
    private boolean f210i = true;

    /* JADX INFO: renamed from: j */
    private boolean f211j = false;

    /* JADX INFO: renamed from: k */
    private boolean f212k = true;

    /* JADX INFO: renamed from: l */
    private int f213l = 0;

    /* JADX INFO: renamed from: m */
    private int f214m = 1;

    /* JADX INFO: renamed from: n */
    private boolean f215n = true;

    /* JADX INFO: renamed from: o */
    private boolean f216o = false;

    /* JADX INFO: renamed from: p */
    private boolean f217p = false;

    /* JADX INFO: renamed from: a */
    final Handler f202a = new Handler(Looper.getMainLooper()) { // from class: com.amap.api.col.3sl.ah.1
        @Override // android.os.Handler
        public final void handleMessage(Message message) {
            if (message == null || C0500ah.this.f203b == null) {
                return;
            }
            try {
                switch (message.what) {
                    case 0:
                        C0500ah.this.f203b.showZoomControlsEnabled(C0500ah.this.f209h);
                        break;
                    case 1:
                        C0500ah.this.f203b.showScaleEnabled(C0500ah.this.f211j);
                        break;
                    case 2:
                        C0500ah.this.f203b.showCompassEnabled(C0500ah.this.f210i);
                        break;
                    case 3:
                        C0500ah.this.f203b.showMyLocationButtonEnabled(C0500ah.this.f207f);
                        break;
                    case 4:
                        C0500ah.this.f203b.showIndoorSwitchControlsEnabled(C0500ah.this.f215n);
                        break;
                    case 5:
                        C0500ah.this.f203b.showLogoEnabled(C0500ah.this.f212k);
                        break;
                    case 6:
                        C0500ah.this.f203b.refreshLogo();
                        break;
                }
            } catch (Throwable th) {
                C0759jx.m2895c(th, "UiSettingsDelegateImp", "handleMessage");
            }
        }
    };

    @Override // com.autonavi.amap.mapcore.interfaces.IUiSettings
    public final int getLogoPosition() throws RemoteException {
        return this.f213l;
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IUiSettings
    public final int getZoomPosition() throws RemoteException {
        return this.f214m;
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IUiSettings
    public final boolean isCompassEnabled() throws RemoteException {
        return this.f210i;
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IUiSettings
    public final boolean isGestureScaleByMapCenter() throws RemoteException {
        return this.f217p;
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IUiSettings
    public final boolean isIndoorSwitchEnabled() throws RemoteException {
        return this.f215n;
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IUiSettings
    public final boolean isLogoEnable() {
        return this.f212k;
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IUiSettings
    public final boolean isMyLocationButtonEnabled() throws RemoteException {
        return this.f207f;
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IUiSettings
    public final boolean isRotateGesturesEnabled() throws RemoteException {
        return this.f204c;
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IUiSettings
    public final boolean isScaleControlsEnabled() throws RemoteException {
        return this.f211j;
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IUiSettings
    public final boolean isScrollGesturesEnabled() throws RemoteException {
        return this.f205d;
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IUiSettings
    public final boolean isTiltGesturesEnabled() throws RemoteException {
        return this.f206e;
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IUiSettings
    public final boolean isZoomControlsEnabled() throws RemoteException {
        return this.f209h;
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IUiSettings
    public final boolean isZoomGesturesEnabled() throws RemoteException {
        return this.f208g;
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IUiSettings
    public final boolean isZoomInByScreenCenter() {
        return this.f216o;
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IUiSettings
    public final void setGestureScaleByMapCenter(boolean z) throws RemoteException {
        this.f217p = z;
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IUiSettings
    public final void setRotateGesturesEnabled(boolean z) throws RemoteException {
        this.f204c = z;
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IUiSettings
    public final void setScrollGesturesEnabled(boolean z) throws RemoteException {
        this.f205d = z;
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IUiSettings
    public final void setTiltGesturesEnabled(boolean z) throws RemoteException {
        this.f206e = z;
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IUiSettings
    public final void setZoomGesturesEnabled(boolean z) throws RemoteException {
        this.f208g = z;
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IUiSettings
    public final void setZoomInByScreenCenter(boolean z) {
        this.f216o = z;
    }

    C0500ah(IAMapDelegate iAMapDelegate) {
        this.f203b = iAMapDelegate;
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IUiSettings
    public final void setIndoorSwitchEnabled(boolean z) throws RemoteException {
        this.f215n = z;
        this.f202a.obtainMessage(4).sendToTarget();
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IUiSettings
    public final void setScaleControlsEnabled(boolean z) throws RemoteException {
        this.f211j = z;
        this.f202a.obtainMessage(1).sendToTarget();
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IUiSettings
    public final void setZoomControlsEnabled(boolean z) throws RemoteException {
        this.f209h = z;
        this.f202a.obtainMessage(0).sendToTarget();
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IUiSettings
    public final void setCompassEnabled(boolean z) throws RemoteException {
        this.f210i = z;
        this.f202a.obtainMessage(2).sendToTarget();
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IUiSettings
    public final void setMyLocationButtonEnabled(boolean z) throws RemoteException {
        this.f207f = z;
        this.f202a.obtainMessage(3).sendToTarget();
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IUiSettings
    public final void setAllGesturesEnabled(boolean z) throws RemoteException {
        setRotateGesturesEnabled(z);
        setTiltGesturesEnabled(z);
        setZoomGesturesEnabled(z);
        setScrollGesturesEnabled(z);
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IUiSettings
    public final void setLogoPosition(int i) throws RemoteException {
        this.f213l = i;
        this.f203b.setLogoPosition(i);
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IUiSettings
    public final void setZoomPosition(int i) throws RemoteException {
        this.f214m = i;
        this.f203b.setZoomPosition(i);
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IUiSettings
    public final void setLogoBottomMargin(int i) {
        this.f203b.setLogoBottomMargin(i);
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IUiSettings
    public final void setLogoLeftMargin(int i) {
        this.f203b.setLogoLeftMargin(i);
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IUiSettings
    public final float getLogoMarginRate(int i) {
        return this.f203b.getLogoMarginRate(i);
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IUiSettings
    public final void setLogoMarginRate(int i, float f) {
        this.f203b.setLogoMarginRate(i, f);
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IUiSettings
    public final void setLogoEnable(boolean z) {
        this.f212k = z;
        this.f202a.obtainMessage(5).sendToTarget();
    }

    @Override // com.autonavi.amap.mapcore.interfaces.IUiSettings
    public final void requestRefreshLogo() {
        this.f202a.obtainMessage(6).sendToTarget();
    }
}
