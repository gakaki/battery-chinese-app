package io.dcloud.feature.device;

import android.app.Activity;
import android.content.ContentResolver;
import android.content.Context;
import android.content.Intent;
import android.content.res.Resources;
import android.media.AudioManager;
import android.media.ToneGenerator;
import android.net.Uri;
import android.os.PowerManager;
import android.os.Vibrator;
import android.provider.Settings;
import android.text.TextUtils;
import android.view.Window;
import android.view.WindowManager;
import com.hjq.permissions.Permission;
import com.taobao.weex.WXEnvironment;
import com.taobao.weex.p023el.parse.Operators;
import io.dcloud.common.DHInterface.AbsMgr;
import io.dcloud.common.DHInterface.IApp;
import io.dcloud.common.DHInterface.IFeature;
import io.dcloud.common.DHInterface.ISysEventListener;
import io.dcloud.common.DHInterface.IWebview;
import io.dcloud.common.adapter.util.DeviceInfo;
import io.dcloud.common.adapter.util.PermissionUtil;
import io.dcloud.common.constant.DOMException;
import io.dcloud.common.util.AppRuntime;
import io.dcloud.common.util.Deprecated_JSUtil;
import io.dcloud.common.util.JSUtil;
import io.dcloud.common.util.NetworkTypeUtil;
import io.dcloud.common.util.PdrUtil;
import io.dcloud.common.util.StringUtil;
import io.dcloud.common.util.TelephonyUtil;
import io.dcloud.feature.internal.sdk.SDK;
import io.dcloud.p036e.p040d.C2074a;
import java.lang.reflect.Method;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes2.dex */
public class DeviceFeatureImpl implements IFeature, ISysEventListener {

    /* JADX INFO: renamed from: a */
    static int f5599a = 255;

    /* JADX INFO: renamed from: d */
    private Context f5602d;

    /* JADX INFO: renamed from: b */
    private PowerManager.WakeLock f5600b = null;

    /* JADX INFO: renamed from: c */
    private boolean f5601c = false;

    /* JADX INFO: renamed from: e */
    int f5603e = -1;

    /* JADX INFO: renamed from: io.dcloud.feature.device.DeviceFeatureImpl$a */
    class C2115a extends PermissionUtil.StreamPermissionRequest {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ IWebview f5604a;

        /* JADX INFO: renamed from: b */
        final /* synthetic */ String[] f5605b;

        /* JADX INFO: renamed from: c */
        final /* synthetic */ boolean f5606c;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C2115a(IApp iApp, IWebview iWebview, String[] strArr, boolean z) {
            super(iApp);
            this.f5604a = iWebview;
            this.f5605b = strArr;
            this.f5606c = z;
        }

        @Override // io.dcloud.common.adapter.util.PermissionUtil.Request
        public void onDenied(String str) {
        }

        @Override // io.dcloud.common.adapter.util.PermissionUtil.Request
        public void onGranted(String str) {
            DeviceFeatureImpl.this.m5894a(this.f5604a, this.f5605b[0], this.f5606c);
        }
    }

    /* JADX INFO: renamed from: io.dcloud.feature.device.DeviceFeatureImpl$b */
    class C2116b extends PermissionUtil.Request {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ IWebview f5608a;

        /* JADX INFO: renamed from: b */
        final /* synthetic */ String f5609b;

        C2116b(IWebview iWebview, String str) {
            this.f5608a = iWebview;
            this.f5609b = str;
        }

        @Override // io.dcloud.common.adapter.util.PermissionUtil.Request
        public void onDenied(String str) {
            Deprecated_JSUtil.execCallback(this.f5608a, this.f5609b, "{'imei':'','imsi':[],'uuid':'" + TelephonyUtil.getIMEI(this.f5608a.getContext(), false) + "'}", JSUtil.ERROR, true, false);
        }

        @Override // io.dcloud.common.adapter.util.PermissionUtil.Request
        public void onGranted(String str) {
            DeviceInfo.updateIMEI();
            DeviceInfo.getUpdateIMSI();
            Deprecated_JSUtil.execCallback(this.f5608a, this.f5609b, StringUtil.format("{'imei':'%s','imsi':['%s'],'uuid':'%s'}", DeviceInfo.sIMEI, DeviceInfo.sIMSI, TelephonyUtil.getIMEI(this.f5608a.getContext(), false)), JSUtil.f5263OK, true, false);
        }
    }

    /* JADX INFO: renamed from: io.dcloud.feature.device.DeviceFeatureImpl$c */
    class C2117c implements C2074a.b {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ IWebview f5611a;

        /* JADX INFO: renamed from: b */
        final /* synthetic */ String f5612b;

