package io.dcloud.feature.weex.adapter;

import android.net.Uri;
import android.text.TextUtils;
import com.taobao.weex.WXSDKInstance;
import com.taobao.weex.adapter.URIAdapter;
import io.dcloud.common.DHInterface.IWebview;
import io.dcloud.common.adapter.util.DeviceInfo;
import io.dcloud.common.util.PdrUtil;
import io.dcloud.feature.uniapp.adapter.AbsURIAdapter;
import io.dcloud.feature.weex.WeexInstanceMgr;

/* JADX INFO: loaded from: classes2.dex */
public class PlusUriAdapter implements URIAdapter {
    private String standardizedURL(String str, String str2) {
        if (str2.startsWith("./")) {
            str2 = str2.substring(2);
            int iLastIndexOf = str.lastIndexOf(47);
            if (iLastIndexOf >= 0) {
                return str.substring(0, iLastIndexOf + 1) + str2;
            }
        }
        int iIndexOf = str2.indexOf("../");
        int iLastIndexOf2 = str.lastIndexOf(47);
        if (iLastIndexOf2 <= -1) {
            return str2;
        }
        String strSubstring = str.substring(0, iLastIndexOf2);
        while (iIndexOf > -1) {
            str2 = str2.substring(3);
            strSubstring = strSubstring.substring(0, strSubstring.lastIndexOf(47));
            iIndexOf = str2.indexOf("../");
        }
        return strSubstring + '/' + str2;
    }

    /* JADX WARN: Removed duplicated region for block: B:33:0x009c  */
    @Override // io.dcloud.feature.uniapp.adapter.AbsURIAdapter
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public Uri rewrite(WXSDKInstance wXSDKInstance, String str, Uri uri) {
        String strStandardizedURL;
        StringBuilder sb;
        if (!TextUtils.isEmpty(wXSDKInstance.getBundleUrl()) && !PdrUtil.isEmpty(uri)) {
            String bundleUrl = wXSDKInstance.getBundleUrl();
            String string = uri.toString();
            if (uri.isRelative()) {
                if (uri.getEncodedPath().length() == 0) {
                    return Uri.parse(bundleUrl);
                }
                IWebview iWebviewFindWebview = WeexInstanceMgr.self().findWebview(wXSDKInstance);
                if (iWebviewFindWebview != null) {
                    byte bObtainRunningAppMode = iWebviewFindWebview.obtainApp().obtainRunningAppMode();
                    if (string.startsWith("/storage") || bObtainRunningAppMode != 1) {
                        strStandardizedURL = iWebviewFindWebview.obtainApp().convert2WebviewFullPath(bundleUrl, string);
                    } else {
                        String strConvert2AbsFullPath = iWebviewFindWebview.obtainApp().convert2AbsFullPath(bundleUrl, string);
                        if ("web".equals(str)) {
                            strConvert2AbsFullPath = iWebviewFindWebview.obtainApp().convert2WebviewFullPath(bundleUrl, string);
                        }
                        if (!strConvert2AbsFullPath.startsWith("/storage/")) {
                            if (strConvert2AbsFullPath.startsWith("/")) {
                                strConvert2AbsFullPath = strConvert2AbsFullPath.substring(1, strConvert2AbsFullPath.length());
                            }
                            StringBuilder sb2 = str.equals(AbsURIAdapter.FONT) ? new StringBuilder("local:///") : new StringBuilder("asset:///");
                            sb2.append(strConvert2AbsFullPath);
                            strStandardizedURL = sb2.toString();
                        }
                    }
                } else {
                    strStandardizedURL = standardizedURL(bundleUrl, string);
                }
                if (!bundleUrl.startsWith("/storage")) {
                    if (bundleUrl.startsWith("storage")) {
                        sb = new StringBuilder("file:///");
                    }
                    return Uri.parse(strStandardizedURL);
                }
                sb = new StringBuilder(DeviceInfo.FILE_PROTOCOL);
                sb.append(strStandardizedURL);
                strStandardizedURL = sb.toString();
                return Uri.parse(strStandardizedURL);
            }
        }
        return uri;
    }

    @Override // io.dcloud.feature.uniapp.adapter.AbsURIAdapter
    public Uri rewrite(String str, String str2, Uri uri) {
        return uri.isRelative() ? uri.getEncodedPath().length() == 0 ? Uri.parse(str) : Uri.parse(standardizedURL(str, uri.toString())) : uri;
    }
}
