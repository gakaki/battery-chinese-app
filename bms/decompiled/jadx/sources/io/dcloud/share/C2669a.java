package io.dcloud.share;

import android.app.Application;
import android.content.ContentValues;
import android.content.Context;
import android.content.Intent;
import android.content.res.Resources;
import android.database.Cursor;
import android.net.Uri;
import android.os.Build;
import android.provider.MediaStore;
import android.text.TextUtils;
import androidx.core.content.FileProvider;
import androidx.webkit.internal.AssetHelper;
import com.facebook.common.util.UriUtil;
import com.taobao.weex.p023el.parse.Operators;
import io.dcloud.application.DCloudApplication;
import io.dcloud.common.DHInterface.AbsMgr;
import io.dcloud.common.DHInterface.IMgr;
import io.dcloud.common.DHInterface.IWebview;
import io.dcloud.common.adapter.p028io.DHFile;
import io.dcloud.common.adapter.p029ui.AdaFrameItem;
import io.dcloud.common.adapter.util.DeviceInfo;
import io.dcloud.common.adapter.util.Logger;
import io.dcloud.common.constant.AbsoluteConst;
import io.dcloud.common.constant.DOMException;
import io.dcloud.common.util.AppRuntime;
import io.dcloud.common.util.Deprecated_JSUtil;
import io.dcloud.common.util.JSUtil;
import io.dcloud.common.util.PdrUtil;
import io.dcloud.common.util.StringUtil;
import java.io.File;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Map;
import org.json.JSONArray;
import org.json.JSONObject;

/* JADX INFO: renamed from: io.dcloud.share.a */
/* JADX INFO: loaded from: classes2.dex */
public class C2669a {

    /* JADX INFO: renamed from: a */
    private AbsMgr f7221a;

    /* JADX INFO: renamed from: c */
    private HashMap<String, ShareAuthorizeView> f7223c;

    /* JADX INFO: renamed from: e */
    private HashMap<String, String> f7225e;

    /* JADX INFO: renamed from: b */
    private HashMap<String, IFShareApi> f7222b = new HashMap<>();

    /* JADX INFO: renamed from: d */
    public ArrayList<Uri> f7224d = new ArrayList<>();

    protected C2669a(AbsMgr absMgr, String str) {
        this.f7221a = absMgr;
        this.f7225e = (HashMap) this.f7221a.processEvent(IMgr.MgrType.FeatureMgr, 4, str);
    }

    /* JADX INFO: renamed from: a */
    public String m7503a(IWebview iWebview, String str, String[] strArr) {
        AppRuntime.checkPrivacyComplianceAndPrompt(iWebview.getContext(), "Share-" + str);
        str.hashCode();
        str.hashCode();
        switch (str) {
            case "launchMiniProgram":
                String str2 = strArr[0];
                IFShareApi iFShareApi = this.f7222b.get(strArr[1]);
                if (!(iFShareApi instanceof IWeiXinFShareApi)) {
                    Deprecated_JSUtil.execCallback(iWebview, str2, StringUtil.format(DOMException.JSON_ERROR_INFO, -3, DOMException.MSG_NOT_SUPPORT), JSUtil.ERROR, true, false);
                    break;
                } else {
                    ((IWeiXinFShareApi) iFShareApi).launchMiniProgram(iWebview, strArr[2], str2);
                    break;
                }
                break;
            case "create":
                ShareAuthorizeView shareAuthorizeView = new ShareAuthorizeView(iWebview, strArr[1]);
                if (strArr[2] == null || !strArr[1].equals(AbsoluteConst.FALSE)) {
                    float scale = iWebview.getScale();
                    iWebview.addFrameItem(shareAuthorizeView, AdaFrameItem.LayoutParamsUtil.createLayoutParams((int) (Integer.parseInt(strArr[3]) * scale), (int) (Integer.parseInt(strArr[4]) * scale), (int) (Integer.parseInt(strArr[5]) * scale), (int) (Integer.parseInt(strArr[6]) * scale)));
                }
                this.f7223c.put(strArr[0], shareAuthorizeView);
                break;
            case "forbid":
                this.f7222b.get(strArr[0]).forbid(iWebview);
                break;
            case "setVisible":
                ShareAuthorizeView shareAuthorizeView2 = this.f7223c.get(strArr[0]);
                if (!Boolean.parseBoolean(strArr[1])) {
                    shareAuthorizeView2.setVisibility(8);
                    break;
                } else {
                    shareAuthorizeView2.setVisibility(0);
                    break;
                }
                break;
            case "getServices":
                Deprecated_JSUtil.execCallback(iWebview, strArr[0], m7501a(iWebview), 1, true, false);
                break;
            case "load":
                this.f7223c.get(strArr[0]).load(this, strArr[1]);
                break;
            case "send":
                IFShareApi iFShareApi2 = this.f7222b.get(strArr[1]);
                Application application = iWebview.getActivity().getApplication();
                if (application instanceof DCloudApplication) {
                    ((DCloudApplication) application).stopB2FOnce();
                }
                iFShareApi2.send(iWebview, strArr[0], strArr[2]);
                break;
            case "sendWithSystem":
                m7506a(iWebview, strArr[0], strArr[1]);
                break;
            case "openCustomerServiceChat":
                String str3 = strArr[0];
                IFShareApi iFShareApi3 = this.f7222b.get(strArr[1]);
                if (!(iFShareApi3 instanceof IWeiXinFShareApi)) {
                    Deprecated_JSUtil.execCallback(iWebview, str3, StringUtil.format(DOMException.JSON_ERROR_INFO, -3, DOMException.MSG_NOT_SUPPORT), JSUtil.ERROR, true, false);
                    break;
                } else {
                    ((IWeiXinFShareApi) iFShareApi3).openCustomerServiceChat(iWebview, strArr[2], str3);
                    break;
                }
                break;
            case "authorize":
                this.f7222b.get(strArr[1]).authorize(iWebview, strArr[0], strArr[2]);
                break;
        }
        return null;
    }

