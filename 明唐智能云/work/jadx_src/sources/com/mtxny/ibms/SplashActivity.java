package com.mtxny.ibms;

import android.content.Intent;
import android.os.Bundle;
import android.text.TextUtils;
import android.widget.ImageView;
import butterknife.ButterKnife;
import com.google.gson.Gson;
import com.mtxny.ibms.base.BaseAct;
import com.mtxny.ibms.bean.BaseResponse;
import com.mtxny.ibms.constant.SPKeyGlobal;
import com.mtxny.ibms.constant.URLConstant;
import com.mtxny.ibms.image.ViewAdapter;
import com.mtxny.ibms.loading.LoadingDialog;
import com.mtxny.ibms.okhttp.CallBackUtil;
import com.mtxny.ibms.okhttp.OkhttpUtil;
import com.mtxny.ibms.util.CommonUtils;
import com.mtxny.ibms.util.GsonUtil;
import com.mtxny.ibms.util.LogUtil;
import com.mtxny.ibms.util.PreferenceUtil;
import com.mtxny.ibms.util.StatusBarUtil;
import com.mtxny.ibms.util.ToastUtil;
import java.util.HashMap;
import java.util.Map;
import okhttp3.Call;
import org.greenrobot.eventbus.EventBus;
import org.greenrobot.eventbus.Subscribe;
import org.greenrobot.eventbus.ThreadMode;

/* JADX INFO: loaded from: classes2.dex */
public class SplashActivity extends BaseAct {
    @Override // com.mtxny.ibms.base.BaseAct, android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setContentView(R.layout.act_splash);
        StatusBarUtil.immersive(this);
        ButterKnife.bind(this);
        addActivity(this);
        EventBus.getDefault().register(this);
        ViewAdapter.setImageResId((ImageView) findViewById(R.id.ivBg), ((double) (((float) CommonUtils.getScreenHeight(this)) / (((float) CommonUtils.getScreenWidth(this)) + 0.01f))) > 1.8d ? R.drawable.ic_splash_bg : R.drawable.ic_splash_bg2);
        if (CommonUtils.isLogined()) {
            getLoginType();
        } else {
            startActivity(new Intent(this, (Class<?>) Login_Activity.class));
            finish();
        }
    }

    @Override // android.app.Activity
    protected void onDestroy() {
        super.onDestroy();
        EventBus.getDefault().unregister(this);
    }

    @Subscribe(threadMode = ThreadMode.MAIN)
    public void onReceiveSynStatusEvent(BaseResponse baseResponse) {
        LogUtil.e("============", "统一处理-200 sid失效跳转登录");
        if (baseResponse == null || !TextUtils.equals(baseResponse.getCode(), "-200")) {
            return;
        }
        ToastUtil.showMsg(BaseApplication.instance.getContext().getString(R.string.logon_failure));
        CommonUtils.postPushUnbind();
        CommonUtils.logoutToLogin(this);
        EventBus.getDefault().unregister(this);
    }

    public void getLoginType() {
        HashMap map = new HashMap();
        map.putAll(CommonUtils.getCommonParams());
        map.put("token", CommonUtils.getToken(map));
        OkhttpUtil.okHttpPost(URLConstant.GET_LOGIN_TYPE, map, new CallBackUtil.CallBackString() { // from class: com.mtxny.ibms.SplashActivity.1
            @Override // com.mtxny.ibms.okhttp.CallBackUtil
            public void onFailure(Call call, Exception exc) {
            }

            @Override // com.mtxny.ibms.okhttp.CallBackUtil
            public void onResponse(String str) {
                LogUtil.e("logintest", "response=" + str);
                Map mapGsonToMaps = GsonUtil.GsonToMaps(str);
                if (((String) mapGsonToMaps.get("code")).equals("200")) {
                    String json = new Gson().toJson(mapGsonToMaps.get("data"));
                    LogUtil.e("logintest", "jsonStr=" + json);
                    PreferenceUtil.commitString(SPKeyGlobal.LOGIN_SPECIALAUTH, (String) GsonUtil.GsonToMaps(json).get("specialAuth"));
                    SplashActivity.this.startActivity(new Intent(SplashActivity.this, (Class<?>) HomeBottom.class));
                    SplashActivity.this.finish();
                    return;
                }
                LoadingDialog.gone();
                ToastUtil.showMsg((String) mapGsonToMaps.get("message"));
            }
        });
    }
}
