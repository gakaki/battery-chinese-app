package com.dcloud.zxing2.client.result;

import com.amap.api.maps.model.amap3dmodeltile.AMap3DTileBuildType;
import com.dcloud.zxing2.BarcodeFormat;
import com.dcloud.zxing2.Result;
import com.taobao.weex.p023el.parse.Operators;
import java.util.HashMap;
import org.mozilla.universalchardet.prober.HebrewProber;

/* JADX INFO: loaded from: classes.dex */
public final class ExpandedProductResultParser extends ResultParser {
    private static String findAIvalue(int i, String str) {
        if (str.charAt(i) != '(') {
            return null;
        }
        String strSubstring = str.substring(i + 1);
        StringBuilder sb = new StringBuilder();
        for (int i2 = 0; i2 < strSubstring.length(); i2++) {
            char cCharAt = strSubstring.charAt(i2);
            if (cCharAt == ')') {
                return sb.toString();
            }
            if (cCharAt < '0' || cCharAt > '9') {
                return null;
            }
            sb.append(cCharAt);
        }
        return sb.toString();
    }

    private static String findValue(int i, String str) {
        StringBuilder sb = new StringBuilder();
        String strSubstring = str.substring(i);
        for (int i2 = 0; i2 < strSubstring.length(); i2++) {
            char cCharAt = strSubstring.charAt(i2);
            if (cCharAt != '(') {
                sb.append(cCharAt);
            } else {
                if (findAIvalue(i2, strSubstring) != null) {
                    break;
                }
                sb.append(Operators.BRACKET_START);
            }
        }
        return sb.toString();
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    /* JADX WARN: Removed duplicated region for block: B:13:0x0052  */
    @Override // com.dcloud.zxing2.client.result.ResultParser
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public ExpandedProductParsedResult parse(Result result) {
        String strSubstring;
        String str;
        ExpandedProductParsedResult expandedProductParsedResult = null;
        if (result.getBarcodeFormat() != BarcodeFormat.RSS_EXPANDED) {
            return null;
        }
        String massagedText = ResultParser.getMassagedText(result);
        HashMap map = new HashMap();
        String str2 = null;
        String str3 = null;
        String str4 = null;
        String str5 = null;
        String str6 = null;
        String str7 = null;
        String str8 = null;
        String str9 = null;
        String str10 = null;
        String str11 = null;
        String str12 = null;
        String strSubstring2 = null;
        String strSubstring3 = null;
        int i = 0;
        while (i < massagedText.length()) {
            String strFindAIvalue = findAIvalue(i, massagedText);
            if (strFindAIvalue == null) {
                return expandedProductParsedResult;
            }
            byte b = 2;
            int length = i + strFindAIvalue.length() + 2;
            String strFindValue = findValue(length, massagedText);
            int length2 = length + strFindValue.length();
            strFindAIvalue.hashCode();
            switch (strFindAIvalue.hashCode()) {
                case 1536:
                    b = !strFindAIvalue.equals("00") ? (byte) -1 : (byte) 0;
                    break;
                case 1537:
                    if (strFindAIvalue.equals("01")) {
                        b = 1;
                        break;
                    }
                    break;
                case 1567:
                    if (!strFindAIvalue.equals("10")) {
                    }
                    break;
                case 1568:
                    if (strFindAIvalue.equals("11")) {
                        b = 3;
                        break;
                    }
                    break;
                case 1570:
                    if (strFindAIvalue.equals("13")) {
                        b = 4;
                        break;
                    }
                    break;
                case 1572:
                    if (strFindAIvalue.equals("15")) {
                        b = 5;
                        break;
                    }
                    break;
                case 1574:
                    if (strFindAIvalue.equals("17")) {
                        b = 6;
                        break;
                    }
                    break;
                case 1567966:
                    if (strFindAIvalue.equals(AMap3DTileBuildType.TRAFFIC_BUILDING)) {
                        b = 7;
                        break;
                    }
                    break;
                case 1567967:
                    if (strFindAIvalue.equals(AMap3DTileBuildType.TRAIN_STATION)) {
                        b = 8;
                        break;
                    }
                    break;
                case 1567968:
                    if (strFindAIvalue.equals(AMap3DTileBuildType.COACH_STATION)) {
                        b = 9;
                        break;
                    }
                    break;
                case 1567969:
                    if (strFindAIvalue.equals(AMap3DTileBuildType.AIRPORT_TERMINAL)) {
                        b = 10;
                        break;
                    }
                    break;
                case 1567970:
                    if (strFindAIvalue.equals("3104")) {
                        b = 11;
                        break;
                    }
                    break;
                case 1567971:
                    if (strFindAIvalue.equals("3105")) {
                        b = 12;
                        break;
                    }
                    break;
                case 1567972:
                    if (strFindAIvalue.equals("3106")) {
                        b = 13;
                        break;
                    }
                    break;
                case 1567973:
                    if (strFindAIvalue.equals("3107")) {
                        b = 14;
                        break;
                    }
                    break;
                case 1567974:
                    if (strFindAIvalue.equals("3108")) {
                        b = 15;
                        break;
                    }
                    break;
                case 1567975:
                    if (strFindAIvalue.equals("3109")) {
                        b = 16;
                        break;
                    }
                    break;
                case 1568927:
                    if (strFindAIvalue.equals("3200")) {
                        b = 17;
                        break;
                    }
                    break;
                case 1568928:
                    if (strFindAIvalue.equals(AMap3DTileBuildType.SPORTS_GROUND)) {
                        b = 18;
                        break;
                    }
                    break;
                case 1568929:
                    if (strFindAIvalue.equals("3202")) {
                        b = 19;
                        break;
                    }
                    break;
                case 1568930:
                    if (strFindAIvalue.equals("3203")) {
                        b = 20;
                        break;
                    }
                    break;
                case 1568931:
                    if (strFindAIvalue.equals("3204")) {
                        b = 21;
                        break;
                    }
                    break;
                case 1568932:
                    if (strFindAIvalue.equals("3205")) {
                        b = 22;
                        break;
                    }
                    break;
                case 1568933:
                    if (strFindAIvalue.equals("3206")) {
                        b = 23;
                        break;
                    }
                    break;
                case 1568934:
                    if (strFindAIvalue.equals("3207")) {
                        b = 24;
                        break;
                    }
                    break;
                case 1568935:
                    if (strFindAIvalue.equals("3208")) {
                        b = 25;
                        break;
                    }
                    break;
                case 1568936:
                    if (strFindAIvalue.equals("3209")) {
                        b = 26;
                        break;
                    }
                    break;
                case 1575716:
                    if (strFindAIvalue.equals("3920")) {
                        b = 27;
                        break;
                    }
                    break;
                case 1575717:
                    if (strFindAIvalue.equals("3921")) {
                        b = 28;
                        break;
                    }
                    break;
                case 1575718:
                    if (strFindAIvalue.equals("3922")) {
                        b = 29;
                        break;
                    }
                    break;
                case 1575719:
                    if (strFindAIvalue.equals("3923")) {
                        b = 30;
                        break;
                    }
                    break;
                case 1575747:
                    if (strFindAIvalue.equals("3930")) {
                        b = 31;
                        break;
                    }
                    break;
                case 1575748:
                    if (strFindAIvalue.equals("3931")) {
                        b = HebrewProber.SPACE;
                        break;
                    }
                    break;
                case 1575749:
                    if (strFindAIvalue.equals("3932")) {
                        b = 33;
                        break;
                    }
                    break;
                case 1575750:
                    if (strFindAIvalue.equals("3933")) {
                        b = 34;
                        break;
                    }
                    break;
            }
            switch (b) {
                case 0:
                    str3 = strFindValue;
                    continue;
                    i = length2;
                    expandedProductParsedResult = null;
                    break;
                case 1:
                    str2 = strFindValue;
                    continue;
                    i = length2;
                    expandedProductParsedResult = null;
                    break;
                case 2:
                    str4 = strFindValue;
                    continue;
                    i = length2;
                    expandedProductParsedResult = null;
                    break;
                case 3:
                    str5 = strFindValue;
                    continue;
                    i = length2;
                    expandedProductParsedResult = null;
                    break;
                case 4:
                    str6 = strFindValue;
                    continue;
                    i = length2;
                    expandedProductParsedResult = null;
                    break;
                case 5:
                    str7 = strFindValue;
                    continue;
                    i = length2;
                    expandedProductParsedResult = null;
                    break;
                case 6:
                    str8 = strFindValue;
                    continue;
                    i = length2;
                    expandedProductParsedResult = null;
                    break;
                case 7:
                case 8:
                case 9:
                case 10:
                case 11:
                case 12:
                case 13:
                case 14:
                case 15:
                case 16:
                    strSubstring = strFindAIvalue.substring(3);
                    str = ExpandedProductParsedResult.KILOGRAM;
                    break;
                case 17:
                case 18:
                case 19:
                case 20:
                case 21:
                case 22:
                case 23:
                case 24:
                case 25:
                case 26:
                    strSubstring = strFindAIvalue.substring(3);
                    str = ExpandedProductParsedResult.POUND;
                    break;
                case 27:
                case 28:
                case 29:
                case 30:
                    strSubstring2 = strFindAIvalue.substring(3);
                    str12 = strFindValue;
                    continue;
                    i = length2;
                    expandedProductParsedResult = null;
                    break;
                case 31:
                case 32:
                case 33:
                case 34:
                    if (strFindValue.length() < 4) {
                        return null;
                    }
                    String strSubstring4 = strFindValue.substring(3);
                    strSubstring3 = strFindValue.substring(0, 3);
                    str12 = strSubstring4;
                    strSubstring2 = strFindAIvalue.substring(3);
                    continue;
                    i = length2;
                    expandedProductParsedResult = null;
                    break;
                default:
                    map.put(strFindAIvalue, strFindValue);
                    continue;
                    i = length2;
                    expandedProductParsedResult = null;
                    break;
            }
            str11 = strSubstring;
            str10 = str;
            str9 = strFindValue;
            i = length2;
            expandedProductParsedResult = null;
        }
        return new ExpandedProductParsedResult(massagedText, str2, str3, str4, str5, str6, str7, str8, str9, str10, str11, str12, strSubstring2, strSubstring3, map);
    }
}
