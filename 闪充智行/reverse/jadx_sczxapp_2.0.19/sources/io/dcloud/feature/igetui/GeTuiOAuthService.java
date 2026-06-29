package io.dcloud.feature.igetui;

import android.app.Activity;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.text.TextUtils;
import android.view.WindowManager;
import androidx.localbroadcastmanager.content.LocalBroadcastManager;
import com.g.gysdk.GYManager;
import com.g.gysdk.GYResponse;
import com.g.gysdk.GyCallBack;
import com.google.android.gms.common.Scopes;
import com.taobao.weex.common.Constants;
import com.taobao.weex.ui.component.WXBasicComponentType;
import io.dcloud.application.DCLoudApplicationImpl;
import io.dcloud.common.DHInterface.IApp;
import io.dcloud.common.DHInterface.IWebview;
import io.dcloud.common.adapter.ui.AdaUniWebView;
import io.dcloud.common.adapter.util.AndroidResources;
import io.dcloud.common.adapter.util.Logger;
import io.dcloud.common.constant.AbsoluteConst;
import io.dcloud.common.constant.DOMException;
import io.dcloud.common.util.Deprecated_JSUtil;
import io.dcloud.common.util.JSUtil;
import io.dcloud.common.util.RuningAcitvityUtil;
import io.dcloud.feature.igetui.PermissionHelper;
import io.dcloud.feature.oauth.BaseOAuthService;
import io.dcloud.feature.oauth.univerify.R;
import java.lang.ref.WeakReference;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes2.dex */
public class GeTuiOAuthService extends BaseOAuthService {
    public int HBuilderLauncherFlag = 1;
    String appId;
    private Context mContext;
    private Intent mIntent;
    private BroadcastReceiver mReceiver;

    @Override // io.dcloud.common.DHInterface.BaseFeature.BaseModule
    public void init(Context context) {
        super.init(context);
        this.mContext = context;
        this.id = "univerify";
        this.description = DCLoudApplicationImpl.self().getContext().getString(R.string.dcloud_feature_oauth_univerify_plugin_description);
        this.nativeClient = true;
        initSDK();
        PermissionHelper.getInstance().updatePermissionInfo(this.appId);
    }

    private void initSDK() {
        if ("io.dcloud.HBuilder".equals(this.mContext.getPackageName())) {
            this.HBuilderLauncherFlag = 1;
        } else {
            this.HBuilderLauncherFlag = 0;
        }
        String metaValue = AndroidResources.getMetaValue("GY_APP_ID");
        this.appId = metaValue;
        if (metaValue == null) {
            this.appId = "";
        }
        GYManager.getInstance().setDebug(false);
        GYManager.getInstance().setChannel("HBuilder");
        GYManager.getInstance().init(this.mContext.getApplicationContext(), new GyCallBack() { // from class: io.dcloud.feature.igetui.GeTuiOAuthService.1
            @Override // com.g.gysdk.GyCallBack
            public void onSuccess(GYResponse gYResponse) {
                Logger.d(Constants.LOG_TAG, "init success -> " + gYResponse);
            }

            @Override // com.g.gysdk.GyCallBack
            public void onFailed(GYResponse gYResponse) {
                Logger.e(Constants.LOG_TAG, "init failure -> " + gYResponse);
            }
        });
    }

