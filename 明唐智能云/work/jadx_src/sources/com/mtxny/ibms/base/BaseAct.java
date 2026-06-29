package com.mtxny.ibms.base;

import android.app.Activity;
import android.os.Bundle;
import com.mtxny.ibms.BaseApplication;
import com.mtxny.ibms.util.CommonUtils;
import com.mtxny.ibms.util.StatusBarUtil;

/* JADX INFO: loaded from: classes2.dex */
public abstract class BaseAct extends Activity {
    @Override // android.app.Activity
    protected void onCreate(Bundle bundle) {
        CommonUtils.switchLanguage(this);
        super.onCreate(bundle);
        StatusBarUtil.darkMode(this, true);
    }

    @Override // android.app.Activity
    protected void onResume() {
        super.onResume();
    }

    public void addActivity(Activity activity) {
        if (BaseApplication.instance != null) {
            BaseApplication.instance.addActivity(activity);
        }
    }
}
