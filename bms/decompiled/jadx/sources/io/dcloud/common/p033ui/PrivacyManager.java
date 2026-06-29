package io.dcloud.common.p033ui;

import android.app.Activity;
import android.content.Context;
import android.content.SharedPreferences;
import android.text.TextUtils;
import android.util.Log;
import android.util.Pair;
import com.alibaba.fastjson.JSONObject;
import com.taobao.weex.performance.WXInstanceApm;
import io.dcloud.PdrR;
import io.dcloud.base.C1853R;
import io.dcloud.common.adapter.util.AndroidResources;
import io.dcloud.common.adapter.util.C1955SP;
import io.dcloud.common.p033ui.C1995a;
import io.dcloud.common.p033ui.Info.AndroidPrivacyResponse;
import io.dcloud.common.util.AppRuntime;
import io.dcloud.common.util.BaseInfo;
import io.dcloud.common.util.PdrUtil;
import io.dcloud.common.util.TitleNViewUtil;
import io.dcloud.common.util.language.LanguageUtil;
import io.dcloud.feature.internal.sdk.SDK;
import io.dcloud.p093js.map.amap.util.AMapUtil;
import java.io.BufferedReader;
import java.io.File;
import java.io.FileReader;
import java.io.IOException;
import java.io.InputStream;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.function.Consumer;

/* JADX INFO: loaded from: classes.dex */
public class PrivacyManager {

    /* JADX INFO: renamed from: a */
    private static PrivacyManager f5203a;

    /* JADX INFO: renamed from: b */
    private List<Pair<String, InterfaceC1994c>> f5204b = new ArrayList();

    /* JADX INFO: renamed from: c */
    private AndroidPrivacyResponse f5205c = new AndroidPrivacyResponse();

    /* JADX INFO: renamed from: d */
    private boolean f5206d = false;

    /* JADX INFO: renamed from: e */
    public boolean f5207e = false;

    /* JADX INFO: renamed from: f */
    private C1995a f5208f;

    /* JADX INFO: renamed from: io.dcloud.common.ui.PrivacyManager$b */
    public interface InterfaceC1993b {
        /* JADX INFO: renamed from: a */
        void mo5232a();

        /* JADX INFO: renamed from: a */
        void mo5233a(AndroidPrivacyResponse androidPrivacyResponse);

        /* JADX INFO: renamed from: a */
        void mo5234a(String str);

        /* JADX INFO: renamed from: b */
        void mo5235b(AndroidPrivacyResponse androidPrivacyResponse);
    }

    /* JADX INFO: renamed from: io.dcloud.common.ui.PrivacyManager$c */
    @FunctionalInterface
    public interface InterfaceC1994c {
        /* JADX INFO: renamed from: a */
        void m5562a(Boolean bool);
    }

    private PrivacyManager() {
    }

    public static boolean isDebugMode() {
        Class<?> cls;
        try {
            cls = Class.forName("io.dcloud.common.util.net.http.LocalServer2");
        } catch (ClassNotFoundException unused) {
            cls = null;
        }
        return cls != null;
    }

    public boolean getIsAppAsset() {
        return this.f5207e;
    }

    public void init(Context context) {
        init(context, null);
    }

    public void registerPrivacyAgreeListener(String str, InterfaceC1994c interfaceC1994c) {
        this.f5204b.add(new Pair<>(str, interfaceC1994c));
    }

    public void resetPrivacyLocalConfig(Context context) {
        context.getSharedPreferences("privacy_config_uni_sp_file", 0).edit().putString("privacy_config_version_uni_current_key", "").commit();
        C1955SP.setBundleData(context, "pdr", "scok", WXInstanceApm.VALUE_ERROR_CODE_DEFAULT);
        this.f5204b.forEach(new Consumer() { // from class: io.dcloud.common.ui.PrivacyManager$$ExternalSyntheticLambda1
            @Override // java.util.function.Consumer
            public final void accept(Object obj) {
                PrivacyManager.m5557a((Pair) obj);
            }
        });
    }

