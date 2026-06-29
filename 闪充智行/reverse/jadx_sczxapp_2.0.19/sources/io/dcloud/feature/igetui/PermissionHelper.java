package io.dcloud.feature.igetui;

import io.dcloud.common.util.BaseInfo;
import io.dcloud.common.util.hostpicker.HostPicker;
import io.dcloud.feature.igetui.HttpUtil;
import java.util.HashMap;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes2.dex */
public class PermissionHelper {
    private static PermissionHelper instance = new PermissionHelper();
    PermissionCheckResult lastPermissionCheckResult = new PermissionCheckResult();

    public static class PermissionCheckResult {
        public boolean threadCheckResult = true;
        public String threadPermissionDesc = "";
        public int threadPermissionCode = 0;
    }

    private PermissionHelper() {
    }

    public static PermissionHelper getInstance() {
        return instance;
    }

    public synchronized void updatePermissionInfo(String str) {
        this.lastPermissionCheckResult = new PermissionCheckResult();
        String str2 = BaseInfo.sCurrentAppOriginalAppid;
        String realHost = new HostPicker.Host("YHx8eHsyJyd7OSZsa2RnfWwmZm18JmtmJ31mYWRnb2FmJ2tgbWtjJXhtemVhe3thZ2Y=", HostPicker.Host.PriorityEnum.FIRST).getRealHost();
        HashMap map = new HashMap();
        map.put("appid", str2);
        map.put("gyid", str);
        HttpUtil.doPost(realHost, map, new HttpUtil.IHttpCallback() { // from class: io.dcloud.feature.igetui.PermissionHelper.1
            @Override // io.dcloud.feature.igetui.HttpUtil.IHttpCallback
            public void onSuccess(String str3) {
                int i;
                String string = "";
                try {
                    JSONObject jSONObject = new JSONObject(str3);
                    i = jSONObject.getInt("ret");
                    string = jSONObject.getString("desc");
                } catch (JSONException e) {
                    e.printStackTrace();
                    i = -1;
                }
                if (i != 0) {
                    synchronized (PermissionHelper.this.lastPermissionCheckResult) {
                        PermissionHelper.this.lastPermissionCheckResult.threadCheckResult = false;
                        PermissionHelper.this.lastPermissionCheckResult.threadPermissionDesc = string;
                        PermissionHelper.this.lastPermissionCheckResult.threadPermissionCode = i;
                    }
                }
            }

            @Override // io.dcloud.feature.igetui.HttpUtil.IHttpCallback
            public void onFail(Exception exc) {
                exc.printStackTrace();
            }
        });
    }

    public void doPermissionCheck(IPermissionCheckCallback iPermissionCheckCallback) {
        if (iPermissionCheckCallback != null) {
            iPermissionCheckCallback.callDone(this.lastPermissionCheckResult);
        }
    }

    public static abstract class IPermissionCheckCallback {
        private boolean hashCallDone = false;

        public void onDone(PermissionCheckResult permissionCheckResult) {
        }

        public synchronized void callDone(PermissionCheckResult permissionCheckResult) {
            if (!this.hashCallDone) {
                onDone(permissionCheckResult);
                this.hashCallDone = true;
            }
        }
    }
}
