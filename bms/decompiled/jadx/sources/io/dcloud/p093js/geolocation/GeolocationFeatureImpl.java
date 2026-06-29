package io.dcloud.p093js.geolocation;

import android.text.TextUtils;
import io.dcloud.common.DHInterface.AbsMgr;
import io.dcloud.common.DHInterface.FeatureMessageDispatcher;
import io.dcloud.common.DHInterface.IApp;
import io.dcloud.common.DHInterface.IFeature;
import io.dcloud.common.DHInterface.IWebview;
import io.dcloud.common.adapter.util.PermissionUtil;
import io.dcloud.common.constant.DOMException;
import io.dcloud.common.util.AppRuntime;
import io.dcloud.common.util.Deprecated_JSUtil;
import io.dcloud.common.util.JSUtil;

/* JADX INFO: loaded from: classes2.dex */
public class GeolocationFeatureImpl implements IFeature {

    /* JADX INFO: renamed from: a */
    private C2560a f6819a;

    /* JADX INFO: renamed from: b */
    private boolean f6820b = false;

    /* JADX INFO: renamed from: io.dcloud.js.geolocation.GeolocationFeatureImpl$a */
    class C2559a extends PermissionUtil.StreamPermissionRequest {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ IWebview f6821a;

        /* JADX INFO: renamed from: b */
        final /* synthetic */ String f6822b;

        /* JADX INFO: renamed from: c */
        final /* synthetic */ String[] f6823c;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C2559a(IApp iApp, IWebview iWebview, String str, String[] strArr) {
            super(iApp);
            this.f6821a = iWebview;
            this.f6822b = str;
            this.f6823c = strArr;
        }

        @Override // io.dcloud.common.adapter.util.PermissionUtil.Request
        public void onDenied(String str) {
            Deprecated_JSUtil.execCallback(this.f6821a, this.f6823c[0], DOMException.toJSON(22, DOMException.MSG_GEOLOCATION_PERMISSION_ERROR), JSUtil.ERROR, true, false);
        }

        @Override // io.dcloud.common.adapter.util.PermissionUtil.Request
        public void onGranted(String str) {
            if (GeolocationFeatureImpl.this.f6820b) {
                return;
            }
            GeolocationFeatureImpl.this.f6820b = true;
            GeolocationFeatureImpl.this.f6819a.m7180a(this.f6821a, this.f6822b, this.f6823c);
        }
    }

    @Override // io.dcloud.common.DHInterface.IFeature
    public void dispose(String str) {
        if (TextUtils.isEmpty(str)) {
            this.f6819a.m7181a();
        }
    }

    @Override // io.dcloud.common.DHInterface.IFeature
    public String execute(IWebview iWebview, String str, String[] strArr) {
        if (FeatureMessageDispatcher.contains("record_address")) {
            this.f6819a.m7180a(iWebview, str, strArr);
            return null;
        }
        AppRuntime.checkPrivacyComplianceAndPrompt(iWebview.getContext(), "Geolocation-" + str);
        this.f6820b = false;
        PermissionUtil.usePermission(iWebview.getActivity(), IFeature.F_GEOLOCATION, PermissionUtil.PMS_LOCATION, 2, new C2559a(iWebview.obtainApp(), iWebview, str, strArr));
        return null;
    }

    @Override // io.dcloud.common.DHInterface.IFeature
    public void init(AbsMgr absMgr, String str) {
        this.f6819a = new C2560a(absMgr);
    }
}