    /* JADX INFO: renamed from: a */
    public String m7504a(String str) {
        if (PdrUtil.isEquals(str, "sinaweibo")) {
            return this.f7225e.get("sina");
        }
        if (PdrUtil.isEquals(str, "tencentweibo")) {
            return this.f7225e.get("tencent");
        }
        return null;
    }

    /* JADX INFO: renamed from: a */
    private String m7501a(IWebview iWebview) {
        String str;
        Exception e;
        StringBuffer stringBuffer = new StringBuffer(Operators.ARRAY_START_STR);
        HashMap<String, String> map = this.f7225e;
        if (map != null && !map.isEmpty()) {
            String str2 = null;
            int i = 0;
            for (String str3 : this.f7225e.keySet()) {
                try {
                    IFShareApi iFShareApi = this.f7222b.get(str3);
                    if (iFShareApi == null) {
                        str = this.f7225e.get(str3);
                        try {
                            iFShareApi = (IFShareApi) Class.forName(str).newInstance();
                            iFShareApi.initConfig();
                            this.f7222b.put(iFShareApi.getId(), iFShareApi);
                            str2 = str;
                        } catch (Resources.NotFoundException unused) {
                            str2 = str;
                            Logger.m5246e("ShareApiManager getServices " + str2 + " is Not found!");
                        } catch (Exception e2) {
                            e = e2;
                            Logger.m5246e("ShareApiManager getServices " + str + " Exception =" + e);
                            str2 = str;
                        }
                    }
                    stringBuffer.append(iFShareApi.getJsonObject(iWebview));
                    if (i != this.f7222b.size()) {
                        stringBuffer.append(",");
                    }
                } catch (Resources.NotFoundException unused2) {
                } catch (Exception e3) {
                    str = str2;
                    e = e3;
                }
                i++;
            }
        }
        stringBuffer.append(Operators.ARRAY_END_STR);
        return stringBuffer.toString();
    }

