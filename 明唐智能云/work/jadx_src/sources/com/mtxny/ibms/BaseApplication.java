package com.mtxny.ibms;

import android.app.Activity;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.content.Context;
import android.os.Build;
import android.os.Handler;
import androidx.core.internal.view.SupportMenu;
import androidx.multidex.MultiDexApplication;
import anetwork.channel.util.RequestConstant;
import com.alibaba.sdk.android.push.CloudPushService;
import com.alibaba.sdk.android.push.CommonCallback;
import com.alibaba.sdk.android.push.huawei.HuaWeiRegister;
import com.alibaba.sdk.android.push.noonesdk.PushServiceFactory;
import com.alibaba.sdk.android.push.register.MiPushRegister;
import com.alibaba.sdk.android.push.register.OppoRegister;
import com.alibaba.sdk.android.push.register.VivoRegister;
import com.mtxny.ibms.constant.SPKeyGlobal;
import com.mtxny.ibms.util.LogUtil;
import com.mtxny.ibms.util.PreferenceUtil;
import com.scwang.smartrefresh.layout.SmartRefreshLayout;
import com.scwang.smartrefresh.layout.api.DefaultRefreshFooterCreater;
import com.scwang.smartrefresh.layout.api.DefaultRefreshHeaderCreater;
import com.scwang.smartrefresh.layout.api.RefreshFooter;
import com.scwang.smartrefresh.layout.api.RefreshHeader;
import com.scwang.smartrefresh.layout.api.RefreshLayout;
import com.scwang.smartrefresh.layout.constant.SpinnerStyle;
import com.scwang.smartrefresh.layout.footer.ClassicsFooter;
import com.scwang.smartrefresh.layout.header.ClassicsHeader;
import com.umeng.analytics.MobclickAgent;
import com.umeng.commonsdk.UMConfigure;
import java.io.File;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import ren.yale.android.cachewebviewlib.CacheType;
import ren.yale.android.cachewebviewlib.WebViewCacheInterceptor;
import ren.yale.android.cachewebviewlib.WebViewCacheInterceptorInst;

/* JADX INFO: loaded from: classes2.dex */
public class BaseApplication extends MultiDexApplication {
    public static BaseApplication instance;
    public static List<Activity> mActivitys;
    private Context mContext;

    private void initOkhttp() {
    }

    @Override // android.app.Application
    public void onCreate() {
        super.onCreate();
        instance = this;
        initOkhttp();
        initCloudChannel(this);
        UMConfigure.preInit(getApplicationContext(), "6057f7b8b8c8d45c13a8b5cf", "mingtang");
        UMConfigure.init(getApplicationContext(), "6057f7b8b8c8d45c13a8b5cf", "mingtang", 1, "");
        MobclickAgent.setPageCollectionMode(MobclickAgent.PageMode.AUTO);
        MiPushRegister.register(getApplicationContext(), "2882303761520173091", "5262017375091");
        HuaWeiRegister.register(this);
        OppoRegister.register(getApplicationContext(), "a424771a8fed4459887ea657a1424f08", "18dc9f8b50c64dd0a0cc9543f806c5bd");
        VivoRegister.register(getApplicationContext());
        LogUtil.e(RequestConstant.ENV_TEST, "-----BaseApplication onCreate----");
        WebViewCacheInterceptor.Builder builder = new WebViewCacheInterceptor.Builder(this);
        builder.setCachePath(new File(getCacheDir(), "cache_path_name")).setCacheSize(104857600L).setConnectTimeoutSecond(20L).setReadTimeoutSecond(20L).setCacheType(CacheType.FORCE);
        WebViewCacheInterceptorInst.getInstance().init(builder);
    }

    public void addActivity(Activity activity) {
        if (mActivitys == null) {
            mActivitys = new ArrayList();
        }
        mActivitys.add(activity);
    }

