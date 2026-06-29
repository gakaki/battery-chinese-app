package com.google.zxing.client.result;

import com.google.zxing.Result;
import com.huawei.hms.push.constant.RemoteMessageConst;
import com.taobao.accs.AccsState;
import com.xiaomi.mipush.sdk.Constants;
import java.util.Map;
import java.util.regex.Pattern;
import org.android.agoo.common.AgooConstants;

/* JADX INFO: loaded from: classes2.dex */
public final class EmailAddressResultParser extends ResultParser {
    private static final Pattern COMMA = Pattern.compile(Constants.ACCEPT_TIME_SEPARATOR_SP);

    @Override // com.google.zxing.client.result.ResultParser
    public EmailAddressParsedResult parse(Result result) {
        String[] strArr;
        String[] strArr2;
        String[] strArr3;
        String str;
        String str2;
        String str3;
        String massagedText = getMassagedText(result);
        if (massagedText.startsWith("mailto:") || massagedText.startsWith("MAILTO:")) {
            String strSubstring = massagedText.substring(7);
            int iIndexOf = strSubstring.indexOf(63);
            if (iIndexOf >= 0) {
                strSubstring = strSubstring.substring(0, iIndexOf);
            }
            String strUrlDecode = urlDecode(strSubstring);
            String[] strArrSplit = !strUrlDecode.isEmpty() ? COMMA.split(strUrlDecode) : null;
            Map<String, String> nameValuePairs = parseNameValuePairs(massagedText);
            if (nameValuePairs != null) {
                if (strArrSplit == null && (str3 = nameValuePairs.get(RemoteMessageConst.TO)) != null) {
                    strArrSplit = COMMA.split(str3);
                }
                String str4 = nameValuePairs.get(AccsState.CONNECTION_CHANGE);
                String[] strArrSplit2 = str4 != null ? COMMA.split(str4) : null;
                String str5 = nameValuePairs.get("bcc");
                String[] strArrSplit3 = str5 != null ? COMMA.split(str5) : null;
                String str6 = nameValuePairs.get("subject");
                str2 = nameValuePairs.get(AgooConstants.MESSAGE_BODY);
                strArr = strArrSplit;
                strArr3 = strArrSplit3;
                strArr2 = strArrSplit2;
                str = str6;
            } else {
                strArr = strArrSplit;
                strArr2 = null;
                strArr3 = null;
                str = null;
                str2 = null;
            }
            return new EmailAddressParsedResult(strArr, strArr2, strArr3, str, str2);
        }
        if (EmailDoCoMoResultParser.isBasicallyValidEmailAddress(massagedText)) {
            return new EmailAddressParsedResult(massagedText);
        }
        return null;
    }
}
