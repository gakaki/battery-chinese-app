package com.taobao.accs.internal;

import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.text.TextUtils;
import anet.channel.SessionCenter;
import com.alibaba.sdk.android.logger.ILog;
import com.taobao.accs.ACCSClient;
import com.taobao.accs.ACCSManager;
import com.taobao.accs.AccsClientConfig;
import com.taobao.accs.AccsErrorCode;
import com.taobao.accs.AccsState;
import com.taobao.accs.IACCSManager;
import com.taobao.accs.IAppReceiver;
import com.taobao.accs.ILoginInfo;
import com.taobao.accs.base.AccsAbstractDataListener;
import com.taobao.accs.base.TaoBaseService;
import com.taobao.accs.client.GlobalClientInfo;
import com.taobao.accs.common.Constants;
import com.taobao.accs.common.ThreadPoolExecutorFactory;
import com.taobao.accs.data.Message;
import com.taobao.accs.data.g;
import com.taobao.accs.net.j;
import com.taobao.accs.utl.AccsLogger;
import com.taobao.accs.utl.AdapterUtilityImpl;
import com.taobao.accs.utl.AppMonitorAdapter;
import com.taobao.accs.utl.BaseMonitor;
import com.taobao.accs.utl.UtilityImpl;
import com.taobao.tao.log.TLogConstant;
import java.net.URL;
import java.util.HashMap;
import java.util.Map;
import java.util.concurrent.TimeUnit;

/* JADX INFO: compiled from: Taobao */
/* JADX INFO: loaded from: classes2.dex */
public class ACCSManagerImpl implements IACCSManager {
    public com.taobao.accs.net.b a;
    private int b = 0;
    private boolean c = false;
    private String d;
    private ILog e;

    @Override // com.taobao.accs.IACCSManager
    public void forceDisableService(Context context) {
    }

    @Override // com.taobao.accs.IACCSManager
    public void forceEnableService(Context context) {
    }

    @Override // com.taobao.accs.IACCSManager
    public String getUserUnit() {
        return null;
    }

    public ACCSManagerImpl(Context context, String str) {
        GlobalClientInfo.a = context.getApplicationContext();
        this.a = new j(GlobalClientInfo.a, 1, str);
        this.d = str;
        this.e = AccsLogger.getLogger("ACCSMgrImpl_" + this.a.m);
        ThreadPoolExecutorFactory.getScheduledExecutor().schedule(new a(this, str, context), 64L, TimeUnit.MILLISECONDS);
    }

    @Override // com.taobao.accs.IACCSManager
    public void bindApp(Context context, String str, String str2, IAppReceiver iAppReceiver) {
        bindApp(context, str, "accs", str2, iAppReceiver);
    }