    public void removeActivity(String str) {
        if (mActivitys == null) {
            mActivitys = new ArrayList();
        }
        for (int size = mActivitys.size() - 1; size >= 0; size++) {
            if (mActivitys.get(size).toString().contains(str)) {
                mActivitys.get(size).finish();
                mActivitys.remove(size);
            }
        }
    }

    public void removeAllActivity() {
        if (mActivitys == null) {
            mActivitys = new ArrayList();
        }
        Iterator<Activity> it = mActivitys.iterator();
        while (it.hasNext()) {
            it.next().finish();
        }
        mActivitys = null;
    }

    public List<Activity> getActivitys() {
        if (mActivitys == null) {
            mActivitys = new ArrayList();
        }
        return mActivitys;
    }

    public Context getContext() {
        Context context = this.mContext;
        if (context != null) {
            return context;
        }
        Context applicationContext = getApplicationContext();
        this.mContext = applicationContext;
        return applicationContext;
    }

    static {
        SmartRefreshLayout.setDefaultRefreshHeaderCreater(new DefaultRefreshHeaderCreater() { // from class: com.mtxny.ibms.BaseApplication.1
            @Override // com.scwang.smartrefresh.layout.api.DefaultRefreshHeaderCreater
            public RefreshHeader createRefreshHeader(Context context, RefreshLayout refreshLayout) {
                refreshLayout.setPrimaryColorsId(R.color.white, R.color.gray);
                return new ClassicsHeader(context).setSpinnerStyle(SpinnerStyle.Translate);
            }
        });
        SmartRefreshLayout.setDefaultRefreshFooterCreater(new DefaultRefreshFooterCreater() { // from class: com.mtxny.ibms.BaseApplication.2
            @Override // com.scwang.smartrefresh.layout.api.DefaultRefreshFooterCreater
            public RefreshFooter createRefreshFooter(Context context, RefreshLayout refreshLayout) {
                return new ClassicsFooter(context).setSpinnerStyle(SpinnerStyle.Translate);
            }
        });
    }

    private void initCloudChannel(Context context) {
        try {
            PushServiceFactory.init(context);
            final CloudPushService cloudPushService = PushServiceFactory.getCloudPushService();
            cloudPushService.setLogLevel(2);
            cloudPushService.register(context, new CommonCallback() { // from class: com.mtxny.ibms.BaseApplication.3
                @Override // com.alibaba.sdk.android.push.CommonCallback
                public void onSuccess(String str) {
                    LogUtil.d("initCloudChannel", "init cloudchannel success");
                }

                @Override // com.alibaba.sdk.android.push.CommonCallback
                public void onFailed(String str, String str2) {
                    LogUtil.d("initCloudChannel", "init cloudchannel failed -- errorcode:" + str + " -- errorMessage:" + str2);
                }
            });
            new Handler().postDelayed(new Runnable() { // from class: com.mtxny.ibms.BaseApplication.4
                @Override // java.lang.Runnable
                public void run() {
                    LogUtil.e("==========阿里云推送： ", cloudPushService.getDeviceId() + " ---- " + cloudPushService.getUTDeviceId());
                    PreferenceUtil.commitString(SPKeyGlobal.KEY_ALIYUN_DEVICE_UUID, cloudPushService.getDeviceId());
                }
            }, 1000L);
            if (Build.VERSION.SDK_INT >= 26) {
                NotificationManager notificationManager = (NotificationManager) getSystemService("notification");
                NotificationChannel notificationChannel = new NotificationChannel("1", "notification channel", 4);
                notificationChannel.setDescription("notification description");
                notificationChannel.enableLights(true);
                notificationChannel.setLightColor(SupportMenu.CATEGORY_MASK);
                notificationChannel.enableVibration(true);
                notificationChannel.setVibrationPattern(new long[]{100, 200, 300, 400, 500, 400, 300, 200, 400});
                notificationManager.createNotificationChannel(notificationChannel);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