    public void restartPrivacyDialogIfNeed(Activity activity) {
        C1995a c1995a = this.f5208f;
        if (c1995a == null || !c1995a.m5580d()) {
            return;
        }
        InterfaceC1993b interfaceC1993bM5578b = this.f5208f.m5578b();
        boolean zM5579c = this.f5208f.m5579c();
        this.f5208f.m5573a();
        this.f5208f = null;
        showPrivacyDialog(activity, interfaceC1993bM5578b, zM5579c, true);
    }

    public void setAgreePrivacy(Context context, final boolean z) {
        C1955SP.setBundleData(context, "pdr", "scok", z ? "1" : WXInstanceApm.VALUE_ERROR_CODE_DEFAULT);
        this.f5204b.forEach(new Consumer() { // from class: io.dcloud.common.ui.PrivacyManager$$ExternalSyntheticLambda2
            @Override // java.util.function.Consumer
            public final void accept(Object obj) {
                PrivacyManager.m5558a(z, (Pair) obj);
            }
        });
    }

    public void showPrivacyDialog(Activity activity, InterfaceC1993b interfaceC1993b, boolean z, boolean z2) {
        if (!m5559a(activity)) {
            interfaceC1993b.mo5234a(this.f5205c.prompt);
            return;
        }
        C1992a c1992a = new C1992a(activity, interfaceC1993b);
        C1995a c1995a = this.f5208f;
        if (c1995a != null) {
            c1995a.m5573a();
            this.f5208f = null;
        }
        if (z) {
            C1995a c1995a2 = new C1995a(activity);
            this.f5208f = c1995a2;
            c1995a2.m5576a(interfaceC1993b);
            this.f5208f.m5577a(true);
            this.f5208f.m5575a(this.f5205c, true, (C1995a.d) c1992a);
            this.f5208f.m5574a(C1853R.layout.dcloud_custom_privacy_second_dialog_layout);
            this.f5208f.m5581e();
            return;
        }
        C1995a c1995a3 = new C1995a(activity);
        this.f5208f = c1995a3;
        c1995a3.m5576a(interfaceC1993b);
        this.f5208f.m5577a(false);
        this.f5208f.m5574a(C1853R.layout.dcloud_custom_privacy_dialog_layout);
        this.f5208f.m5575a(this.f5205c, false, (C1995a.d) c1992a);
        this.f5208f.m5581e();
    }

    public void unRegisterPrivacyAgreeAllListener() {
        this.f5204b.clear();
    }

