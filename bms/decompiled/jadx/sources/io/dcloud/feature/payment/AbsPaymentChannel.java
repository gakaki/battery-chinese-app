package io.dcloud.feature.payment;

import android.content.Context;
import io.dcloud.common.DHInterface.IReflectAble;
import io.dcloud.common.DHInterface.IWebview;
import io.dcloud.common.constant.DOMException;
import io.dcloud.common.util.Deprecated_JSUtil;
import io.dcloud.common.util.JSUtil;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes2.dex */
public abstract class AbsPaymentChannel implements IReflectAble {

    /* JADX INFO: renamed from: a */
    private String f5835a;
    protected String description;
    protected String featureName;

    /* JADX INFO: renamed from: id */
    protected String f5836id;
    protected Context mContext;
    protected final IPaymentListener mListener = new C2248a();
    protected IWebview mWebview;
    protected String name;
    protected boolean serviceReady;

    /* JADX INFO: renamed from: io.dcloud.feature.payment.AbsPaymentChannel$a */
    class C2248a implements IPaymentListener {
        C2248a() {
        }

        @Override // io.dcloud.feature.payment.IPaymentListener
        public void onError(int i, String str) {
            String json = DOMException.toJSON(i, str);
            AbsPaymentChannel absPaymentChannel = AbsPaymentChannel.this;
            Deprecated_JSUtil.execCallback(absPaymentChannel.mWebview, absPaymentChannel.f5835a, json, JSUtil.ERROR, true, false);
        }

        @Override // io.dcloud.feature.payment.IPaymentListener
        public void onSuccess(PaymentResult paymentResult) {
            AbsPaymentChannel absPaymentChannel = AbsPaymentChannel.this;
            JSUtil.execCallback(absPaymentChannel.mWebview, absPaymentChannel.f5835a, paymentResult.toJSONObject(), JSUtil.f5263OK, false);
        }
    }

    public String getFullDescription() {
        return this.featureName + this.description;
    }

    public void init(Context context) {
        this.mContext = context;
    }

    protected abstract void installService();

    protected void isReadyToPay(String str, String str2) {
    }

    protected abstract void request(String str);

    public JSONObject toJSONObject() {
        JSONObject jSONObject = new JSONObject();
        try {
            jSONObject.put("id", this.f5836id);
            jSONObject.put("description", this.description);
            jSONObject.put("serviceReady", this.serviceReady);
        } catch (JSONException e) {
            e.printStackTrace();
        }
        return jSONObject;
    }

    public void updateWebview(IWebview iWebview) {
        this.mWebview = iWebview;
    }

    /* JADX INFO: renamed from: a */
    final void m6127a(String str, String str2) {
        this.f5835a = str2;
        request(str);
    }
}