        /* JADX INFO: renamed from: c */
        final /* synthetic */ String f5613c;

        C2117c(IWebview iWebview, String str, String str2) {
            this.f5611a = iWebview;
            this.f5612b = str;
            this.f5613c = str2;
        }

        @Override // io.dcloud.p036e.p040d.C2074a.b
        /* JADX INFO: renamed from: a */
        public void mo5236a(String str, boolean z) {
            if (z) {
                DeviceFeatureImpl.this.m5890a(this.f5611a, this.f5612b, this.f5613c, str);
            } else {
                Deprecated_JSUtil.execCallback(this.f5611a, this.f5613c, DOMException.toJSON(401, "not support"), JSUtil.ERROR, true, false);
            }
        }
    }

    /* JADX INFO: renamed from: io.dcloud.feature.device.DeviceFeatureImpl$d */
    class RunnableC2118d implements Runnable {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ IWebview f5615a;

        /* JADX INFO: renamed from: b */
        final /* synthetic */ float f5616b;

        RunnableC2118d(IWebview iWebview, float f) {
            this.f5615a = iWebview;
            this.f5616b = f;
        }

        @Override // java.lang.Runnable
        public void run() {
            DeviceFeatureImpl.this.m5889a(this.f5615a, this.f5616b);
        }
    }

    static {
        try {
            Resources system = Resources.getSystem();
            int identifier = system.getIdentifier("config_screenBrightnessSettingMaximum", "integer", WXEnvironment.f4644OS);
            if (identifier != 0) {
                f5599a = system.getInteger(identifier);
            }
        } catch (Exception unused) {
            f5599a = 255;
        }
    }

    /* JADX INFO: renamed from: a */
    private int m5886a(float f) {
        if (f > 1.0f || f < 0.0f) {
            return 0;
        }
        return (int) (f * this.f5603e);
    }

    /* JADX INFO: renamed from: b */
    private void m5893b(IWebview iWebview, float f) {
        iWebview.obtainWindowView().post(new RunnableC2118d(iWebview, f));
    }

