package io.dcloud.p036e.p041e;

import android.webkit.URLUtil;
import com.taobao.weex.p024ui.module.WXModalUIModule;
import io.dcloud.common.DHInterface.IApp;
import io.dcloud.common.DHInterface.ICallBack;
import io.dcloud.common.DHInterface.IPdrModule;
import io.dcloud.common.adapter.p028io.DHFile;
import io.dcloud.common.adapter.util.C1955SP;
import io.dcloud.common.adapter.util.Logger;
import io.dcloud.common.util.BaseInfo;
import io.dcloud.common.util.NetTool;
import io.dcloud.p036e.p038c.p039h.C2071c;
import org.json.JSONObject;

/* JADX INFO: renamed from: io.dcloud.e.e.a */
/* JADX INFO: loaded from: classes2.dex */
public class C2076a implements IPdrModule {

    /* JADX INFO: renamed from: a */
    String f5558a = "CommitModule";

    /* JADX INFO: renamed from: io.dcloud.e.e.a$a */
    class a implements ICallBack {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ String f5559a;

        a(String str) {
            this.f5559a = str;
        }

        @Override // io.dcloud.common.DHInterface.ICallBack
        public Object onCallBack(int i, Object obj) {
            Object[] objArr = (Object[]) obj;
            C2076a.this.m5811a((IApp) objArr[0], this.f5559a, (byte[]) objArr[2]);
            return null;
        }
    }

    @Override // io.dcloud.common.DHInterface.IPdrModule
    public String execute(String str, Object obj) {
        str.hashCode();
        if (!str.equals("start_up") || !(obj instanceof Object[])) {
            return null;
        }
        Object[] objArr = (Object[]) obj;
        m5810a((IApp) objArr[0], (String) objArr[1], (String) objArr[2]);
        return null;
    }

    @Override // io.dcloud.common.DHInterface.IPdrModule
    public void onDestroy() {
    }

    /* JADX INFO: renamed from: a */
    private void m5810a(IApp iApp, String str, String str2) {
        C2071c.m5788a(iApp, str, 0, str2, new a(str));
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: a */
    public void m5811a(IApp iApp, String str, byte[] bArr) {
        if (bArr != null) {
            try {
                JSONObject jSONObject = new JSONObject(new String(bArr));
                if (!jSONObject.isNull("ret") && jSONObject.optInt("ret") == 0 && WXModalUIModule.f4664OK.equals(jSONObject.opt("desc")) && !jSONObject.isNull("did")) {
                    C1955SP.setBundleData(C1955SP.getOrCreateBundle(iApp.getActivity(), "pdr"), C1955SP.STARTUP_DEVICE_ID, jSONObject.optString("did"));
                }
                if (!BaseInfo.ISDEBUG && !jSONObject.isNull("ret") && jSONObject.optInt("ret") == 0 && WXModalUIModule.f4664OK.equals(jSONObject.opt("desc")) && jSONObject.has("urd")) {
                    String strOptString = jSONObject.optString("urd");
                    if (URLUtil.isNetworkUrl(strOptString)) {
                        DHFile.writeFile(NetTool.httpGet(strOptString, false), 0, BaseInfo.sURDFilePath);
                    }
                }
            } catch (Exception e) {
                Logger.m5253p(this.f5558a, e.getMessage());
            }
        }
    }
}
