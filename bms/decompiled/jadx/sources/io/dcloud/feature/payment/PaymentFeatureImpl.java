package io.dcloud.feature.payment;

import android.app.Application;
import android.content.Context;
import io.dcloud.application.DCloudApplication;
import io.dcloud.common.DHInterface.AbsMgr;
import io.dcloud.common.DHInterface.IFeature;
import io.dcloud.common.DHInterface.IMgr;
import io.dcloud.common.DHInterface.IWebview;
import io.dcloud.common.constant.DOMException;
import io.dcloud.common.util.AppRuntime;
import io.dcloud.common.util.Deprecated_JSUtil;
import io.dcloud.common.util.JSUtil;
import io.dcloud.common.util.StringUtil;
import io.dcloud.feature.uniapp.adapter.AbsURIAdapter;
import java.util.ArrayList;
import java.util.HashMap;
import org.json.JSONArray;

/* JADX INFO: loaded from: classes2.dex */
public class PaymentFeatureImpl implements IFeature {

    /* JADX INFO: renamed from: a */
    String f5838a;

    /* JADX INFO: renamed from: b */
    AbsMgr f5839b;

    /* JADX INFO: renamed from: c */
    Context f5840c;

    /* JADX INFO: renamed from: d */
    ArrayList<AbsPaymentChannel> f5841d = null;

    /* JADX INFO: renamed from: a */
    private void m6130a(IWebview iWebview) {
        HashMap map = (HashMap) this.f5839b.processEvent(IMgr.MgrType.FeatureMgr, 4, this.f5838a);
        if (map == null || map.isEmpty()) {
            return;
        }
        for (String str : map.keySet()) {
            try {
                Object objNewInstance = Class.forName((String) map.get(str)).newInstance();
                if (objNewInstance instanceof AbsPaymentChannel) {
                    AbsPaymentChannel absPaymentChannel = (AbsPaymentChannel) objNewInstance;
                    absPaymentChannel.init(this.f5840c);
                    absPaymentChannel.name = str;
                    absPaymentChannel.featureName = this.f5838a;
                    if (absPaymentChannel.f5836id == null) {
                        absPaymentChannel.f5836id = str;
                    }
                    this.f5841d.add(absPaymentChannel);
                }
            } catch (ClassNotFoundException e) {
                e.printStackTrace();
            } catch (IllegalAccessException e2) {
                e2.printStackTrace();
            } catch (InstantiationException e3) {
                e3.printStackTrace();
            }
        }
    }

    @Override // io.dcloud.common.DHInterface.IFeature
    public void dispose(String str) {
    }

    @Override // io.dcloud.common.DHInterface.IFeature
    public String execute(IWebview iWebview, String str, String[] strArr) {
        AbsPaymentChannel absPaymentChannelM6128a;
        AppRuntime.checkPrivacyComplianceAndPrompt(iWebview.getContext(), "Payment-getUserInfo");
        if ("getChannels".equals(str)) {
            if (this.f5841d.isEmpty()) {
                m6130a(iWebview);
            }
            JSUtil.execCallback(iWebview, strArr[0], m6129a(), JSUtil.f5263OK, false);
            return null;
        }
        if (AbsURIAdapter.REQUEST.equals(str)) {
            AbsPaymentChannel absPaymentChannelM6128a2 = m6128a(strArr[0]);
            String str2 = strArr[1];
            String str3 = strArr[2];
            if (absPaymentChannelM6128a2 == null) {
                Deprecated_JSUtil.execCallback(iWebview, str3, StringUtil.format(DOMException.JSON_ERROR_INFO, Integer.valueOf(IPaymentListener.CODE_UNKNOWN), "not found channel"), JSUtil.ERROR, true, false);
                return null;
            }
            if (absPaymentChannelM6128a2.f5836id.equalsIgnoreCase("wxpay")) {
                Application application = iWebview.getActivity().getApplication();
                if (application instanceof DCloudApplication) {
                    ((DCloudApplication) application).stopB2FOnce();
                }
            }
            absPaymentChannelM6128a2.updateWebview(iWebview);
            absPaymentChannelM6128a2.m6127a(str2, str3);
            return null;
        }
        if ("installService".equals(str)) {
            AbsPaymentChannel absPaymentChannelM6128a3 = m6128a(strArr[0]);
            if (absPaymentChannelM6128a3 == null) {
                return null;
            }
            absPaymentChannelM6128a3.updateWebview(iWebview);
            absPaymentChannelM6128a3.installService();
            return null;
        }
        if (!"isReadyToPay".equals(str) || (absPaymentChannelM6128a = m6128a(strArr[0])) == null) {
            return null;
        }
        absPaymentChannelM6128a.updateWebview(iWebview);
        absPaymentChannelM6128a.isReadyToPay(strArr[1], strArr[2]);
        return null;
    }

    @Override // io.dcloud.common.DHInterface.IFeature
    public void init(AbsMgr absMgr, String str) {
        this.f5838a = str;
        this.f5839b = absMgr;
        this.f5840c = absMgr.getContext();
        this.f5841d = new ArrayList<>(2);
    }

    /* JADX INFO: renamed from: a */
    private JSONArray m6129a() {
        JSONArray jSONArray = new JSONArray();
        int size = this.f5841d.size();
        for (int i = 0; i < size; i++) {
            jSONArray.put(this.f5841d.get(i).toJSONObject());
        }
        return jSONArray;
    }

    /* JADX INFO: renamed from: a */
    private AbsPaymentChannel m6128a(String str) {
        for (AbsPaymentChannel absPaymentChannel : this.f5841d) {
            if (absPaymentChannel.f5836id.equals(str)) {
                return absPaymentChannel;
            }
        }
        return null;
    }
}
