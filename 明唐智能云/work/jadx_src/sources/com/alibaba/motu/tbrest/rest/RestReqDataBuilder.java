package com.alibaba.motu.tbrest.rest;

import android.content.Context;
import android.os.Build;
import com.alibaba.motu.tbrest.SendService;
import com.alibaba.motu.tbrest.utils.DeviceUtils;
import com.alibaba.motu.tbrest.utils.LogUtil;
import com.alibaba.motu.tbrest.utils.RC4;
import com.alibaba.motu.tbrest.utils.StringUtils;
import com.huawei.hms.framework.common.ContainerUtils;
import com.umeng.analytics.pro.ak;
import com.xiaomi.mipush.sdk.Constants;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.text.SimpleDateFormat;
import java.util.HashMap;
import java.util.Map;
import java.util.zip.GZIPOutputStream;

/* JADX INFO: loaded from: classes.dex */
public class RestReqDataBuilder {
    private static long s_session_start_timestamp = System.currentTimeMillis();

    private static String _fixVariableValue(String str) {
        if (StringUtils.isBlank(str)) {
            return Constants.ACCEPT_TIME_SEPARATOR_SERVER;
        }
        if (str == null || "".equals(str)) {
            return str;
        }
        StringBuilder sb = new StringBuilder(str.length());
        char[] charArray = str.toCharArray();
        for (int i = 0; i < charArray.length; i++) {
            if (charArray[i] != '\n' && charArray[i] != '\r' && charArray[i] != '\t' && charArray[i] != '|') {
                sb.append(charArray[i]);
            }
        }
        return sb.toString();
    }

    public static String buildRequestData(long j, String str, int i, Object obj, Object obj2, Object obj3, Map<String, String> map) {
        return buildRequestData(SendService.getInstance().appKey, j, str, i, obj, obj2, obj3, map);
    }

