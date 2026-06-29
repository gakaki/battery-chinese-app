package com.autonavi.aps.amapapi.trans;

import android.content.Context;
import android.os.Bundle;
import android.text.TextUtils;
import android.util.Base64;
import com.amap.api.col.p1093sl.C0716ih;
import com.amap.api.col.p1093sl.C0793ld;
import com.amap.api.location.AMapLocationClientOption;
import com.amap.api.services.district.DistrictSearchQuery;
import com.autonavi.aps.amapapi.C1050a;
import com.autonavi.aps.amapapi.model.C1056a;
import com.autonavi.aps.amapapi.utils.C1079b;
import com.autonavi.aps.amapapi.utils.C1085h;
import com.autonavi.aps.amapapi.utils.C1087j;
import com.taobao.weex.p023el.parse.Operators;
import com.taobao.weex.performance.WXInstanceApm;
import java.nio.ByteBuffer;
import org.json.JSONArray;
import org.json.JSONObject;

/* JADX INFO: renamed from: com.autonavi.aps.amapapi.trans.e */
/* JADX INFO: compiled from: Parser.java */
/* JADX INFO: loaded from: classes.dex */
public final class C1076e {

    /* JADX INFO: renamed from: a */
    private StringBuilder f4274a = new StringBuilder();

    /* JADX INFO: renamed from: b */
    private AMapLocationClientOption f4275b = new AMapLocationClientOption();