    @Override // io.dcloud.common.DHInterface.IFeature
    public void dispose(String str) {
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    @Override // io.dcloud.common.DHInterface.IFeature
    public String execute(IWebview iWebview, String str, String[] strArr) {
        int i;
        int i2;
        long j;
        str.hashCode();
        str.hashCode();
        i = 1;
        switch (str) {
            case "setWakelock":
                if (PdrUtil.parseBoolean(strArr[0], false, false)) {
                    this.f5600b.acquire();
                } else {
                    this.f5600b.release();
                }
                return null;
            case "d.resolutionWidth":
                return Deprecated_JSUtil.wrapJsVar(String.valueOf(iWebview.obtainApp().getInt(0) / iWebview.getScale()), false);
            case "getDCloudID":
            case "getDeviceId":
                AppRuntime.checkPrivacyComplianceAndPrompt(iWebview.getContext(), "Device-" + str);
                return JSUtil.wrapJsVar(AppRuntime.getDCloudDeviceID(iWebview.getContext()));
            case "s.resolutionHeight":
                return Deprecated_JSUtil.wrapJsVar(String.valueOf(iWebview.obtainApp().getInt(2) / iWebview.getScale()), false);
            case "getCurrentAPN":
                String currentAPN = DeviceInfo.getCurrentAPN();
                if (TextUtils.isEmpty(currentAPN)) {
                    return null;
                }
                try {
                    return JSUtil.wrapJsVar(new JSONObject("{name:" + currentAPN + Operators.BLOCK_END_STR));
                } catch (JSONException e) {
                    e.printStackTrace();
                    return null;
                }
            case "isWakelock":
                return Deprecated_JSUtil.wrapJsVar(String.valueOf(this.f5600b.isHeld()), false);
            case "getAAID":
            case "getOAID":
            case "getVAID":
                AppRuntime.checkPrivacyComplianceAndPrompt(iWebview.getContext(), "Device-" + str);
                String str2 = strArr[0];
                if (!SDK.isUniMPSDK() || TextUtils.isEmpty(SDK.customOAID)) {
                    String str3 = DeviceInfo.oaids;
                    if (str3 == null || str3.equalsIgnoreCase(Operators.f4653OR)) {
                        try {
                            Method declaredMethod = Class.forName("com.bun.miitmdid.core.JLibrary").getDeclaredMethod("InitEntry", Context.class);
                            if (declaredMethod != null) {
                                declaredMethod.setAccessible(true);
                                declaredMethod.invoke(null, iWebview.getContext());
                            }
                            break;
                        } catch (Exception unused) {
                        }
                        if (!new C2074a(new C2117c(iWebview, str, str2)).m5806b(iWebview.getActivity())) {
                            Deprecated_JSUtil.execCallback(iWebview, str2, DOMException.toJSON(401, "not support"), JSUtil.ERROR, true, false);
                        }
                    } else {
                        m5890a(iWebview, str, str2, DeviceInfo.oaids);
                    }
                } else {
                    Deprecated_JSUtil.execCallback(iWebview, str2, DOMException.toJSON(401, "not support"), JSUtil.ERROR, true, false);
                }
                return null;
            case "getInfo":
                String str4 = strArr[0];
                AppRuntime.checkPrivacyComplianceAndPrompt(iWebview.getContext(), "Device-" + str);
                PermissionUtil.usePermission(iWebview.getActivity(), IFeature.F_DEVICE, Permission.READ_PHONE_STATE, 2, new C2116b(iWebview, str4));
                return null;
            case "getCurrentSize":
                return Deprecated_JSUtil.wrapJsVar(m5888a(iWebview.obtainApp(), iWebview.getScale()), false);
            case "getCurrentType":
                return DeviceInfo.getNetWorkType(iWebview.getContext());
            case "beep":
                ToneGenerator toneGenerator = new ToneGenerator(5, 100);
                try {
                    int i3 = Integer.parseInt(strArr[0]);
                    if (i3 > 0) {
                        i = i3;
                    }
                } catch (NumberFormatException e2) {
                    e2.printStackTrace();
                }
                for (i2 = 0; i2 < i; i2++) {
                    toneGenerator.startTone(88);
                    try {
                        Thread.sleep(500L);
                    } catch (InterruptedException e3) {
                        e3.printStackTrace();
                    }
                }
                return null;
            case "dial":
                AppRuntime.checkPrivacyComplianceAndPrompt(iWebview.getContext(), "Device-" + str);
                PermissionUtil.usePermission(iWebview.getActivity(), IFeature.F_DEVICE, PermissionUtil.PMS_PHONE, 2, new C2115a(iWebview.obtainApp(), iWebview, strArr, PdrUtil.parseBoolean(strArr[1], true, false)));
                return null;
            case "getBrightness":
                return Deprecated_JSUtil.wrapJsVar(String.valueOf(m5887a(iWebview.getActivity()) / f5599a), false);
            case "__isWakelockNative__":
                return this.f5600b.isHeld() + "";
            case "vibrate":
                try {
                    j = Long.parseLong(strArr[0]);
                } catch (NumberFormatException e4) {
                    e4.printStackTrace();
                }
                if (j <= 0) {
                    j = 500;
                }
                ((Vibrator) this.f5602d.getSystemService("vibrator")).vibrate(j);
                return null;
            case "d.resolutionHeight":
                return Deprecated_JSUtil.wrapJsVar(String.valueOf(iWebview.obtainApp().getInt(1) / iWebview.getScale()), false);
            case "unlockOrientation":
                iWebview.obtainApp().setRequestedOrientation((String) null);
                return null;
            case "isSetProxy":
                return JSUtil.wrapJsVar(NetworkTypeUtil.isWifiProxy(iWebview.getContext()));
            case "setVolume":
                float f = Float.parseFloat(strArr[0]);
                AudioManager audioManager = (AudioManager) iWebview.getContext().getSystemService("audio");
                int iM5886a = m5886a(f);
                audioManager.setStreamVolume(4, iM5886a, 8);
                audioManager.setStreamVolume(8, iM5886a, 8);
                audioManager.setStreamVolume(3, iM5886a, 8);
                audioManager.setStreamVolume(5, iM5886a, 8);
                audioManager.setStreamVolume(2, iM5886a, 8);
                audioManager.setStreamVolume(1, iM5886a, 8);
                audioManager.setStreamVolume(0, iM5886a, 8);
                return null;
            case "getVolume":
                return Deprecated_JSUtil.wrapJsVar(String.valueOf(((AudioManager) iWebview.getContext().getSystemService("audio")).getStreamVolume(3) / this.f5603e), false);
            case "setBrightness":
                m5893b(iWebview, Float.parseFloat(strArr[0]));
                return null;
            case "s.resolutionWidth":
                return Deprecated_JSUtil.wrapJsVar(String.valueOf(iWebview.obtainApp().getInt(0) / iWebview.getScale()), false);
            case "lockOrientation":
                iWebview.obtainApp().setRequestedOrientation(strArr[0]);
                return null;
            default:
                return null;
        }
    }

    @Override // io.dcloud.common.DHInterface.IFeature
    public void init(AbsMgr absMgr, String str) {
        Context context = absMgr.getContext();
        this.f5602d = context;
        PowerManager.WakeLock wakeLockNewWakeLock = ((PowerManager) context.getSystemService("power")).newWakeLock(10, "My Lock");
        this.f5600b = wakeLockNewWakeLock;
        wakeLockNewWakeLock.setReferenceCounted(false);
        this.f5603e = ((AudioManager) absMgr.getContext().getSystemService("audio")).getStreamMaxVolume(3);
    }

    @Override // io.dcloud.common.DHInterface.ISysEventListener
    public boolean onExecute(ISysEventListener.SysEventType sysEventType, Object obj) {
        return false;
    }

    /* JADX INFO: renamed from: a */
    private String m5888a(IApp iApp, float f) {
        int i = iApp.getInt(0);
        int i2 = iApp.getInt(2);
        JSONObject jSONObject = new JSONObject();
        try {
            jSONObject.put("width", i);
            jSONObject.put("height", i2);
            jSONObject.put("resolutionWidth", i / f);
            jSONObject.put("resolutionHeight", i2 / f);
        } catch (JSONException e) {
            e.printStackTrace();
        }
        return jSONObject.toString();
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Removed duplicated region for block: B:19:0x0044  */
    /* JADX INFO: renamed from: a */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public void m5890a(IWebview iWebview, String str, String str2, String str3) {
        byte b;
        String[] strArrSplit = str3.split("\\|");
        try {
            int iHashCode = str.hashCode();
            if (iHashCode != -75727471) {
                if (iHashCode != -75310397) {
                    b = (iHashCode == -75101860 && str.equals("getVAID")) ? (byte) 1 : (byte) -1;
                } else if (str.equals("getOAID")) {
                    b = 0;
                }
            } else if (str.equals("getAAID")) {
                b = 2;
            }
            if (b == 0) {
                JSUtil.execCallback(iWebview, str2, new JSONObject("{'oaid':'" + (strArrSplit.length > 0 ? strArrSplit[0] : "") + "'}"), JSUtil.f5263OK, false);
                return;
            }
            if (b == 1) {
                JSUtil.execCallback(iWebview, str2, new JSONObject("{'vaid':'" + (strArrSplit.length > 1 ? strArrSplit[1] : "") + "'}"), JSUtil.f5263OK, false);
                return;
            }
            if (b != 2) {
                return;
            }
            JSUtil.execCallback(iWebview, str2, new JSONObject("{'aaid':'" + (strArrSplit.length > 2 ? strArrSplit[2] : "") + "'}"), JSUtil.f5263OK, false);
        } catch (Exception e) {
            Deprecated_JSUtil.execCallback(iWebview, str2, DOMException.toJSON(401, e.getMessage()), JSUtil.ERROR, true, false);
        }
    }

    /* JADX INFO: renamed from: a */
    private int m5887a(Activity activity) {
        int i;
        float f = activity.getWindow().getAttributes().screenBrightness;
        if (f < 0.0f) {
            ContentResolver contentResolver = activity.getContentResolver();
            try {
                int integer = activity.getResources().getInteger(activity.getResources().getIdentifier("config_screenBrightnessSettingMaximum", "integer", WXEnvironment.f4644OS));
                int i2 = Settings.System.getInt(contentResolver, "screen_brightness", 125);
                if (integer <= 255) {
                    if (i2 >= 0) {
                        return i2;
                    }
                    return 125;
                }
                f = i2 / integer;
                if (f <= 0.0f) {
                    return 125;
                }
                i = f5599a;
            } catch (Exception e) {
                e.printStackTrace();
                return 125;
            }
        } else {
            i = f5599a;
        }
        return (int) (f * i);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: a */
    public void m5889a(IWebview iWebview, float f) {
        Window window = iWebview.getActivity().getWindow();
        WindowManager.LayoutParams attributes = window.getAttributes();
        if (f <= 1.0f && f > 0.0f) {
            attributes.screenBrightness = f;
        } else {
            attributes.screenBrightness = -1.0f;
        }
        if (f == -1.0f) {
            attributes.screenBrightness = -1.0f;
            window.setAttributes(attributes);
        } else {
            if (f > 1.0f || f <= 0.0f) {
                return;
            }
            attributes.screenBrightness = f;
            window.setAttributes(attributes);
        }
    }

    /* JADX INFO: renamed from: a */
    protected void m5894a(IWebview iWebview, String str, boolean z) {
        iWebview.getActivity().startActivity(new Intent(!z ? "android.intent.action.CALL" : "android.intent.action.DIAL", Uri.parse("tel:" + str)));
    }
}