    public static String buildRequestData(String str, long j, String str2, int i, Object obj, Object obj2, Object obj3, Map<String, String> map) {
        String str3;
        String str4;
        String string;
        StringBuilder sb;
        String str5 = null;
        if (i == 0) {
            return null;
        }
        try {
            String utdid = DeviceUtils.getUtdid(SendService.getInstance().context);
            if (utdid == null) {
                LogUtil.e("get utdid failure, so build report failure, now return");
                return null;
            }
            String[] networkType = DeviceUtils.getNetworkType(SendService.getInstance().context);
            String str6 = networkType[0];
            if (networkType.length > 1 && str6 != null && !"Wi-Fi".equals(str6)) {
                str5 = networkType[1];
            }
            String str7 = "" + (j > 0 ? j : System.currentTimeMillis());
            String str_fixVariableValue = _fixVariableValue(str2);
            String str_fixVariableValue2 = _fixVariableValue(String.valueOf(i));
            String str_fixVariableValue3 = _fixVariableValue(StringUtils.convertObjectToString(obj));
            String str_fixVariableValue4 = _fixVariableValue(StringUtils.convertObjectToString(obj2));
            String str_fixVariableValue5 = _fixVariableValue(StringUtils.convertObjectToString(obj3));
            String str_fixVariableValue6 = _fixVariableValue(StringUtils.convertMapToString(map));
            String str_fixVariableValue7 = _fixVariableValue(DeviceUtils.getImei(SendService.getInstance().context));
            String str_fixVariableValue8 = _fixVariableValue(DeviceUtils.getImsi(SendService.getInstance().context));
            String str_fixVariableValue9 = _fixVariableValue(Build.BRAND);
            _fixVariableValue(DeviceUtils.getCpuName());
            _fixVariableValue(str_fixVariableValue7);
            String str_fixVariableValue10 = _fixVariableValue(Build.MODEL);
            String str_fixVariableValue11 = _fixVariableValue(DeviceUtils.getResolution(SendService.getInstance().context));
            String str_fixVariableValue12 = _fixVariableValue(DeviceUtils.getCarrier(SendService.getInstance().context));
            String str_fixVariableValue13 = _fixVariableValue(str6);
            String str_fixVariableValue14 = _fixVariableValue(str5);
            String str_fixVariableValue15 = _fixVariableValue(str);
            String str_fixVariableValue16 = _fixVariableValue(SendService.getInstance().appVersion);
            String str_fixVariableValue17 = _fixVariableValue(SendService.getInstance().channel);
            String str_fixVariableValue18 = _fixVariableValue(SendService.getInstance().userNick);
            String str_fixVariableValue19 = _fixVariableValue(SendService.getInstance().userNick);
            _fixVariableValue(DeviceUtils.getCountry());
            String str_fixVariableValue20 = _fixVariableValue(DeviceUtils.getLanguage());
            String str8 = SendService.getInstance().appId;
            String str9 = ak.av;
            String str_fixVariableValue21 = _fixVariableValue(Build.VERSION.RELEASE);
            String str_fixVariableValue22 = _fixVariableValue(utdid);
            String str_fixVariableValue23 = _fixVariableValue(SendService.getInstance().country);
            StringUtils.isBlank("");
            if (str8 != null) {
                str4 = str_fixVariableValue23;
                if (str8.contains("aliyunos")) {
                    str9 = "y";
                }
            } else {
                str4 = str_fixVariableValue23;
            }
            String str10 = str9;
            HashMap map2 = new HashMap();
            try {
                map2.put(RestFieldsScheme.IMEI.toString(), str_fixVariableValue7);
                map2.put(RestFieldsScheme.IMSI.toString(), str_fixVariableValue8);
                map2.put(RestFieldsScheme.BRAND.toString(), str_fixVariableValue9);
                map2.put(RestFieldsScheme.DEVICE_MODEL.toString(), str_fixVariableValue10);
                map2.put(RestFieldsScheme.RESOLUTION.toString(), str_fixVariableValue11);
                map2.put(RestFieldsScheme.CARRIER.toString(), str_fixVariableValue12);
                map2.put(RestFieldsScheme.ACCESS.toString(), str_fixVariableValue13);
                map2.put(RestFieldsScheme.ACCESS_SUBTYPE.toString(), str_fixVariableValue14);
                map2.put(RestFieldsScheme.CHANNEL.toString(), str_fixVariableValue17);
                map2.put(RestFieldsScheme.APPKEY.toString(), str_fixVariableValue15);
                map2.put(RestFieldsScheme.APPVERSION.toString(), str_fixVariableValue16);
                map2.put(RestFieldsScheme.LL_USERNICK.toString(), str_fixVariableValue18);
                map2.put(RestFieldsScheme.USERNICK.toString(), str_fixVariableValue19);
                map2.put(RestFieldsScheme.LL_USERID.toString(), Constants.ACCEPT_TIME_SEPARATOR_SERVER);
                map2.put(RestFieldsScheme.USERID.toString(), Constants.ACCEPT_TIME_SEPARATOR_SERVER);
                map2.put(RestFieldsScheme.LANGUAGE.toString(), str_fixVariableValue20);
                map2.put(RestFieldsScheme.OS.toString(), str10);
                map2.put(RestFieldsScheme.OSVERSION.toString(), str_fixVariableValue21);
                map2.put(RestFieldsScheme.SDKVERSION.toString(), "1.0");
                string = RestFieldsScheme.START_SESSION_TIMESTAMP.toString();
                sb = new StringBuilder();
                str3 = "";
            } catch (Exception e) {
                e = e;
                str3 = "";
            }
            try {
                sb.append(str3);
                sb.append(s_session_start_timestamp);
                map2.put(string, sb.toString());
                map2.put(RestFieldsScheme.UTDID.toString(), str_fixVariableValue22);
                map2.put(RestFieldsScheme.SDKTYPE.toString(), "mini");
                map2.put(RestFieldsScheme.RESERVE2.toString(), str_fixVariableValue22);
                map2.put(RestFieldsScheme.RESERVE3.toString(), Constants.ACCEPT_TIME_SEPARATOR_SERVER);
                map2.put(RestFieldsScheme.RESERVE4.toString(), Constants.ACCEPT_TIME_SEPARATOR_SERVER);
                map2.put(RestFieldsScheme.RESERVE5.toString(), Constants.ACCEPT_TIME_SEPARATOR_SERVER);
                map2.put(RestFieldsScheme.RESERVES.toString(), str4);
                map2.put(RestFieldsScheme.RECORD_TIMESTAMP.toString(), str7);
                map2.put(RestFieldsScheme.PAGE.toString(), str_fixVariableValue);
                map2.put(RestFieldsScheme.EVENTID.toString(), str_fixVariableValue2);
                map2.put(RestFieldsScheme.ARG1.toString(), str_fixVariableValue3);
                map2.put(RestFieldsScheme.ARG2.toString(), str_fixVariableValue4);
                map2.put(RestFieldsScheme.ARG3.toString(), str_fixVariableValue5);
                map2.put(RestFieldsScheme.ARGS.toString(), str_fixVariableValue6);
                return assembleWithFullFields(map2);
            } catch (Exception e2) {
                e = e2;
                LogUtil.e("UTRestAPI buildTracePostReqDataObj catch!", e);
                return str3;
            }
        } catch (Exception e3) {
            e = e3;
            str3 = "";
        }
    }