    /* JADX INFO: renamed from: a */
    public final void m4554a(AMapLocationClientOption aMapLocationClientOption) {
        if (aMapLocationClientOption == null) {
            this.f4275b = new AMapLocationClientOption();
        } else {
            this.f4275b = aMapLocationClientOption;
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:123:0x0290 A[DONT_GENERATE] */
    /* JADX WARN: Removed duplicated region for block: B:127:0x029c  */
    /* JADX INFO: renamed from: a */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public final C1056a m4551a(C1056a c1056a, byte[] bArr, C1050a c1050a) {
        ByteBuffer byteBufferWrap;
        ByteBuffer byteBuffer;
        ByteBuffer byteBuffer2;
        String str;
        String str2;
        String str3;
        String str4;
        String str5;
        String str6;
        String str7;
        String str8;
        byte b;
        C1056a c1056a2 = c1056a;
        ByteBuffer byteBuffer3 = null;
        try {
            if (bArr == null) {
                try {
                    c1056a2.setErrorCode(5);
                    c1050a.m4201f("#0504");
                    this.f4274a.append("binaryResult is null#0504");
                    c1056a2.setLocationDetail(this.f4274a.toString());
                    StringBuilder sb = this.f4274a;
                    sb.delete(0, sb.length());
                    return c1056a2;
                } catch (Throwable th) {
                    th = th;
                }
            } else {
                try {
                    byteBufferWrap = ByteBuffer.wrap(bArr);
                    try {
                    } catch (Throwable th2) {
                        th = th2;
                        byteBuffer = byteBufferWrap;
                    }
                } catch (Throwable th3) {
                    th = th3;
                    byteBuffer3 = null;
                }
                if (byteBufferWrap.get() != 0) {
                    double d = byteBufferWrap.getInt();
                    Double.isNaN(d);
                    c1056a2.setLongitude(C1087j.m4700a(d / 1000000.0d));
                    double d2 = byteBufferWrap.getInt();
                    Double.isNaN(d2);
                    c1056a2.setLatitude(C1087j.m4700a(d2 / 1000000.0d));
                    c1056a2.setAccuracy(byteBufferWrap.getShort());
                    c1056a2.m4298c(String.valueOf((int) byteBufferWrap.get()));
                    c1056a2.m4300d(String.valueOf((int) byteBufferWrap.get()));
                    if (byteBufferWrap.get() == 1) {
                        try {
                            byte[] bArr2 = new byte[byteBufferWrap.get() & 255];
                            byteBufferWrap.get(bArr2);
                            try {
                                c1056a2.setCountry(new String(bArr2, "UTF-8"));
                            } catch (Throwable unused) {
                            }
                            byte[] bArr3 = new byte[byteBufferWrap.get() & 255];
                            byteBufferWrap.get(bArr3);
                            try {
                                str = new String(bArr3, "UTF-8");
                                try {
                                    c1056a2.setProvince(str);
                                } catch (Throwable unused2) {
                                }
                            } catch (Throwable unused3) {
                                str = "";
                            }
                            String str9 = str;
                            byte[] bArr4 = new byte[byteBufferWrap.get() & 255];
                            byteBufferWrap.get(bArr4);
                            try {
                                str2 = new String(bArr4, "UTF-8");
                                try {
                                    c1056a2.setCity(str2);
                                } catch (Throwable unused4) {
                                }
                            } catch (Throwable unused5) {
                                str2 = "";
                            }
                            String str10 = str2;
                            byte[] bArr5 = new byte[byteBufferWrap.get() & 255];
                            byteBufferWrap.get(bArr5);
                            try {
                                str3 = new String(bArr5, "UTF-8");
                                try {
                                    c1056a2.setDistrict(str3);
                                } catch (Throwable unused6) {
                                }
                            } catch (Throwable unused7) {
                                str3 = "";
                            }
                            String str11 = str3;
                            byte[] bArr6 = new byte[byteBufferWrap.get() & 255];
                            byteBufferWrap.get(bArr6);
                            try {
                                str4 = new String(bArr6, "UTF-8");
                                try {
                                    c1056a2.setStreet(str4);
                                    c1056a2.setRoad(str4);
                                } catch (Throwable unused8) {
                                }
                            } catch (Throwable unused9) {
                                str4 = "";
                            }
                            String str12 = str4;
                            byte[] bArr7 = new byte[byteBufferWrap.get() & 255];
                            byteBufferWrap.get(bArr7);
                            try {
                                str5 = new String(bArr7, "UTF-8");
                                try {
                                    c1056a2.setNumber(str5);
                                } catch (Throwable unused10) {
                                }
                            } catch (Throwable unused11) {
                                str5 = "";
                            }
                            String str13 = str5;
                            byte[] bArr8 = new byte[byteBufferWrap.get() & 255];
                            byteBufferWrap.get(bArr8);
                            try {
                                str6 = new String(bArr8, "UTF-8");
                                try {
                                    c1056a2.setPoiName(str6);
                                } catch (Throwable unused12) {
                                }
                            } catch (Throwable unused13) {
                                str6 = "";
                            }
                            String str14 = str6;
                            byte[] bArr9 = new byte[byteBufferWrap.get() & 255];
                            byteBufferWrap.get(bArr9);
                            try {
                                c1056a2.setAoiName(new String(bArr9, "UTF-8"));
                            } catch (Throwable unused14) {
                            }
                            byte[] bArr10 = new byte[byteBufferWrap.get() & 255];
                            byteBufferWrap.get(bArr10);
                            try {
                                str7 = new String(bArr10, "UTF-8");
                                try {
                                    c1056a2.setAdCode(str7);
                                } catch (Throwable unused15) {
                                }
                            } catch (Throwable unused16) {
                                str7 = "";
                            }
                            String str15 = str7;
                            byte[] bArr11 = new byte[byteBufferWrap.get() & 255];
                            byteBufferWrap.get(bArr11);
                            try {
                                c1056a2.setCityCode(new String(bArr11, "UTF-8"));
                            } catch (Throwable unused17) {
                            }
                            str8 = "UTF-8";
                            b = 1;
                            byteBuffer2 = byteBufferWrap;
                            try {
                                m4546a(c1056a, str9, str10, str11, str12, str13, str14, str15);
                            } catch (Throwable th4) {
                                th = th4;
                                byteBuffer3 = byteBuffer2;
                                C1056a c1056a3 = new C1056a("");
                                c1056a3.setErrorCode(5);
                                c1050a.m4201f("#0505");
                                this.f4274a.append("parser data error:" + th.getMessage() + "#0505");
                                C1085h.m4675a((String) null, 2054);
                                c1056a3.setLocationDetail(this.f4274a.toString());
                                c1056a2 = c1056a3;
                            }
                        } catch (Throwable th5) {
                            th = th5;
                            byteBuffer2 = byteBufferWrap;
                        }
                    } else {
                        str8 = "UTF-8";
                        byteBuffer2 = byteBufferWrap;
                        b = 1;
                    }
                    try {
                        byteBuffer = byteBuffer2;
                        try {
                            byteBuffer.get(new byte[byteBuffer2.get() & 255]);
                            if (byteBuffer.get() == b) {
                                byteBuffer.getInt();
                                byteBuffer.getInt();
                                byteBuffer.getShort();
                            }
                            if (byteBuffer.get() == b) {
                                byte[] bArr12 = new byte[byteBuffer.get() & 255];
                                byteBuffer.get(bArr12);
                                try {
                                    c1056a2.setBuildingId(new String(bArr12, str8));
                                } catch (Throwable unused18) {
                                }
                                byte[] bArr13 = new byte[byteBuffer.get() & 255];
                                byteBuffer.get(bArr13);
                                try {
                                    c1056a2.setFloor(new String(bArr13, str8));
                                } catch (Throwable unused19) {
                                }
                            }
                            if (byteBuffer.get() == b) {
                                byteBuffer.get();
                                byteBuffer.getInt();
                                byteBuffer.get();
                            }
                            if (byteBuffer.get() == b) {
                                c1056a2.setTime(byteBuffer.getLong());
                            }
                            int i = byteBuffer.getShort();
                            if (i > 0) {
                                byte[] bArr14 = new byte[i];
                                byteBuffer.get(bArr14);
                                if (i > 0) {
                                    try {
                                        c1056a2.m4291a(new String(Base64.decode(bArr14, 0), str8));
                                    } catch (Throwable unused20) {
                                    }
                                }
                            }
                            int i2 = byteBuffer.getShort();
                            if (i2 > 0) {
                                byteBuffer.get(new byte[i2]);
                            }
                            if (Double.valueOf(C1079b.f4365a).doubleValue() >= 5.1d) {
                                m4547a(c1056a2, byteBuffer.getShort());
                                c1056a2.m4290a(byteBuffer.get());
                            }
                            if (byteBuffer != null) {
                                byteBuffer.clear();
                            }
                        } catch (Throwable th6) {
                            th = th6;
                            byteBuffer3 = byteBuffer;
                            C1056a c1056a32 = new C1056a("");
                            c1056a32.setErrorCode(5);
                            c1050a.m4201f("#0505");
                            this.f4274a.append("parser data error:" + th.getMessage() + "#0505");
                            C1085h.m4675a((String) null, 2054);
                            c1056a32.setLocationDetail(this.f4274a.toString());
                            c1056a2 = c1056a32;
                        }
                    } catch (Throwable th7) {
                        th = th7;
                        byteBuffer = byteBuffer2;
                    }
                    if (this.f4274a.length() > 0) {
                        StringBuilder sb2 = this.f4274a;
                        sb2.delete(0, sb2.length());
                    }
                    return c1056a2;
                }
                try {
                    c1056a2.m4295b(String.valueOf((int) byteBufferWrap.getShort()));
                    byteBufferWrap.clear();
                    if (byteBufferWrap != null) {
                        byteBufferWrap.clear();
                    }
                    return c1056a2;
                } catch (Throwable th8) {
                    th = th8;
                    byteBuffer3 = byteBufferWrap;
                }
            }
            C1056a c1056a322 = new C1056a("");
            c1056a322.setErrorCode(5);
            c1050a.m4201f("#0505");
            this.f4274a.append("parser data error:" + th.getMessage() + "#0505");
            C1085h.m4675a((String) null, 2054);
            c1056a322.setLocationDetail(this.f4274a.toString());
            c1056a2 = c1056a322;
            if (this.f4274a.length() > 0) {
            }
            return c1056a2;
        } finally {
            if (byteBuffer3 != null) {
                byteBuffer3.clear();
            }
        }
    }

    /* JADX INFO: renamed from: a */
    private void m4546a(C1056a c1056a, String str, String str2, String str3, String str4, String str5, String str6, String str7) {
        StringBuilder sb = new StringBuilder();
        if (!TextUtils.isEmpty(str)) {
            sb.append(str);
            sb.append(Operators.SPACE_STR);
        }
        if (!TextUtils.isEmpty(str2)) {
            m4548a(str, str2, sb);
        }
        if (!TextUtils.isEmpty(str3)) {
            sb.append(str3);
            sb.append(Operators.SPACE_STR);
        }
        if (!TextUtils.isEmpty(str4)) {
            sb.append(str4);
            sb.append(Operators.SPACE_STR);
        }
        if (!TextUtils.isEmpty(str5)) {
            sb.append(str5);
            sb.append(Operators.SPACE_STR);
        }
        if (!TextUtils.isEmpty(str6)) {
            m4549a(str7, str6, sb, c1056a);
        }
        Bundle bundle = new Bundle();
        bundle.putString("citycode", c1056a.getCityCode());
        bundle.putString("desc", sb.toString());
        bundle.putString("adcode", c1056a.getAdCode());
        c1056a.setExtras(bundle);
        c1056a.m4306g(sb.toString());
        String adCode = c1056a.getAdCode();
        if (adCode != null && adCode.trim().length() > 0 && this.f4275b.getGeoLanguage() != AMapLocationClientOption.GeoLanguage.EN) {
            c1056a.setAddress(sb.toString().replace(Operators.SPACE_STR, ""));
        } else {
            c1056a.setAddress(sb.toString());
        }
    }

    /* JADX INFO: renamed from: a */
    private void m4548a(String str, String str2, StringBuilder sb) {
        if (this.f4275b.getGeoLanguage() == AMapLocationClientOption.GeoLanguage.EN) {
            if (str2.equals(str)) {
                return;
            }
            sb.append(str2);
            sb.append(Operators.SPACE_STR);
            return;
        }
        if (str.contains("市") && str.equals(str2)) {
            return;
        }
        sb.append(str2);
        sb.append(Operators.SPACE_STR);
    }

    /* JADX INFO: renamed from: a */
    private void m4549a(String str, String str2, StringBuilder sb, C1056a c1056a) {
        if (!TextUtils.isEmpty(str) && this.f4275b.getGeoLanguage() != AMapLocationClientOption.GeoLanguage.EN) {
            sb.append("靠近");
            sb.append(str2);
            sb.append(Operators.SPACE_STR);
            c1056a.setDescription("在" + str2 + "附近");
            return;
        }
        sb.append("Near ".concat(String.valueOf(str2)));
        c1056a.setDescription("Near ".concat(String.valueOf(str2)));
    }

    /* JADX INFO: renamed from: a */
    public final C1056a m4552a(String str) {
        String str2;
        try {
            C1056a c1056a = new C1056a("");
            JSONObject jSONObjectOptJSONObject = new JSONObject(str).optJSONObject("regeocode");
            JSONObject jSONObjectOptJSONObject2 = jSONObjectOptJSONObject.optJSONObject("addressComponent");
            c1056a.setCountry(m4550b(jSONObjectOptJSONObject2.optString(DistrictSearchQuery.KEYWORDS_COUNTRY)));
            String strM4550b = m4550b(jSONObjectOptJSONObject2.optString(DistrictSearchQuery.KEYWORDS_PROVINCE));
            c1056a.setProvince(strM4550b);
            String strM4550b2 = m4550b(jSONObjectOptJSONObject2.optString("citycode"));
            c1056a.setCityCode(strM4550b2);
            String strOptString = jSONObjectOptJSONObject2.optString(DistrictSearchQuery.KEYWORDS_CITY);
            if (strM4550b2.endsWith("010") || strM4550b2.endsWith("021") || strM4550b2.endsWith("022") || strM4550b2.endsWith("023")) {
                if (strM4550b != null && strM4550b.length() > 0) {
                    c1056a.setCity(strM4550b);
                    strOptString = strM4550b;
                }
            } else {
                strOptString = m4550b(strOptString);
                c1056a.setCity(strOptString);
            }
            if (TextUtils.isEmpty(strOptString)) {
                c1056a.setCity(strM4550b);
                strOptString = strM4550b;
            }
            String strM4550b3 = m4550b(jSONObjectOptJSONObject2.optString(DistrictSearchQuery.KEYWORDS_DISTRICT));
            c1056a.setDistrict(strM4550b3);
            String strM4550b4 = m4550b(jSONObjectOptJSONObject2.optString("adcode"));
            c1056a.setAdCode(strM4550b4);
            JSONObject jSONObjectOptJSONObject3 = jSONObjectOptJSONObject2.optJSONObject("streetNumber");
            String strM4550b5 = m4550b(jSONObjectOptJSONObject3.optString("street"));
            c1056a.setStreet(strM4550b5);
            c1056a.setRoad(strM4550b5);
            String strM4550b6 = m4550b(jSONObjectOptJSONObject3.optString("number"));
            c1056a.setNumber(strM4550b6);
            JSONArray jSONArrayOptJSONArray = jSONObjectOptJSONObject.optJSONArray("pois");
            if (jSONArrayOptJSONArray.length() > 0) {
                String strM4550b7 = m4550b(jSONArrayOptJSONArray.getJSONObject(0).optString("name"));
                c1056a.setPoiName(strM4550b7);
                str2 = strM4550b7;
            } else {
                str2 = null;
            }
            JSONArray jSONArrayOptJSONArray2 = jSONObjectOptJSONObject.optJSONArray("aois");
            if (jSONArrayOptJSONArray2.length() > 0) {
                c1056a.setAoiName(m4550b(jSONArrayOptJSONArray2.getJSONObject(0).optString("name")));
            }
            m4546a(c1056a, strM4550b, strOptString, strM4550b3, strM4550b5, strM4550b6, str2, strM4550b4);
            return c1056a;
        } catch (Throwable unused) {
            return null;
        }
    }

    /* JADX INFO: renamed from: b */
    private static String m4550b(String str) {
        return "[]".equals(str) ? "" : str;
    }

    /* JADX INFO: renamed from: a */
    public final C1056a m4553a(String str, Context context, C0793ld c0793ld, C1050a c1050a) {
        C1056a c1056a = new C1056a("");
        c1056a.setErrorCode(7);
        StringBuffer stringBuffer = new StringBuffer();
        try {
            stringBuffer.append("#SHA1AndPackage#").append(C0716ih.m2414e(context));
            String str2 = c0793ld.f2186b.get("gsid").get(0);
            if (!TextUtils.isEmpty(str2)) {
                stringBuffer.append("#gsid#").append(str2);
            }
            String str3 = c0793ld.f2187c;
            if (!TextUtils.isEmpty(str3)) {
                stringBuffer.append("#csid#".concat(String.valueOf(str3)));
            }
        } catch (Throwable unused) {
        }
        try {
            JSONObject jSONObject = new JSONObject(str);
            if (!jSONObject.has("status") || !jSONObject.has("info")) {
                c1050a.m4201f("#0702");
                StringBuilder sb = this.f4274a;
                sb.append("json is error:");
                sb.append(str);
                sb.append(stringBuffer);
                sb.append("#0702");
            }
            String string = jSONObject.getString("status");
            String string2 = jSONObject.getString("info");
            String string3 = jSONObject.getString("infocode");
            if (WXInstanceApm.VALUE_ERROR_CODE_DEFAULT.equals(string)) {
                c1050a.m4201f("#0701");
                StringBuilder sb2 = this.f4274a;
                sb2.append("auth fail:");
                sb2.append(string2);
                sb2.append(stringBuffer);
                sb2.append("#0701");
                C1085h.m4677a(c0793ld.f2188d, string3, string2);
            }
        } catch (Throwable th) {
            c1050a.m4201f("#0703");
            StringBuilder sb3 = this.f4274a;
            sb3.append("json exception error:");
            sb3.append(th.getMessage());
            sb3.append(stringBuffer);
            sb3.append("#0703");
            C1079b.m4607a(th, "parser", "paseAuthFailurJson");
        }
        c1056a.setLocationDetail(this.f4274a.toString());
        if (this.f4274a.length() > 0) {
            StringBuilder sb4 = this.f4274a;
            sb4.delete(0, sb4.length());
        }
        return c1056a;
    }

    /* JADX INFO: renamed from: a */
    private static void m4547a(C1056a c1056a, short s) {
        if (!"-1".equals(c1056a.m4299d())) {
            if (s == -1) {
                s = 0;
            } else if (s == 0) {
                s = -1;
            }
            c1056a.setConScenario(s);
            return;
        }
        if (s == 101) {
            s = 100;
        }
        c1056a.setConScenario(s);
    }
}