    /* JADX INFO: renamed from: a */
    public void m7506a(IWebview iWebview, String str, String str2) {
        Uri uriFromFile;
        try {
            JSONObject jSONObject = new JSONObject(str2);
            String strOptString = jSONObject.optString(UriUtil.LOCAL_CONTENT_SCHEME);
            String strOptString2 = jSONObject.optString("title");
            String strOptString3 = jSONObject.optString("href");
            if (!TextUtils.isEmpty(strOptString3)) {
                strOptString = strOptString + "  " + strOptString3;
            }
            JSONArray jSONArrayOptJSONArray = jSONObject.optJSONArray("pictures");
            Intent intent = new Intent();
            if (!PdrUtil.isEmpty(jSONArrayOptJSONArray)) {
                ArrayList<Uri> arrayList = new ArrayList<>();
                for (int i = 0; i < jSONArrayOptJSONArray.length(); i++) {
                    String strConvert2AbsFullPath = iWebview.obtainApp().convert2AbsFullPath(iWebview.obtainFullUrl(), jSONArrayOptJSONArray.optString(i));
                    if (strConvert2AbsFullPath.startsWith(DeviceInfo.sPrivateDir)) {
                        String str3 = DeviceInfo.sPrivateExternalDir + strConvert2AbsFullPath.substring(DeviceInfo.sPrivateDir.length());
                        if (DHFile.copyFile(strConvert2AbsFullPath, str3, true, false) == 1) {
                            strConvert2AbsFullPath = str3;
                        }
                    }
                    if (Build.VERSION.SDK_INT >= 24) {
                        uriFromFile = m7502a(iWebview.getContext(), new File(strConvert2AbsFullPath), intent);
                    } else {
                        uriFromFile = Uri.fromFile(new File(strConvert2AbsFullPath));
                    }
                    arrayList.add(uriFromFile);
                }
                m7500a(intent, strOptString, strOptString2, arrayList);
            } else {
                m7500a(intent, strOptString, strOptString2, null);
            }
            Intent intentCreateChooser = Intent.createChooser(intent, "");
            intentCreateChooser.addFlags(1);
            iWebview.getActivity().startActivity(intentCreateChooser);
            Deprecated_JSUtil.execCallback(iWebview, str, "", JSUtil.f5263OK, false, false);
        } catch (Exception unused) {
            Deprecated_JSUtil.execCallback(iWebview, str, StringUtil.format(DOMException.JSON_ERROR_INFO, -99, DOMException.MSG_UNKNOWN_ERROR), JSUtil.ERROR, true, false);
        }
    }

    /* JADX INFO: renamed from: a */
    private Intent m7500a(Intent intent, String str, String str2, ArrayList<Uri> arrayList) {
        if (!PdrUtil.isEmpty(str)) {
            intent.putExtra("android.intent.extra.TEXT", str);
        }
        if (!PdrUtil.isEmpty(str2)) {
            intent.putExtra("android.intent.extra.SUBJECT", str2);
        }
        if (!PdrUtil.isEmpty(arrayList) && arrayList.size() > 0) {
            intent.setType("image/*");
            if (arrayList.size() > 1) {
                intent.setAction("android.intent.action.SEND_MULTIPLE");
                intent.putParcelableArrayListExtra("android.intent.extra.STREAM", arrayList);
            } else {
                intent.setAction("android.intent.action.SEND");
                intent.putExtra("android.intent.extra.STREAM", arrayList.get(0));
            }
        } else {
            intent.setAction("android.intent.action.SEND");
            intent.setType(AssetHelper.DEFAULT_MIME_TYPE);
        }
        return intent;
    }

    /* JADX INFO: renamed from: a */
    public Uri m7502a(Context context, File file, Intent intent) {
        String absolutePath = file.getAbsolutePath();
        Cursor cursorQuery = context.getContentResolver().query(MediaStore.Images.Media.EXTERNAL_CONTENT_URI, new String[]{"_id"}, "_data=? ", new String[]{absolutePath}, null);
        Uri uriForFile = null;
        if (cursorQuery != null) {
            if (cursorQuery.moveToFirst()) {
                int i = cursorQuery.getInt(cursorQuery.getColumnIndex("_id"));
                uriForFile = Uri.withAppendedPath(Uri.parse("content://media/external/images/media"), "" + i);
            }
            cursorQuery.close();
        }
        if (uriForFile == null) {
            uriForFile = FileProvider.getUriForFile(context, context.getPackageName() + ".dc.fileprovider", file);
        }
        if (uriForFile != null) {
            return uriForFile;
        }
        ContentValues contentValues = new ContentValues();
        contentValues.put("_data", absolutePath);
        return context.getContentResolver().insert(MediaStore.Images.Media.EXTERNAL_CONTENT_URI, contentValues);
    }

    /* JADX INFO: renamed from: a */
    public void m7505a() {
        HashMap<String, IFShareApi> map = this.f7222b;
        if (map != null) {
            Iterator<Map.Entry<String, IFShareApi>> it = map.entrySet().iterator();
            while (it.hasNext()) {
                it.next().getValue().dispose();
            }
        }
        HashMap<String, ShareAuthorizeView> map2 = this.f7223c;
        if (map2 != null) {
            Iterator<Map.Entry<String, ShareAuthorizeView>> it2 = map2.entrySet().iterator();
            while (it2.hasNext()) {
                it2.next().getValue().dispose();
            }
        }
        HashMap<String, String> map3 = this.f7225e;
        if (map3 != null) {
            map3.clear();
        }
        HashMap<String, IFShareApi> map4 = this.f7222b;
        if (map4 != null) {
            map4.clear();
        }
        HashMap<String, ShareAuthorizeView> map5 = this.f7223c;
        if (map5 != null) {
            map5.clear();
        }
    }
}