    public static String assembleWithFullFields(Map<String, String> map) {
        boolean z;
        RestFieldsScheme restFieldsScheme;
        StringBuffer stringBuffer = new StringBuffer();
        RestFieldsScheme[] restFieldsSchemeArrValues = RestFieldsScheme.values();
        int length = restFieldsSchemeArrValues.length;
        int i = 0;
        while (true) {
            String strConvertObjectToString = null;
            if (i >= length || (restFieldsScheme = restFieldsSchemeArrValues[i]) == RestFieldsScheme.ARGS) {
                break;
            }
            if (map.containsKey(restFieldsScheme.toString())) {
                strConvertObjectToString = StringUtils.convertObjectToString(map.get(restFieldsScheme.toString()));
                map.remove(restFieldsScheme.toString());
            }
            stringBuffer.append(_fixVariableValue(strConvertObjectToString));
            stringBuffer.append("||");
            i++;
        }
        if (map.containsKey(RestFieldsScheme.ARGS.toString())) {
            stringBuffer.append(_fixVariableValue(StringUtils.convertObjectToString(map.get(RestFieldsScheme.ARGS.toString()))));
            map.remove(RestFieldsScheme.ARGS.toString());
            z = false;
        } else {
            z = true;
        }
        for (String str : map.keySet()) {
            String strConvertObjectToString2 = map.containsKey(str) ? StringUtils.convertObjectToString(map.get(str)) : null;
            if (z) {
                if ("StackTrace".equals(str)) {
                    stringBuffer.append("StackTrace=====>");
                    stringBuffer.append(strConvertObjectToString2);
                } else {
                    stringBuffer.append(_fixVariableValue(str));
                    stringBuffer.append(ContainerUtils.KEY_VALUE_DELIMITER);
                    stringBuffer.append(strConvertObjectToString2);
                }
                z = false;
            } else if ("StackTrace".equals(str)) {
                stringBuffer.append(Constants.ACCEPT_TIME_SEPARATOR_SP);
                stringBuffer.append("StackTrace=====>");
                stringBuffer.append(strConvertObjectToString2);
            } else {
                stringBuffer.append(Constants.ACCEPT_TIME_SEPARATOR_SP);
                stringBuffer.append(_fixVariableValue(str));
                stringBuffer.append(ContainerUtils.KEY_VALUE_DELIMITER);
                stringBuffer.append(strConvertObjectToString2);
            }
        }
        String string = stringBuffer.toString();
        if (StringUtils.isEmpty(string) || !string.endsWith("||")) {
            return string;
        }
        return string + Constants.ACCEPT_TIME_SEPARATOR_SERVER;
    }

    public static Map<String, Object> buildPostRequestMap(String str) {
        if (StringUtils.isEmpty(str)) {
            return null;
        }
        HashMap map = new HashMap();
        map.put("stm_x", str);
        return buildPostRequestMap(map);
    }

    public static Map<String, Object> buildPostRequestMap(Map<String, String> map) {
        ByteArrayOutputStream byteArrayOutputStream;
        GZIPOutputStream gZIPOutputStream;
        if (map != null && map.size() > 0) {
            try {
                HashMap map2 = new HashMap();
                for (String str : map.keySet()) {
                    String str2 = map.get(str);
                    if (!StringUtils.isEmpty(str) && !StringUtils.isEmpty(str2)) {
                        try {
                            byteArrayOutputStream = new ByteArrayOutputStream();
                            try {
                                gZIPOutputStream = new GZIPOutputStream(byteArrayOutputStream);
                                try {
                                    gZIPOutputStream.write(str2.getBytes("UTF-8"));
                                    gZIPOutputStream.flush();
                                    gZIPOutputStream.close();
                                    map2.put(str, RC4.rc4(byteArrayOutputStream.toByteArray()));
                                } catch (IOException unused) {
                                    if (gZIPOutputStream != null) {
                                        gZIPOutputStream.close();
                                    }
                                    if (byteArrayOutputStream != null) {
                                        byteArrayOutputStream.close();
                                    }
                                }
                            } catch (IOException unused2) {
                                gZIPOutputStream = null;
                            }
                        } catch (IOException unused3) {
                            byteArrayOutputStream = null;
                            gZIPOutputStream = null;
                        }
                    }
                }
                return map2;
            } catch (Exception e) {
                LogUtil.e("buildPostRequestMap", e);
            }
        }
        return null;
    }