    public void unRegisterPrivacyAgreeListener(String str) {
        Iterator<Pair<String, InterfaceC1994c>> it = this.f5204b.iterator();
        while (it.hasNext()) {
            if (it.next().first.equals(str)) {
                it.remove();
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: a */
    public static /* synthetic */ void m5557a(Pair pair) {
        ((InterfaceC1994c) pair.second).m5562a(Boolean.FALSE);
    }

    public static PrivacyManager getInstance() {
        if (f5203a == null) {
            f5203a = new PrivacyManager();
        }
        return f5203a;
    }

    public boolean isPrivacyAllRight(Context context) {
        if (!this.f5206d) {
            init(context);
        }
        String str = this.f5205c.prompt;
        String bundleData = C1955SP.getBundleData(context, "pdr", "scok");
        return (PdrUtil.isEmpty(bundleData) || !bundleData.equals("1")) && !PdrUtil.isEmpty(str) && str.equalsIgnoreCase("template");
    }

    public boolean isPrivacyVersionChange(Context context) {
        this.f5206d = false;
        init(context);
        return (SDK.isUniMPSDK() || !"template".equals(this.f5205c.prompt) || context.getSharedPreferences("privacy_config_uni_sp_file", 0).getString("privacy_config_version_uni_current_key", "").equals(this.f5205c.version)) ? false : true;
    }

    public void reInit(Context context, JSONObject jSONObject) throws Throwable {
        if (jSONObject != null) {
            this.f5206d = false;
            init(context, jSONObject);
        } else {
            this.f5206d = false;
            init(context, null);
        }
    }

    /* JADX INFO: renamed from: a */
    private static String m5556a(String str) throws Throwable {
        File file = new File(str);
        StringBuffer stringBuffer = new StringBuffer();
        BufferedReader bufferedReader = null;
        try {
            try {
                BufferedReader bufferedReader2 = new BufferedReader(new FileReader(file));
                while (true) {
                    try {
                        String line = bufferedReader2.readLine();
                        if (line == null) {
                            break;
                        }
                        stringBuffer.append(line);
                    } catch (IOException e) {
                        e = e;
                        bufferedReader = bufferedReader2;
                        e.printStackTrace();
                        if (bufferedReader != null) {
                            try {
                                bufferedReader.close();
                            } catch (IOException e2) {
                                e2.printStackTrace();
                            }
                        }
                        return stringBuffer.toString();
                    } catch (Throwable th) {
                        th = th;
                        bufferedReader = bufferedReader2;
                        if (bufferedReader != null) {
                            try {
                                bufferedReader.close();
                            } catch (IOException e3) {
                                e3.printStackTrace();
                            }
                        }
                        throw th;
                    }
                }
                bufferedReader2.close();
                String string = stringBuffer.toString();
                try {
                    bufferedReader2.close();
                } catch (IOException e4) {
                    e4.printStackTrace();
                }
                return string;
            } catch (IOException e5) {
                e = e5;
            }
        } catch (Throwable th2) {
            th = th2;
        }
    }

    /* JADX INFO: renamed from: io.dcloud.common.ui.PrivacyManager$a */
    class C1992a implements C1995a.d {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ Activity f5209a;

        /* JADX INFO: renamed from: b */
        final /* synthetic */ InterfaceC1993b f5210b;

        C1992a(Activity activity, InterfaceC1993b interfaceC1993b) {
            this.f5209a = activity;
            this.f5210b = interfaceC1993b;
        }

        @Override // io.dcloud.common.p033ui.C1995a.d
        /* JADX INFO: renamed from: a */
        public void mo5561a(String str) {
            this.f5209a.getSharedPreferences("privacy_config_uni_sp_file", 0).edit().putString("privacy_config_version_uni_current_key", str).apply();
            C1955SP.setBundleData(this.f5209a, "pdr", "scok", "1");
            this.f5210b.mo5232a();
        }

        @Override // io.dcloud.common.p033ui.C1995a.d
        public void onCancel() {
            C1955SP.setBundleData(this.f5209a, "pdr", "scok", WXInstanceApm.VALUE_ERROR_CODE_DEFAULT);
            this.f5210b.mo5235b(PrivacyManager.this.f5205c);
            this.f5209a.getSharedPreferences("privacy_config_uni_sp_file", 0).edit().putInt("privacy_config_choose_disagree_uni_current_key", 1).apply();
        }

        @Override // io.dcloud.common.p033ui.C1995a.d
        /* JADX INFO: renamed from: a */
        public void mo5560a() {
            C1955SP.setBundleData(this.f5209a, "pdr", "scok", WXInstanceApm.VALUE_ERROR_CODE_DEFAULT);
            this.f5210b.mo5233a(PrivacyManager.this.f5205c);
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:39:0x00fc  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public void init(Context context, JSONObject jSONObject) throws Throwable {
        int i;
        int i2;
        int i3;
        int i4;
        int i5;
        int i6;
        int i7;
        int i8;
        if (this.f5206d) {
            return;
        }
        this.f5207e = AppRuntime.isAppResourcesInAssetsPath(context, "");
        String str = BaseInfo.sCacheFsAppsPath;
        String str2 = BaseInfo.sDefaultBootApp + "/www/androidPrivacy.json";
        if (jSONObject == null) {
            Object obj = null;
            if (!this.f5207e) {
                File file = new File(str + str2);
                if (file.exists()) {
                    String strM5556a = m5556a(file.getPath());
                    try {
                        Object object = JSONObject.parseObject(strM5556a, (Class<Object>) AndroidPrivacyResponse.class);
                        jSONObject = JSONObject.parseObject(strM5556a);
                        obj = object;
                    } catch (Exception unused) {
                        Log.e("uniapp", "privacy json format error");
                        jSONObject = null;
                    }
                    if (obj instanceof AndroidPrivacyResponse) {
                        this.f5205c = (AndroidPrivacyResponse) obj;
                    } else {
                        this.f5205c = new AndroidPrivacyResponse();
                    }
                } else {
                    if (!new File(str + BaseInfo.sDefaultBootApp).exists()) {
                        String strM5555a = m5555a(context, "apps/" + str2);
                        if (TextUtils.isEmpty(strM5555a)) {
                            jSONObject = null;
                        } else {
                            try {
                                Object object2 = JSONObject.parseObject(strM5555a, (Class<Object>) AndroidPrivacyResponse.class);
                                jSONObject = JSONObject.parseObject(strM5555a);
                                obj = object2;
                            } catch (Exception unused2) {
                                jSONObject = null;
                            }
                            if (obj instanceof AndroidPrivacyResponse) {
                                this.f5205c = (AndroidPrivacyResponse) obj;
                            } else {
                                this.f5205c = new AndroidPrivacyResponse();
                            }
                        }
                    }
                }
            } else {
                String strM5555a2 = m5555a(context, "apps/" + str2);
                if (!TextUtils.isEmpty(strM5555a2)) {
                    try {
                        Object object3 = JSONObject.parseObject(strM5555a2, (Class<Object>) AndroidPrivacyResponse.class);
                        jSONObject = JSONObject.parseObject(strM5555a2);
                        obj = object3;
                    } catch (Exception unused3) {
                        Log.e("uniapp", "privacy json format error");
                        jSONObject = null;
                    }
                    if (obj instanceof AndroidPrivacyResponse) {
                        this.f5205c = (AndroidPrivacyResponse) obj;
                    } else {
                        this.f5205c = new AndroidPrivacyResponse();
                    }
                }
            }
        }
        if (jSONObject == null) {
            jSONObject = new JSONObject();
        }
        if (this.f5205c == null) {
            this.f5205c = new AndroidPrivacyResponse();
        }
        AndroidPrivacyResponse androidPrivacyResponse = this.f5205c;
        if (androidPrivacyResponse.second == null) {
            androidPrivacyResponse.second = new AndroidPrivacyResponse.SecondDTO();
        }
        AndroidPrivacyResponse androidPrivacyResponse2 = this.f5205c;
        if (androidPrivacyResponse2.styles == null) {
            androidPrivacyResponse2.styles = new AndroidPrivacyResponse.StylesDTO();
        }
        AndroidPrivacyResponse.StylesDTO stylesDTO = this.f5205c.styles;
        if (stylesDTO.title == null) {
            stylesDTO.title = new AndroidPrivacyResponse.StylesDTO.TitleDTO();
        }
        AndroidPrivacyResponse.StylesDTO stylesDTO2 = this.f5205c.styles;
        if (stylesDTO2.buttonRefuse == null) {
            stylesDTO2.buttonRefuse = new AndroidPrivacyResponse.StylesDTO.ButtonRefuseDTO();
        }
        AndroidPrivacyResponse.StylesDTO stylesDTO3 = this.f5205c.styles;
        if (stylesDTO3.buttonAccept == null) {
            stylesDTO3.buttonAccept = new AndroidPrivacyResponse.StylesDTO.ButtonAcceptDTO();
        }
        JSONObject jSONObject2 = jSONObject.getJSONObject("titleLocales");
        if (jSONObject2 != null) {
            AndroidPrivacyResponse androidPrivacyResponse3 = this.f5205c;
            androidPrivacyResponse3.title = LanguageUtil.getString(jSONObject2, androidPrivacyResponse3.title);
        }
        JSONObject jSONObject3 = jSONObject.getJSONObject("messageLocales");
        if (jSONObject3 != null) {
            AndroidPrivacyResponse androidPrivacyResponse4 = this.f5205c;
            androidPrivacyResponse4.message = LanguageUtil.getString(jSONObject3, androidPrivacyResponse4.message);
        }
        JSONObject jSONObject4 = jSONObject.getJSONObject("buttonAcceptLocales");
        if (jSONObject4 != null) {
            AndroidPrivacyResponse androidPrivacyResponse5 = this.f5205c;
            androidPrivacyResponse5.buttonAccept = LanguageUtil.getString(jSONObject4, androidPrivacyResponse5.buttonAccept);
        }
        JSONObject jSONObject5 = jSONObject.getJSONObject("buttonRefuseLocales");
        if (jSONObject5 != null) {
            AndroidPrivacyResponse androidPrivacyResponse6 = this.f5205c;
            androidPrivacyResponse6.buttonRefuse = LanguageUtil.getString(jSONObject5, androidPrivacyResponse6.buttonRefuse);
        }
        JSONObject jSONObject6 = jSONObject.getJSONObject("second");
        if (jSONObject6 != null) {
            JSONObject jSONObject7 = jSONObject6.getJSONObject("titleLocales");
            if (jSONObject7 != null) {
                AndroidPrivacyResponse.SecondDTO secondDTO = this.f5205c.second;
                secondDTO.title = LanguageUtil.getString(jSONObject7, secondDTO.title);
            }
            JSONObject jSONObject8 = jSONObject6.getJSONObject("messageLocales");
            if (jSONObject8 != null) {
                AndroidPrivacyResponse.SecondDTO secondDTO2 = this.f5205c.second;
                secondDTO2.message = LanguageUtil.getString(jSONObject8, secondDTO2.message);
            }
            JSONObject jSONObject9 = jSONObject6.getJSONObject("buttonAcceptLocales");
            if (jSONObject9 != null) {
                AndroidPrivacyResponse.SecondDTO secondDTO3 = this.f5205c.second;
                secondDTO3.buttonAccept = LanguageUtil.getString(jSONObject9, secondDTO3.buttonAccept);
            }
            JSONObject jSONObject10 = jSONObject6.getJSONObject("buttonRefuseLocales");
            if (jSONObject10 != null) {
                AndroidPrivacyResponse.SecondDTO secondDTO4 = this.f5205c.second;
                secondDTO4.buttonRefuse = LanguageUtil.getString(jSONObject10, secondDTO4.buttonRefuse);
            }
        }
        if (TextUtils.isEmpty(this.f5205c.version)) {
            this.f5205c.version = "emptyPrivacyVersion";
        }
        if (TextUtils.isEmpty(this.f5205c.prompt)) {
            String metaValue = AndroidResources.getMetaValue("DCLOUD_PRIVACY_PROMPT");
            if (metaValue == null) {
                metaValue = "";
            }
            this.f5205c.prompt = metaValue;
        }
        if (TextUtils.isEmpty(this.f5205c.title) && (i8 = PdrR.getInt(context, "string", "dcloud_privacy_prompt_title")) != 0) {
            String string = context.getString(i8);
            if (string == null) {
                string = "";
            }
            this.f5205c.title = string;
        }
        if (TextUtils.isEmpty(this.f5205c.message) && (i7 = PdrR.getInt(context, "string", "dcloud_privacy_prompt_message")) != 0) {
            String string2 = context.getString(i7);
            if (string2 == null) {
                string2 = "";
            }
            this.f5205c.message = string2;
        }
        if (TextUtils.isEmpty(this.f5205c.buttonAccept) && (i6 = PdrR.getInt(context, "string", "dcloud_privacy_prompt_accept_button_text")) != 0) {
            String string3 = context.getString(i6);
            if (string3 == null) {
                string3 = "";
            }
            this.f5205c.buttonAccept = string3;
        }
        if (TextUtils.isEmpty(this.f5205c.buttonRefuse) && (i5 = PdrR.getInt(context, "string", "dcloud_privacy_prompt_refuse_button_text")) != 0) {
            String string4 = context.getString(i5);
            if (string4 == null) {
                string4 = "";
            }
            this.f5205c.buttonRefuse = string4;
        }
        if (TextUtils.isEmpty(this.f5205c.second.message) && (i4 = PdrR.getInt(context, "string", "dcloud_second_privacy_prompt_message")) != 0) {
            String string5 = context.getString(i4);
            if (string5 == null) {
                string5 = "";
            }
            this.f5205c.second.message = string5;
        }
        if (TextUtils.isEmpty(this.f5205c.second.title) && (i3 = PdrR.getInt(context, "string", "dcloud_second_privacy_prompt_title")) != 0) {
            String string6 = context.getString(i3);
            if (string6 == null) {
                string6 = "";
            }
            this.f5205c.second.title = string6;
        }
        if (TextUtils.isEmpty(this.f5205c.second.buttonAccept) && (i2 = PdrR.getInt(context, "string", "dcloud_second_privacy_prompt_accept_button_text")) != 0) {
            String string7 = context.getString(i2);
            if (string7 == null) {
                string7 = "";
            }
            this.f5205c.second.buttonAccept = string7;
        }
        if (TextUtils.isEmpty(this.f5205c.second.buttonRefuse) && (i = PdrR.getInt(context, "string", "dcloud_second_privacy_prompt_refuse_button_text")) != 0) {
            String string8 = context.getString(i);
            this.f5205c.second.buttonRefuse = string8 != null ? string8 : "";
        }
        if (TextUtils.isEmpty(this.f5205c.styles.backgroundColor)) {
            this.f5205c.styles.backgroundColor = TitleNViewUtil.TRANSPARENT_BUTTON_TEXT_COLOR;
        }
        if (TextUtils.isEmpty(this.f5205c.styles.borderRadius)) {
            this.f5205c.styles.borderRadius = "10px";
        }
        if (TextUtils.isEmpty(this.f5205c.styles.title.color)) {
            this.f5205c.styles.title.color = AMapUtil.HtmlBlack;
        }
        if (TextUtils.isEmpty(this.f5205c.styles.buttonAccept.color)) {
            this.f5205c.styles.buttonAccept.color = AMapUtil.HtmlBlack;
        }
        if (TextUtils.isEmpty(this.f5205c.styles.buttonRefuse.color)) {
            this.f5205c.styles.buttonRefuse.color = AMapUtil.HtmlBlack;
        }
        if (TextUtils.isEmpty(this.f5205c.buttonAccept)) {
            this.f5205c.styles.buttonAccept.color = AMapUtil.HtmlBlack;
        }
        if (TextUtils.isEmpty(this.f5205c.styles.buttonRefuse.color)) {
            this.f5205c.styles.buttonRefuse.color = AMapUtil.HtmlBlack;
        }
        this.f5206d = true;
    }

    /* JADX INFO: renamed from: a */
    private static String m5555a(Context context, String str) {
        try {
            InputStream inputStreamOpen = context.getResources().getAssets().open(str);
            byte[] bArr = new byte[inputStreamOpen.available()];
            inputStreamOpen.read(bArr);
            return new String(bArr);
        } catch (Exception unused) {
            return "";
        }
    }

    /* JADX INFO: renamed from: a */
    private boolean m5559a(Context context) {
        SharedPreferences sharedPreferences = context.getSharedPreferences("privacy_config_uni_sp_file", 0);
        String string = sharedPreferences.getString("privacy_config_version_uni_current_key", "emptyPrivacyVersion");
        int i = sharedPreferences.getInt("privacy_config_choose_disagree_uni_current_key", 0);
        if (!string.equals(this.f5205c.version) && !"emptyPrivacyVersion".equals(string)) {
            sharedPreferences.edit().putInt("privacy_config_choose_disagree_uni_current_key", 0).apply();
            C1955SP.setBundleData(context, "pdr", "scok", "");
            if (!this.f5205c.prompt.equals("template")) {
                return false;
            }
            C1955SP.setBundleData(context, "pdr", "scok", WXInstanceApm.VALUE_ERROR_CODE_DEFAULT);
            return true;
        }
        if (this.f5205c.prompt.equals("template")) {
            AndroidPrivacyResponse.disagreeModeDTO disagreemodedto = this.f5205c.disagreeMode;
            if (((!disagreemodedto.support && !disagreemodedto.visitorEntry) || disagreemodedto.showAlways || i != 1) && !"1".equals(C1955SP.getBundleData(context, "pdr", "scok"))) {
                C1955SP.setBundleData(context, "pdr", "scok", WXInstanceApm.VALUE_ERROR_CODE_DEFAULT);
                return true;
            }
        }
        return false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: a */
    public static /* synthetic */ void m5558a(boolean z, Pair pair) {
        ((InterfaceC1994c) pair.second).m5562a(Boolean.valueOf(z));
    }
}