    @Override // io.dcloud.feature.oauth.BaseOAuthService
    public void initAuthOptions(JSONObject jSONObject) {
        JSONArray jSONArrayOptJSONArray;
        try {
            Intent intent = new Intent();
            this.mIntent = intent;
            JSONObject jSONObjectOptJSONObject = jSONObject.optJSONObject("univerifyStyle");
            boolean z = false;
            if (jSONObjectOptJSONObject != null) {
                boolean zOptBoolean = jSONObjectOptJSONObject.optBoolean(Constants.KEY_FULLSCREEN);
                jSONObjectOptJSONObject.put(Constants.Name.BACKGROUND_IMAGE, getRealPath(jSONObjectOptJSONObject.optString(Constants.Name.BACKGROUND_IMAGE)));
                JSONObject jSONObjectOptJSONObject2 = jSONObjectOptJSONObject.optJSONObject(AbsoluteConst.JSON_KEY_ICON);
                if (jSONObjectOptJSONObject2 != null) {
                    jSONObjectOptJSONObject2.put(AbsoluteConst.XML_PATH, getRealPath(jSONObjectOptJSONObject2.optString(AbsoluteConst.XML_PATH)));
                }
                JSONObject jSONObjectOptJSONObject3 = jSONObjectOptJSONObject.optJSONObject("closeIcon");
                if (jSONObjectOptJSONObject3 != null) {
                    jSONObjectOptJSONObject3.put(AbsoluteConst.XML_PATH, getRealPath(jSONObjectOptJSONObject3.optString(AbsoluteConst.XML_PATH)));
                }
                JSONObject jSONObjectOptJSONObject4 = jSONObjectOptJSONObject.optJSONObject("privacyTerms");
                if (jSONObjectOptJSONObject4 != null) {
                    jSONObjectOptJSONObject4.put("uncheckedImage", getRealPath(jSONObjectOptJSONObject4.optString("uncheckedImage")));
                    jSONObjectOptJSONObject4.put("checkedImage", getRealPath(jSONObjectOptJSONObject4.optString("checkedImage")));
                }
                JSONObject jSONObjectOptJSONObject5 = jSONObjectOptJSONObject.optJSONObject("buttons");
                if (jSONObjectOptJSONObject5 != null && (jSONArrayOptJSONArray = jSONObjectOptJSONObject5.optJSONArray(WXBasicComponentType.LIST)) != null) {
                    for (int i = 0; i < jSONArrayOptJSONArray.length(); i++) {
                        JSONObject jSONObjectOptJSONObject6 = jSONArrayOptJSONArray.optJSONObject(i);
                        if (jSONObjectOptJSONObject6 != null) {
                            jSONObjectOptJSONObject6.put("iconPath", getRealPath(jSONObjectOptJSONObject6.optString("iconPath")));
                        }
                    }
                }
                intent.putExtra(Constants.KEY_UNI_VERIFY_STYLE, jSONObjectOptJSONObject.toString());
                z = zOptBoolean;
            }
            if (isHorizontalScreen(this.mContext)) {
                z = true;
            }
            intent.putExtra(Constants.KEY_FULLSCREEN, z);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    private boolean isHorizontalScreen(Context context) {
        int rotation = ((WindowManager) context.getSystemService("window")).getDefaultDisplay().getRotation();
        return rotation == 1 || rotation == 3;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void doPreLoginAction(PermissionHelper.PermissionCheckResult permissionCheckResult) {
        if (permissionCheckResult.threadCheckResult) {
            if (GYManager.getInstance().isPreLoginResultValid()) {
                onPreLoginFinished(makeResultJson(), true);
                return;
            } else {
                GYManager.getInstance().ePreLogin(5000, new GyCallBack() { // from class: io.dcloud.feature.igetui.GeTuiOAuthService.2
                    @Override // com.g.gysdk.GyCallBack
                    public void onSuccess(GYResponse gYResponse) {
                        Logger.d(Constants.LOG_TAG, "pre login success -> " + gYResponse);
                        GeTuiOAuthService.this.onPreLoginFinished(GeTuiOAuthService.this.makeResultJson(), true);
                    }

                    @Override // com.g.gysdk.GyCallBack
                    public void onFailed(GYResponse gYResponse) {
                        Logger.e(Constants.LOG_TAG, "pre login failure -> " + gYResponse);
                        GeTuiOAuthService.this.onPreLoginFinished(new CodeResult(GeTuiOAuthService.this.appId, gYResponse).obtainErrorJSONObject(GeTuiOAuthService.this), false);
                    }
                });
                return;
            }
        }
        onPreLoginFinished(getErrorJsonbject(permissionCheckResult.threadPermissionCode, permissionCheckResult.threadPermissionDesc), false);
    }

    @Override // io.dcloud.feature.oauth.BaseOAuthService
    public void preLogin(IWebview iWebview, JSONArray jSONArray) {
        super.preLogin(iWebview, jSONArray);
        if (TextUtils.isEmpty(this.appId)) {
            onPreLoginFinished(getErrorJsonbject(-7, DOMException.MSG_BUSINESS_PARAMETER_HAS_NOT), false);
            return;
        }
        PermissionHelper.getInstance().updatePermissionInfo(this.appId);
        PermissionHelper.getInstance().doPermissionCheck(new PermissionHelper.IPermissionCheckCallback() { // from class: io.dcloud.feature.igetui.GeTuiOAuthService.3
            @Override // io.dcloud.feature.igetui.PermissionHelper.IPermissionCheckCallback
            public void onDone(PermissionHelper.PermissionCheckResult permissionCheckResult) {
                GeTuiOAuthService.this.doPreLoginAction(permissionCheckResult);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void doELoginAction(PermissionHelper.PermissionCheckResult permissionCheckResult) {
        if (permissionCheckResult.threadCheckResult) {
            if (GYManager.getInstance().isPreLoginResultValid()) {
                startUniVerifyActivity();
                return;
            } else {
                GYManager.getInstance().ePreLogin(5000, new GyCallBack() { // from class: io.dcloud.feature.igetui.GeTuiOAuthService.4
                    @Override // com.g.gysdk.GyCallBack
                    public void onSuccess(GYResponse gYResponse) {
                        Logger.d(Constants.LOG_TAG, "pre login success -> " + gYResponse);
                        GeTuiOAuthService.this.startUniVerifyActivity();
                    }

                    @Override // com.g.gysdk.GyCallBack
                    public void onFailed(GYResponse gYResponse) {
                        Logger.e(Constants.LOG_TAG, "pre login failure -> " + gYResponse);
                        GeTuiOAuthService.this.onLoginFinished(new CodeResult(GeTuiOAuthService.this.appId, gYResponse).obtainErrorJSONObject(GeTuiOAuthService.this), false);
                    }
                });
                return;
            }
        }
        onLoginFinished(getErrorJsonbject(permissionCheckResult.threadPermissionCode, permissionCheckResult.threadPermissionDesc), false);
    }

    @Override // io.dcloud.feature.oauth.BaseOAuthService
    protected void onLoginFinished(JSONObject jSONObject, boolean z) {
        JSUtil.execCallback(this.mLoginWebViewImpl, this.mLoginCallbackId, jSONObject, z ? JSUtil.OK : JSUtil.ERROR, false);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Removed duplicated region for block: B:23:0x00a6  */
    /* JADX WARN: Removed duplicated region for block: B:39:0x00f4  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public void onLoginSuccess(com.g.gysdk.GYResponse r12) {
        /*
            Method dump skipped, instruction units count: 268
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: io.dcloud.feature.igetui.GeTuiOAuthService.onLoginSuccess(com.g.gysdk.GYResponse):void");
    }

    @Override // io.dcloud.feature.oauth.BaseOAuthService
    public void closeAuthView(IWebview iWebview, JSONArray jSONArray) {
        Activity activity;
        if (this.mLoginWebViewImpl == null || (activity = this.mLoginWebViewImpl.getActivity()) == null) {
            return;
        }
        Activity topRuningActivity = RuningAcitvityUtil.getTopRuningActivity(activity);
        if (topRuningActivity instanceof UniVerifyActivity) {
            topRuningActivity.finish();
        }
    }

    @Override // io.dcloud.feature.oauth.BaseOAuthService
    public boolean getCheckBoxState() {
        Activity activity;
        if (this.mLoginWebViewImpl == null || (activity = this.mLoginWebViewImpl.getActivity()) == null) {
            return false;
        }
        Activity topRuningActivity = RuningAcitvityUtil.getTopRuningActivity(activity);
        if (topRuningActivity instanceof UniVerifyActivity) {
            return ((UniVerifyActivity) topRuningActivity).getPrivacyTermsCheckState();
        }
        return false;
    }

    @Override // io.dcloud.feature.oauth.BaseOAuthService
    public void login(IWebview iWebview, JSONArray jSONArray) {
        super.login(iWebview, jSONArray);
        if (this.mLoginWebViewImpl == null) {
            return;
        }
        if (TextUtils.isEmpty(this.appId)) {
            onLoginFinished(getErrorJsonbject(-7, DOMException.MSG_BUSINESS_PARAMETER_HAS_NOT), false);
            return;
        }
        PermissionHelper.getInstance().updatePermissionInfo(this.appId);
        PermissionHelper.getInstance().doPermissionCheck(new PermissionHelper.IPermissionCheckCallback() { // from class: io.dcloud.feature.igetui.GeTuiOAuthService.5
            @Override // io.dcloud.feature.igetui.PermissionHelper.IPermissionCheckCallback
            public void onDone(PermissionHelper.PermissionCheckResult permissionCheckResult) {
                GeTuiOAuthService.this.doELoginAction(permissionCheckResult);
            }
        });
    }

    private static class ELoginResult {
        long expiredTime;
        public String localAppId;
        String openId;
        String token;

        private ELoginResult() {
        }

        public JSONObject getAuthJSON() {
            JSONObject jSONObject = new JSONObject();
            try {
                jSONObject.put(Scopes.OPEN_ID, this.openId);
                jSONObject.put("access_token", this.token);
                return jSONObject;
            } catch (JSONException e) {
                e.printStackTrace();
                return jSONObject;
            }
        }
    }

    private String getRealPath(String str) {
        IApp iAppObtainApp;
        if (TextUtils.isEmpty(str) || this.mLoginWebViewImpl == null || (iAppObtainApp = this.mLoginWebViewImpl.obtainApp()) == null) {
            return "";
        }
        return iAppObtainApp.convert2AbsFullPath(!(this.mLoginWebViewImpl instanceof AdaUniWebView) ? this.mLoginWebViewImpl.obtainFullUrl() : null, str);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void startUniVerifyActivity() {
        Intent intent = this.mIntent;
        Activity activity = this.mLoginWebViewImpl.getActivity();
        intent.setClass(activity, UniVerifyActivity.class);
        activity.startActivity(intent);
        registerUniVerifyReceiver(this.mContext);
    }

    private void registerUniVerifyReceiver(Context context) {
        IntentFilter intentFilter = new IntentFilter();
        intentFilter.addAction("3rd_party_login_click");
        intentFilter.addAction(Constants.ACTION_LOGIN_RESULT);
        intentFilter.addAction(Constants.ACTION_USER_CANCELLED);
        intentFilter.addAction(Constants.ACTION_OTHER_LOGIN_CLICK);
        intentFilter.addAction(Constants.ACTION_LOGIN_PAGE_CLOSED);
        this.mReceiver = new UniVerifyReceiver(this.mLoginWebViewImpl, this);
        LocalBroadcastManager.getInstance(context).registerReceiver(this.mReceiver, intentFilter);
    }

    private static class UniVerifyReceiver extends BroadcastReceiver {
        private final WeakReference<GeTuiOAuthService> mServiceWeakRef;
        private final WeakReference<IWebview> mWebViewWeakRef;

        public UniVerifyReceiver(IWebview iWebview, GeTuiOAuthService geTuiOAuthService) {
            this.mWebViewWeakRef = new WeakReference<>(iWebview);
            this.mServiceWeakRef = new WeakReference<>(geTuiOAuthService);
        }

        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            IWebview iWebview;
            GeTuiOAuthService geTuiOAuthService;
            if (intent == null || intent.getAction() == null) {
                return;
            }
            String action = intent.getAction();
            iWebview = this.mWebViewWeakRef.get();
            geTuiOAuthService = this.mServiceWeakRef.get();
            action.hashCode();
            switch (action) {
                case "login_page_closed":
                    LocalBroadcastManager.getInstance(geTuiOAuthService.mContext).unregisterReceiver(geTuiOAuthService.mReceiver);
                    geTuiOAuthService.mLoginWebViewImpl = null;
                    geTuiOAuthService.mLoginCallbackId = null;
                    break;
                case "login_result":
                    GYResponse gYResponse = (GYResponse) intent.getSerializableExtra(Constants.KEY_GY_RESPONSE);
                    if (gYResponse.isSuccess()) {
                        geTuiOAuthService.onLoginSuccess(gYResponse);
                        break;
                    } else {
                        geTuiOAuthService.onLoginFinished(new CodeResult(geTuiOAuthService.appId, gYResponse).obtainErrorJSONObject(geTuiOAuthService), false);
                        break;
                    }
                    break;
                case "3rd_party_login_click":
                    Deprecated_JSUtil.execCallback(iWebview, intent.getStringExtra("3rd_party_login_click"), "", JSUtil.OK, false, true);
                    break;
                case "other_login_click":
                    geTuiOAuthService.onLoginFinished(new CodeResult(30002, DCLoudApplicationImpl.self().getContext().getString(R.string.dcloud_feature_oauth_univerify_error_msg_by_other_login)).obtainErrorJSONObject(geTuiOAuthService), false);
                    break;
                case "user_cancelled":
                    geTuiOAuthService.onLoginFinished(new CodeResult(30003, DCLoudApplicationImpl.self().getContext().getString(R.string.dcloud_feature_oauth_univerify_error_msg_by_user_close)).obtainErrorJSONObject(geTuiOAuthService), false);
                    break;
            }
        }
    }
}