    public static RestReqDataBuildResult buildMonkeyPostReqDataObj(String str, Context context, long j, String str2, int i, Object obj, Object obj2, Object obj3, Map<String, String> map) {
        return buildMonkeyPostReqDataObj(SendService.getInstance().appKey, str, context, j, str2, i, obj, obj2, obj3, map);
    }

    public static RestReqDataBuildResult buildMonkeyPostReqDataObj(String str, String str2, Context context, long j, String str3, int i, Object obj, Object obj2, Object obj3, Map<String, String> map) {
        if (i == 0) {
            return null;
        }
        try {
            String utdid = DeviceUtils.getUtdid(SendService.getInstance().context);
            if (utdid == null) {
                LogUtil.e("get utdid failure, so build report failure, now return");
                return null;
            }
            String[] networkType = DeviceUtils.getNetworkType(SendService.getInstance().context);
            String str4 = networkType[0];
            String str5 = (networkType.length <= 1 || str4 == null || "Wi-Fi".equals(str4)) ? null : networkType[1];
            long jCurrentTimeMillis = j > 0 ? j : System.currentTimeMillis();
            String str6 = "" + jCurrentTimeMillis;
            String str7 = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss").format(Long.valueOf(jCurrentTimeMillis));
            String str_fixVariableValue = _fixVariableValue(str3);
            String str_fixVariableValue2 = _fixVariableValue(String.valueOf(i));
            String str_fixVariableValue3 = _fixVariableValue(StringUtils.convertObjectToString(obj));
            String str_fixVariableValue4 = _fixVariableValue(StringUtils.convertObjectToString(obj2));
            String str_fixVariableValue5 = _fixVariableValue(StringUtils.convertObjectToString(obj3));
            String str_fixVariableValue6 = _fixVariableValue(StringUtils.convertMapToString(map));
            String str_fixVariableValue7 = _fixVariableValue(DeviceUtils.getImei(SendService.getInstance().context));
            String str_fixVariableValue8 = _fixVariableValue(DeviceUtils.getImsi(SendService.getInstance().context));
            String str_fixVariableValue9 = _fixVariableValue(Build.BRAND);
            String str_fixVariableValue10 = _fixVariableValue(DeviceUtils.getCpuName());
            String str_fixVariableValue11 = _fixVariableValue(str_fixVariableValue7);
            String str_fixVariableValue12 = _fixVariableValue(Build.MODEL);
            String str_fixVariableValue13 = _fixVariableValue(DeviceUtils.getResolution(SendService.getInstance().context));
            String str_fixVariableValue14 = _fixVariableValue(DeviceUtils.getCarrier(SendService.getInstance().context));
            String str_fixVariableValue15 = _fixVariableValue(str4);
            String str_fixVariableValue16 = _fixVariableValue(str5);
            String str_fixVariableValue17 = _fixVariableValue(str);
            String str_fixVariableValue18 = _fixVariableValue(SendService.getInstance().appVersion);
            String str_fixVariableValue19 = _fixVariableValue(SendService.getInstance().channel);
            String str_fixVariableValue20 = _fixVariableValue(SendService.getInstance().userNick);
            String str_fixVariableValue21 = _fixVariableValue(SendService.getInstance().userNick);
            String str_fixVariableValue22 = _fixVariableValue(DeviceUtils.getCountry());
            String str_fixVariableValue23 = _fixVariableValue(DeviceUtils.getLanguage());
            String str8 = SendService.getInstance().appId;
            String str9 = "aliyunos";
            if (str8 == null || !str8.contains("aliyunos")) {
                str9 = "Android";
            }
            String str_fixVariableValue24 = _fixVariableValue(Build.VERSION.RELEASE);
            String str10 = "" + s_session_start_timestamp;
            String str_fixVariableValue25 = _fixVariableValue(utdid);
            StringUtils.isBlank("");
            StringBuffer stringBuffer = new StringBuffer();
            stringBuffer.append("5.0.1");
            stringBuffer.append("||");
            stringBuffer.append(str_fixVariableValue7);
            stringBuffer.append("||");
            stringBuffer.append(str_fixVariableValue8);
            stringBuffer.append("||");
            stringBuffer.append(str_fixVariableValue9);
            stringBuffer.append("||");
            stringBuffer.append(str_fixVariableValue10);
            stringBuffer.append("||");
            stringBuffer.append(str_fixVariableValue11);
            stringBuffer.append("||");
            stringBuffer.append(str_fixVariableValue12);
            stringBuffer.append("||");
            stringBuffer.append(str_fixVariableValue13);
            stringBuffer.append("||");
            stringBuffer.append(str_fixVariableValue14);
            stringBuffer.append("||");
            stringBuffer.append(str_fixVariableValue15);
            stringBuffer.append("||");
            stringBuffer.append(str_fixVariableValue16);
            stringBuffer.append("||");
            stringBuffer.append(str_fixVariableValue19);
            stringBuffer.append("||");
            stringBuffer.append(str_fixVariableValue17);
            stringBuffer.append("||");
            stringBuffer.append(str_fixVariableValue18);
            stringBuffer.append("||");
            stringBuffer.append(str_fixVariableValue20);
            stringBuffer.append("||");
            stringBuffer.append(str_fixVariableValue21);
            stringBuffer.append("||");
            stringBuffer.append(Constants.ACCEPT_TIME_SEPARATOR_SERVER);
            stringBuffer.append("||");
            stringBuffer.append(str_fixVariableValue22);
            stringBuffer.append("||");
            stringBuffer.append(str_fixVariableValue23);
            stringBuffer.append("||");
            stringBuffer.append(str9);
            stringBuffer.append("||");
            stringBuffer.append(str_fixVariableValue24);
            stringBuffer.append("||");
            stringBuffer.append("mini");
            stringBuffer.append("||");
            stringBuffer.append("1.0");
            stringBuffer.append("||");
            stringBuffer.append(str10);
            stringBuffer.append("||");
            stringBuffer.append(str_fixVariableValue25);
            stringBuffer.append("||");
            stringBuffer.append(Constants.ACCEPT_TIME_SEPARATOR_SERVER);
            stringBuffer.append("||");
            stringBuffer.append(Constants.ACCEPT_TIME_SEPARATOR_SERVER);
            stringBuffer.append("||");
            stringBuffer.append(Constants.ACCEPT_TIME_SEPARATOR_SERVER);
            stringBuffer.append("||");
            stringBuffer.append(Constants.ACCEPT_TIME_SEPARATOR_SERVER);
            stringBuffer.append("||");
            stringBuffer.append(str7);
            stringBuffer.append("||");
            stringBuffer.append(str6);
            stringBuffer.append("||");
            stringBuffer.append(str_fixVariableValue);
            stringBuffer.append("||");
            stringBuffer.append(str_fixVariableValue2);
            stringBuffer.append("||");
            stringBuffer.append(str_fixVariableValue3);
            stringBuffer.append("||");
            stringBuffer.append(str_fixVariableValue4);
            stringBuffer.append("||");
            stringBuffer.append(str_fixVariableValue5);
            stringBuffer.append("||");
            stringBuffer.append(str_fixVariableValue6);
            String string = stringBuffer.toString();
            HashMap map2 = new HashMap();
            map2.put("stm_x", string.getBytes());
            RestReqDataBuildResult restReqDataBuildResult = new RestReqDataBuildResult();
            restReqDataBuildResult.setReqUrl(RestUrlWrapper.getSignedTransferUrl(str2, null, map2, context, str_fixVariableValue17, str_fixVariableValue19, str_fixVariableValue18, str9, "", str_fixVariableValue25));
            restReqDataBuildResult.setPostReqData(map2);
            return restReqDataBuildResult;
        } catch (Exception e) {
            LogUtil.e("UTRestAPI buildTracePostReqDataObj catch!", e);
            return null;
        }
    }
}
