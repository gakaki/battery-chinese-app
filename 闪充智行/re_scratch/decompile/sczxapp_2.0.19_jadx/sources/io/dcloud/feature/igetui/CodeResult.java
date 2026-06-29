package io.dcloud.feature.igetui;

import android.text.TextUtils;
import com.g.gysdk.GYResponse;
import com.taobao.weex.ui.component.WXImage;
import io.dcloud.application.DCLoudApplicationImpl;
import io.dcloud.common.constant.DOMException;
import io.dcloud.feature.oauth.univerify.R;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes2.dex */
public class CodeResult {
    public String appid;
    public String gyUid;
    private int statusCode;
    public String statusMessage;
    private String errCode = "";
    private String subMsg = "";
    private JSONObject metadata = new JSONObject();

    public CodeResult(String str, GYResponse gYResponse) {
        this.gyUid = gYResponse.getGyuid();
        this.appid = str;
        init(gYResponse.getCode(), gYResponse.getMsg());
    }

    public CodeResult(int i, String str) {
        init(i, str);
    }

    private void init(int i, String str) {
        doCustomErrorCode(i, str);
    }

    private void doCustomErrorCode(int i, String str) {
        JSONObject jSONObject;
        try {
            jSONObject = new JSONObject(str);
        } catch (JSONException e) {
            e.printStackTrace();
            jSONObject = null;
        }
        this.statusCode = i;
        if (jSONObject == null) {
            this.statusMessage = str;
            return;
        }
        this.errCode = jSONObject.optString("errorCode");
        switch (i) {
            case 30002:
                this.subMsg = DCLoudApplicationImpl.self().getContext().getResources().getString(R.string.dcloud_feature_oauth_univerify_error_msg_by_other_login);
                break;
            case 30003:
                this.subMsg = DCLoudApplicationImpl.self().getContext().getResources().getString(R.string.dcloud_feature_oauth_univerify_error_msg_by_user_close);
                break;
            case 30004:
                this.subMsg = DCLoudApplicationImpl.self().getContext().getResources().getString(R.string.dcloud_feature_oauth_univerify_error_msg_by_other_error);
                break;
            case 30005:
                this.subMsg = DCLoudApplicationImpl.self().getContext().getResources().getString(R.string.dcloud_feature_oauth_univerify_error_msg_by_prelogin_error);
                break;
            case 30006:
                this.subMsg = DCLoudApplicationImpl.self().getContext().getResources().getString(R.string.dcloud_feature_oauth_univerify_error_msg_by_onekeylogin_error);
                break;
        }
        try {
            this.metadata = jSONObject.optJSONObject("metadata");
        } catch (Exception unused) {
            this.metadata = new JSONObject();
        }
        if (TextUtils.isEmpty(this.subMsg)) {
            this.subMsg = jSONObject.optString(WXImage.ERRORDESC);
        }
        this.statusMessage = this.errCode + this.subMsg;
    }

    public JSONObject obtainErrorJSONObject(GeTuiOAuthService geTuiOAuthService) {
        JSONObject jSONObject = new JSONObject();
        if (TextUtils.isEmpty(geTuiOAuthService.appId)) {
            return geTuiOAuthService.getErrorJsonbject(-7, DOMException.MSG_BUSINESS_PARAMETER_HAS_NOT);
        }
        try {
            jSONObject.put("appid", this.appid);
            jSONObject.put("code", this.statusCode);
            jSONObject.put("message", this.statusMessage);
            jSONObject.put("metadata", this.metadata);
            jSONObject.put("uid", this.gyUid);
            return jSONObject;
        } catch (Exception unused) {
            return new JSONObject();
        }
    }
}