    @Override // com.taobao.accs.IACCSManager
    public void bindApp(Context context, String str, String str2, String str3, IAppReceiver iAppReceiver) {
        if (context == null) {
            return;
        }
        this.c = true;
        this.e.d("bindApp", "appKey", str);
        Message messageA = Message.a(context.getPackageName(), 1);
        if (this.a.k() && TextUtils.isEmpty(this.a.i.getAppSecret())) {
            this.e.w("isSecurityOff and null secret");
            this.a.a(messageA, AccsErrorCode.APPSECRET_NULL);
            return;
        }
        if (TextUtils.isEmpty(str)) {
            this.e.w("appkey null");
            this.a.a(messageA, AccsErrorCode.APPKEY_NULL);
            return;
        }
        this.a.a = str3;
        this.a.b = str;
        this.a.i.getAppSecret();
        UtilityImpl.e(context, str);
        if (iAppReceiver != null) {
            com.taobao.accs.client.a.a().a(this.d, com.taobao.accs.utl.c.a(iAppReceiver));
        }
        a(context, str, str3);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(Context context, String str, String str2) {
        Intent intentA = a(context, 1);
        try {
            String str3 = GlobalClientInfo.getInstance(context).getPackageInfo().versionName;
            boolean z = UtilityImpl.c(context) || UtilityImpl.utdidChanged(Constants.SP_FILE_NAME, context);
            if (z) {
                this.e.d("force bindApp");
                intentA.putExtra(Constants.KEY_FOUCE_BIND, true);
            }
            intentA.putExtra("appKey", str);
            intentA.putExtra(Constants.KEY_TTID, str2);
            intentA.putExtra("appVersion", str3);
            intentA.putExtra("app_sercet", this.a.i.getAppSecret());
            if (UtilityImpl.isMainProcess(context)) {
                Message messageA = Message.a(this.a, context, intentA);
                if (messageA.e() != null) {
                    messageA.e().setDataId(messageA.q);
                    messageA.e().setMsgType(1);
                    messageA.e().setHost(messageA.f != null ? messageA.f.toString() : "");
                }
                a(context, messageA, 1, z);
            } else {
                this.e.w("bindApp only allow in main process");
            }
            this.a.b(context.getApplicationContext());
        } catch (Throwable th) {
            this.e.e("bindApp exception", th);
        }
    }

    private void a(Context context, Message message, int i, boolean z) {
        boolean z2;
        this.a.a();
        if (message == null) {
            this.e.e("message is null");
            this.a.a(Message.a(context.getPackageName(), i), AccsErrorCode.PARAMETER_ERROR);
            return;
        }
        if (i == 1) {
            String strF = message.f();
            if (this.a.j().d(strF) && !z) {
                this.e.i("bind app from cache");
                AccsState.getInstance().a(this.d, AccsState.BIND_APP_FROM_CACHE, true);
                this.a.a(message, AccsErrorCode.SUCCESS);
            } else if (!this.a.j().f(strF) || z) {
                this.a.j().c(strF);
                z2 = true;
            }
            z2 = false;
        } else {
            if (i == 2 && this.a.j().e(message.f())) {
                this.e.i("unbind app, already unbind");
                this.a.a(message, AccsErrorCode.SUCCESS);
                z2 = false;
            }
            z2 = true;
        }
        if (z2) {
            this.e.i("sendControlMessage", "command", Integer.valueOf(i));
            this.a.b(message, true);
        }
    }

    @Override // com.taobao.accs.IACCSManager
    public void unbindApp(Context context) {
        this.e.i("unbindApp");
        this.c = false;
        if (a(context)) {
            a(context, 2, (String) null, (String) null);
            return;
        }
        Intent intentA = a(context, 2);
        if (UtilityImpl.isMainProcess(context)) {
            a(context, Message.a(this.a, intentA), 2, false);
        }
    }

    @Override // com.taobao.accs.IACCSManager
    public void bindUser(Context context, String str) {
        bindUser(context, str, false);
    }

    @Override // com.taobao.accs.IACCSManager
    public void bindUser(Context context, String str, boolean z) {
        try {
            this.e.i("bindUser", TLogConstant.PERSIST_USER_ID, str, "force", Boolean.valueOf(z));
            if (a(context)) {
                a(context, 3, (String) null, (String) null);
                return;
            }
            Intent intentA = a(context, 3);
            String strI = this.a.i();
            if (TextUtils.isEmpty(strI)) {
                this.e.e("appkey null");
                return;
            }
            if (UtilityImpl.c(context) || z) {
                this.e.d("force bind user");
                intentA.putExtra(Constants.KEY_FOUCE_BIND, true);
                z = true;
            }
            intentA.putExtra("appKey", strI);
            intentA.putExtra(Constants.KEY_USER_ID, str);
            if (UtilityImpl.isMainProcess(context)) {
                Message messageD = Message.d(this.a, intentA);
                if (messageD.e() != null) {
                    messageD.e().setDataId(messageD.q);
                    messageD.e().setMsgType(2);
                    messageD.e().setHost(messageD.f != null ? messageD.f.toString() : "");
                }
                a(context, messageD, 3, z);
            } else {
                this.e.w("bindUser not main process, ignored");
            }
            this.a.b(context.getApplicationContext());
        } catch (Throwable th) {
            this.e.e("bindUser", th);
        }
    }

    @Override // com.taobao.accs.IACCSManager
    public void unbindUser(Context context) {
        this.e.i("unBindUse");
        if (a(context)) {
            a(context, 4, (String) null, (String) null);
            return;
        }
        Intent intentA = a(context, 4);
        String strI = this.a.i();
        if (TextUtils.isEmpty(strI)) {
            this.e.e("appKey null");
            return;
        }
        intentA.putExtra("appKey", strI);
        if (UtilityImpl.isMainProcess(context)) {
            a(context, Message.e(this.a, intentA), 4, false);
        } else {
            this.e.w("unBindUser not main process, ignored");
        }
    }

    @Override // com.taobao.accs.IACCSManager
    public void bindService(Context context, String str) {
        this.e.i("bindService", "serviceId", str);
        if (a(context)) {
            a(context, 5, str, (String) null);
            return;
        }
        Intent intentA = a(context, 5);
        String strI = this.a.i();
        if (TextUtils.isEmpty(strI)) {
            this.e.e("appKey null");
            return;
        }
        intentA.putExtra("appKey", strI);
        intentA.putExtra("serviceId", str);
        if (UtilityImpl.isMainProcess(context)) {
            Message messageB = Message.b(this.a, intentA);
            if (messageB.e() != null) {
                messageB.e().setDataId(messageB.q);
                messageB.e().setMsgType(3);
                messageB.e().setHost(messageB.f != null ? messageB.f.toString() : "");
            }
            a(context, messageB, 5, false);
        } else {
            this.e.w("bindService not main process, ignored");
        }
        this.a.b(context.getApplicationContext());
    }

    @Override // com.taobao.accs.IACCSManager
    public void unbindService(Context context, String str) {
        this.e.i("unbindService", "serviceId", str);
        if (a(context)) {
            a(context, 6, str, (String) null);
            return;
        }
        Intent intentA = a(context, 6);
        String strI = this.a.i();
        if (TextUtils.isEmpty(strI)) {
            this.e.e("appKey null");
            return;
        }
        intentA.putExtra("appKey", strI);
        intentA.putExtra("serviceId", str);
        if (UtilityImpl.isMainProcess(context)) {
            a(context, Message.c(this.a, intentA), 6, false);
        } else {
            this.e.w("unbindService not main process, ignored");
        }
    }

    @Override // com.taobao.accs.IACCSManager
    public String sendData(Context context, String str, String str2, byte[] bArr, String str3) {
        return sendData(context, str, str2, bArr, str3, null);
    }

    @Override // com.taobao.accs.IACCSManager
    public String sendData(Context context, String str, String str2, byte[] bArr, String str3, String str4) {
        return sendData(context, str, str2, bArr, str3, str4, null);
    }

    @Override // com.taobao.accs.IACCSManager
    public String sendData(Context context, String str, String str2, byte[] bArr, String str3, String str4, URL url) {
        return sendData(context, new ACCSManager.AccsRequest(str, str2, bArr, str3, str4, url, null));
    }

    @Override // com.taobao.accs.IACCSManager
    public String sendData(Context context, ACCSManager.AccsRequest accsRequest) {
        try {
            if (!UtilityImpl.isMainProcess(context)) {
                this.e.e("sendData not in mainprocess");
                return null;
            }
            if (accsRequest == null) {
                AppMonitorAdapter.commitAlarmFail("accs", BaseMonitor.ALARM_POINT_REQ_ERROR, "", "1", "data null");
                this.e.e("sendData dataInfo null");
                return null;
            }
            if (TextUtils.isEmpty(accsRequest.dataId)) {
                synchronized (ACCSManagerImpl.class) {
                    this.b++;
                    accsRequest.dataId = this.b + "";
                }
            }
            if (TextUtils.isEmpty(this.a.i())) {
                AppMonitorAdapter.commitAlarmFail("accs", BaseMonitor.ALARM_POINT_REQ_ERROR, accsRequest.serviceId, "1", "data appkey null");
                this.e.e("sendData appkey null", Constants.KEY_DATA_ID, accsRequest.dataId);
                return null;
            }
            this.a.a();
            Message messageA = Message.a(this.a, context, context.getPackageName(), accsRequest);
            if (messageA.e() != null) {
                messageA.e().onSend();
            }
            this.a.b(messageA, true);
        } catch (Throwable th) {
            AppMonitorAdapter.commitAlarmFail("accs", BaseMonitor.ALARM_POINT_REQ_ERROR, accsRequest.serviceId, "1", "data " + th.toString());
            this.e.e("sendData", Constants.KEY_DATA_ID, accsRequest.dataId, th);
        }
        return accsRequest.dataId;
    }

    @Override // com.taobao.accs.IACCSManager
    public String sendRequest(Context context, String str, String str2, byte[] bArr, String str3, String str4) {
        return sendRequest(context, str, str2, bArr, str3, str4, null);
    }

    @Override // com.taobao.accs.IACCSManager
    public String sendRequest(Context context, String str, String str2, byte[] bArr, String str3, String str4, URL url) {
        return sendRequest(context, new ACCSManager.AccsRequest(str, str2, bArr, str3, str4, url, null));
    }

    @Override // com.taobao.accs.IACCSManager
    public String sendRequest(Context context, ACCSManager.AccsRequest accsRequest, String str, boolean z) {
        try {
            if (accsRequest == null) {
                this.e.e("sendRequest request null");
                AppMonitorAdapter.commitAlarmFail("accs", BaseMonitor.ALARM_POINT_REQ_ERROR, null, "1", "request null");
                return null;
            }
            if (!UtilityImpl.isMainProcess(context)) {
                this.e.e("sendRequest not in mainprocess");
                return null;
            }
            if (TextUtils.isEmpty(accsRequest.dataId)) {
                synchronized (ACCSManagerImpl.class) {
                    this.b++;
                    accsRequest.dataId = this.b + "";
                }
            }
            if (TextUtils.isEmpty(this.a.i())) {
                AppMonitorAdapter.commitAlarmFail("accs", BaseMonitor.ALARM_POINT_REQ_ERROR, accsRequest.serviceId, "1", "request appkey null");
                this.e.e("sendRequest appkey null", Constants.KEY_DATA_ID, accsRequest.dataId);
                return null;
            }
            this.a.a();
            if (str == null) {
                str = context.getPackageName();
            }
            Message messageA = Message.a(this.a, context, str, Constants.TARGET_SERVICE_PRE, accsRequest, z);
            if (messageA.e() != null) {
                messageA.e().onSend();
            }
            this.a.b(messageA, true);
        } catch (Throwable th) {
            if (accsRequest != null) {
                AppMonitorAdapter.commitAlarmFail("accs", BaseMonitor.ALARM_POINT_REQ_ERROR, accsRequest.serviceId, "1", "request " + th.toString());
                this.e.e("sendRequest", Constants.KEY_DATA_ID, accsRequest.dataId, th);
            }
        }
        return accsRequest.dataId;
    }

    @Override // com.taobao.accs.IACCSManager
    public String sendRequest(Context context, ACCSManager.AccsRequest accsRequest) {
        return sendRequest(context, accsRequest, null, true);
    }

    @Override // com.taobao.accs.IACCSManager
    public String sendPushResponse(Context context, ACCSManager.AccsRequest accsRequest, TaoBaseService.ExtraInfo extraInfo) {
        try {
            if (context == null || accsRequest == null) {
                this.e.e("sendPushResponse input null", context, accsRequest, "extraInfo", extraInfo);
                AppMonitorAdapter.commitAlarmFail("accs", BaseMonitor.ALARM_POINT_REQ_ERROR, "", "1", "sendPushResponse null");
                return null;
            }
            AppMonitorAdapter.commitAlarmSuccess("accs", BaseMonitor.ALARM_POINT_REQ_ERROR, "push response total");
            if (TextUtils.isEmpty(this.a.i())) {
                AppMonitorAdapter.commitAlarmFail("accs", BaseMonitor.ALARM_POINT_REQ_ERROR, accsRequest.serviceId, "1", "sendPushResponse appkey null");
                this.e.e("sendPushResponse appkey null", "dataid", accsRequest.dataId);
                return null;
            }
            if (TextUtils.isEmpty(accsRequest.dataId)) {
                synchronized (ACCSManagerImpl.class) {
                    this.b++;
                    accsRequest.dataId = this.b + "";
                }
            }
            if (extraInfo == null) {
                extraInfo = new TaoBaseService.ExtraInfo();
            }
            accsRequest.host = null;
            extraInfo.fromPackage = context.getPackageName();
            this.e.i("sendPushResponse", Constants.KEY_HOST, extraInfo.fromHost, "pkg", extraInfo.fromPackage, Constants.KEY_DATA_ID, accsRequest.dataId);
            if (context.getPackageName().equals(extraInfo.fromPackage) && UtilityImpl.isMainProcess(context)) {
                sendRequest(context, accsRequest, context.getPackageName(), true);
            }
        } catch (Throwable th) {
            AppMonitorAdapter.commitAlarmFail("accs", BaseMonitor.ALARM_POINT_REQ_ERROR, accsRequest.serviceId, "1", "push response " + th.toString());
            this.e.e("sendPushResponse", Constants.KEY_DATA_ID, accsRequest.dataId, th);
        }
        return null;
    }

    @Override // com.taobao.accs.IACCSManager
    public boolean isNetworkReachable(Context context) {
        return UtilityImpl.g(context);
    }

    private boolean a(Context context) {
        com.taobao.accs.net.b bVar = this.a;
        return bVar == null || !bVar.j().d(context.getPackageName());
    }

    private Intent a(Context context, int i) {
        Intent intent = new Intent();
        intent.setAction(Constants.ACTION_COMMAND);
        intent.setClassName(context.getPackageName(), AdapterUtilityImpl.channelService);
        intent.putExtra(Constants.KEY_PACKAGE_NAME, context.getPackageName());
        intent.putExtra("command", i);
        intent.putExtra("appKey", this.a.b);
        intent.putExtra(Constants.KEY_CONFIG_TAG, this.d);
        return intent;
    }

    @Override // com.taobao.accs.IACCSManager
    @Deprecated
    public void setMode(Context context, int i) {
        ACCSClient.setEnvironment(context, i);
    }

    private void a(Context context, int i, String str, String str2) {
        Intent intent = new Intent(Constants.ACTION_RECEIVE);
        intent.setPackage(context.getPackageName());
        intent.putExtra("command", i);
        intent.putExtra("serviceId", str);
        intent.putExtra(Constants.KEY_DATA_ID, str2);
        intent.putExtra("appKey", this.a.b);
        intent.putExtra(Constants.KEY_CONFIG_TAG, this.d);
        intent.putExtra(Constants.KEY_ERROR_OBJ, i == 2 ? AccsErrorCode.SUCCESS : AccsErrorCode.APP_NOT_BIND);
        g.a(context, intent);
    }

    @Override // com.taobao.accs.IACCSManager
    public void setProxy(Context context, String str, int i) {
        SharedPreferences.Editor editorEdit = context.getSharedPreferences(Constants.SP_FILE_NAME, 0).edit();
        if (!TextUtils.isEmpty(str)) {
            editorEdit.putString(Constants.KEY_PROXY_HOST, str);
        }
        editorEdit.putInt(Constants.KEY_PROXY_PORT, i);
        editorEdit.apply();
    }

    @Override // com.taobao.accs.IACCSManager
    public void startInAppConnection(Context context, String str, String str2, IAppReceiver iAppReceiver) {
        startInAppConnection(context, str, null, str2, iAppReceiver);
    }

    @Override // com.taobao.accs.IACCSManager
    public void startInAppConnection(Context context, String str, String str2, String str3, IAppReceiver iAppReceiver) {
        if (iAppReceiver != null) {
            com.taobao.accs.client.a.a().a(this.d, com.taobao.accs.utl.c.a(iAppReceiver));
        }
        if (!UtilityImpl.isMainProcess(context)) {
            this.e.w("inapp only init in main process!");
            return;
        }
        this.e.i("startInAppConnection", str);
        if (TextUtils.isEmpty(str)) {
            return;
        }
        if (!TextUtils.equals(this.a.i(), str)) {
            this.a.a = str3;
            this.a.b = str;
            this.a.i.getAppSecret();
            UtilityImpl.e(context, str);
        }
        this.a.a();
    }

    @Override // com.taobao.accs.IACCSManager
    public void setLoginInfo(Context context, ILoginInfo iLoginInfo) {
        GlobalClientInfo.getInstance(context).setLoginInfoImpl(this.a.m, iLoginInfo);
    }

    @Override // com.taobao.accs.IACCSManager
    public void clearLoginInfo(Context context) {
        GlobalClientInfo.getInstance(context).clearLoginInfoImpl();
    }

    @Override // com.taobao.accs.IACCSManager
    public boolean cancel(Context context, String str) {
        return this.a.a(str);
    }

    @Override // com.taobao.accs.IACCSManager
    public Map<String, Boolean> getChannelState() throws Exception {
        String strB = this.a.b((String) null);
        HashMap map = new HashMap();
        map.put(strB, false);
        if (SessionCenter.getInstance(this.a.i.getAppKey()).getThrowsException(strB, com.heytap.mcssdk.constant.a.d) != null) {
            map.put(strB, true);
        }
        this.e.i("getChannelState", map);
        return map;
    }

    @Override // com.taobao.accs.IACCSManager
    public Map<String, Boolean> forceReConnectChannel() throws Exception {
        SessionCenter.getInstance(this.a.i.getAppKey()).forceRecreateAccsSession();
        return getChannelState();
    }

    @Override // com.taobao.accs.IACCSManager
    public boolean isChannelError(int i) {
        return AccsErrorCode.isChannelError(i);
    }

    @Override // com.taobao.accs.IACCSManager
    public void registerSerivce(Context context, String str, String str2) {
        GlobalClientInfo.getInstance(context).registerService(str, str2);
    }

    @Override // com.taobao.accs.IACCSManager
    public void unRegisterSerivce(Context context, String str) {
        GlobalClientInfo.getInstance(context).unRegisterService(str);
    }

    @Override // com.taobao.accs.IACCSManager
    public void registerDataListener(Context context, String str, AccsAbstractDataListener accsAbstractDataListener) {
        GlobalClientInfo.getInstance(context).registerListener(str, accsAbstractDataListener);
    }

    @Override // com.taobao.accs.IACCSManager
    public void unRegisterDataListener(Context context, String str) {
        GlobalClientInfo.getInstance(context).unregisterListener(str);
    }

    @Override // com.taobao.accs.IACCSManager
    public void sendBusinessAck(String str, String str2, String str3, short s, String str4, Map<Integer, String> map) {
        this.a.a();
        this.a.b(Message.a(this.a, str, str2, str3, true, s, str4, map), true);
    }

    @Override // com.taobao.accs.IACCSManager
    public void updateConfig(AccsClientConfig accsClientConfig) {
        com.taobao.accs.net.b bVar = this.a;
        if (bVar instanceof j) {
            ((j) bVar).a(accsClientConfig);
        }
    }

    @Override // com.taobao.accs.IACCSManager
    public void cleanLocalBindInfo() {
        this.a.j().a();
    }

    @Override // com.taobao.accs.IACCSManager
    public boolean isConnected() {
        return this.a.l();
    }

    @Override // com.taobao.accs.IACCSManager
    public int getLastConnectErrorCode() {
        return this.a.m();
    }

    @Override // com.taobao.accs.IACCSManager
    public void disconnect() {
        this.a.n();
    }

    @Override // com.taobao.accs.IACCSManager
    public void reconnect() {
        this.a.o();
    }

    @Override // com.taobao.accs.IACCSManager
    public void reset() {
        this.a.p();
        try {
            SharedPreferences.Editor editorEdit = GlobalClientInfo.a.getSharedPreferences(Constants.SP_FILE_NAME, 0).edit();
            editorEdit.clear();
            editorEdit.apply();
        } catch (Exception e) {
            e.printStackTrace();
        }
        com.taobao.accs.client.a.a().b(this.d);
        this.c = false;
    }
}
