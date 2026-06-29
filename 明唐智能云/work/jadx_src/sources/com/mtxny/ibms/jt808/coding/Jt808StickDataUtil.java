package com.mtxny.ibms.jt808.coding;

import android.text.TextUtils;
import com.mtxny.ibms.util.HexUtil;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public class Jt808StickDataUtil {
    private static StringBuffer residueData;

    public static List<byte[]> getStickData(byte[] bArr) {
        String strSubstring;
        ArrayList arrayList = new ArrayList();
        String strByte2HexStrNoSpace = HexUtil.byte2HexStrNoSpace(bArr);
        if (getStringCount(strByte2HexStrNoSpace, "7E") == 2 && "7E".equals(strByte2HexStrNoSpace.substring(0, 2)) && "7E".equals(strByte2HexStrNoSpace.substring(strByte2HexStrNoSpace.length() - 2))) {
            arrayList.add(bArr);
            return arrayList;
        }
        StringBuffer stringBuffer = residueData;
        if (stringBuffer != null && !TextUtils.isEmpty(stringBuffer.toString())) {
            StringBuffer stringBuffer2 = residueData;
            stringBuffer2.append(strByte2HexStrNoSpace);
            strByte2HexStrNoSpace = stringBuffer2.toString();
        }
        int iIndexOf = strByte2HexStrNoSpace.indexOf("7E");
        StringBuffer stringBuffer3 = new StringBuffer();
        int i = 0;
        while (iIndexOf < strByte2HexStrNoSpace.length()) {
            int i2 = iIndexOf + 2;
            if (strByte2HexStrNoSpace.length() < i2) {
                strSubstring = strByte2HexStrNoSpace.substring(iIndexOf, iIndexOf + 1);
            } else {
                strSubstring = strByte2HexStrNoSpace.substring(iIndexOf, i2);
            }
            if ("7E".equals(strSubstring)) {
                i++;
                stringBuffer3.append(strSubstring);
                if (i == 2) {
                    arrayList.add(HexUtil.hexStringToByte(stringBuffer3.toString()));
                    stringBuffer3.delete(0, stringBuffer3.length());
                    i = 0;
                }
            } else if (i == 1) {
                stringBuffer3.append(strSubstring);
            }
            iIndexOf = i2;
        }
        residueData = stringBuffer3;
        return arrayList;
    }

    private static int getStringCount(String str, String str2) {
        int i = 0;
        while (str.contains(str2)) {
            i++;
            str = str.substring(str.indexOf(str2) + str2.length());
        }
        return i;
    }

    public static void clear() {
        StringBuffer stringBuffer = residueData;
        if (stringBuffer == null) {
            return;
        }
        stringBuffer.delete(0, stringBuffer.length());
    }
}
