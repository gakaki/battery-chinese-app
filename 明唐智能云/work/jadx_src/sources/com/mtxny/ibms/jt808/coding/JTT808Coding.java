package com.mtxny.ibms.jt808.coding;

import com.mtxny.ibms.jt808.bean.Generate808andSeqBean;
import com.mtxny.ibms.jt808.bean.Header808Bean;
import com.mtxny.ibms.jt808.bean.JTT808Bean;
import com.mtxny.ibms.util.BCD8421Operater;
import com.mtxny.ibms.util.BitOperator;
import com.mtxny.ibms.util.ByteUtil;
import com.mtxny.ibms.util.HexUtil;
import java.util.Arrays;
import org.android.agoo.message.MessageService;

/* JADX INFO: loaded from: classes2.dex */
public class JTT808Coding {
    private static final String FLAG_7D = " 7D";
    private static final String FLAG_7E = " 7E";
    private static int FLOW_NUM;

    public static byte[] generate808(int i, String str, byte[] bArr) {
        return generate808(i, str, bArr, 0, 0L, 0L);
    }

    public static byte[] generate808(int i, String str, byte[] bArr, int i2, long j, long j2) {
        byte[] bArrMsgBodyAttributes;
        byte[] bArrByteMergerAll;
        byte[] bArr2 = {126};
        byte[] bArrNumToByteArray = BitOperator.numToByteArray(i, 2);
        if (bArr == null) {
            bArrMsgBodyAttributes = msgBodyAttributes(0, i2);
        } else {
            bArrMsgBodyAttributes = msgBodyAttributes(bArr.length, i2);
        }
        byte[] bArrString2Bcd = BCD8421Operater.string2Bcd(str);
        byte[] bArrNumToByteArray2 = BitOperator.numToByteArray(SocketConfig.getSocketMsgCount(), 2);
        if (i2 == 1) {
            bArrByteMergerAll = ByteUtil.byteMergerAll(bArrNumToByteArray, bArrMsgBodyAttributes, bArrString2Bcd, bArrNumToByteArray2, BitOperator.numToByteArray(j, 2), BitOperator.numToByteArray(j2, 2));
        } else {
            bArrByteMergerAll = ByteUtil.byteMergerAll(bArrNumToByteArray, bArrMsgBodyAttributes, bArrString2Bcd, bArrNumToByteArray2);
        }
        if (bArr != null) {
            bArrByteMergerAll = ByteUtil.byteMergerAll(bArrByteMergerAll, bArr);
        }
        return ByteUtil.byteMergerAll(bArr2, HexUtil.hexStringToByte(HexUtil.byte2HexStr(ByteUtil.byteMergerAll(bArrByteMergerAll, HexUtil.hexStringToByte(HexUtil.getBCC(bArrByteMergerAll)))).replaceAll(FLAG_7D, " 7D 01").replaceAll(FLAG_7E, " 7D 02").replaceAll(" ", "")), bArr2);
    }

    public static Generate808andSeqBean generate808orSeqNo(int i, String str, byte[] bArr) {
        return generate808orSeqNo(i, str, bArr, 0, 0L, 0L);
    }

    public static Generate808andSeqBean generate808orSeqNo(int i, String str, byte[] bArr, int i2, long j, long j2) {
        byte[] bArrMsgBodyAttributes;
        byte[] bArrByteMergerAll;
        byte[] bArr2 = {126};
        byte[] bArrNumToByteArray = BitOperator.numToByteArray(i, 2);
        if (bArr == null) {
            bArrMsgBodyAttributes = msgBodyAttributes(0, i2);
        } else {
            bArrMsgBodyAttributes = msgBodyAttributes(bArr.length, i2);
        }
        byte[] bArrString2Bcd = BCD8421Operater.string2Bcd(str);
        int socketMsgCount = SocketConfig.getSocketMsgCount();
        byte[] bArrNumToByteArray2 = BitOperator.numToByteArray(socketMsgCount, 2);
        if (i2 == 1) {
            bArrByteMergerAll = ByteUtil.byteMergerAll(bArrNumToByteArray, bArrMsgBodyAttributes, bArrString2Bcd, bArrNumToByteArray2, BitOperator.numToByteArray(j, 2), BitOperator.numToByteArray(j2, 2));
        } else {
            bArrByteMergerAll = ByteUtil.byteMergerAll(bArrNumToByteArray, bArrMsgBodyAttributes, bArrString2Bcd, bArrNumToByteArray2);
        }
        if (bArr != null) {
            bArrByteMergerAll = ByteUtil.byteMergerAll(bArrByteMergerAll, bArr);
        }
        return new Generate808andSeqBean(socketMsgCount, ByteUtil.byteMergerAll(bArr2, HexUtil.hexStringToByte(HexUtil.byte2HexStr(ByteUtil.byteMergerAll(bArrByteMergerAll, HexUtil.hexStringToByte(HexUtil.getBCC(bArrByteMergerAll)))).replaceAll(FLAG_7D, " 7D 01").replaceAll(FLAG_7E, " 7D 02").replaceAll(" ", "")), bArr2), System.currentTimeMillis());
    }

    public static byte[] check808Data(byte[] bArr) {
        byte[] bArrCopyOfRange = Arrays.copyOfRange(bArr, 1, bArr.length - 2);
        String strByte2HexStr = HexUtil.byte2HexStr(Arrays.copyOfRange(bArr, bArr.length - 2, bArr.length - 1));
        byte[] bArrHexStringToByte = HexUtil.hexStringToByte(HexUtil.byte2HexStr(bArrCopyOfRange).replaceAll(" 7D 02", FLAG_7E).replaceAll(" 7D 01", FLAG_7D).replaceAll(" ", ""));
        if (strByte2HexStr.equals(HexUtil.getBCC(bArrHexStringToByte))) {
            return bArrHexStringToByte;
        }
        return null;
    }

    public static byte[] check808Data(byte[] bArr, boolean z) {
        return check808Data(bArr);
    }

    public static byte[] check808DataThrows(byte[] bArr) throws Exception {
        byte[] bArrCopyOfRange = Arrays.copyOfRange(bArr, 1, bArr.length - 2);
        String strByte2HexStr = HexUtil.byte2HexStr(Arrays.copyOfRange(bArr, bArr.length - 2, bArr.length - 1));
        byte[] bArrHexStringToByte = HexUtil.hexStringToByte(HexUtil.byte2HexStr(bArrCopyOfRange).replaceAll(" 7D 02", FLAG_7E).replaceAll(" 7D 01", FLAG_7D).replaceAll(" ", ""));
        if (strByte2HexStr.equals(HexUtil.getBCC(bArrHexStringToByte))) {
            return bArrHexStringToByte;
        }
        throw new Exception("计算校验码失败： " + HexUtil.byte2HexStr(bArr));
    }

    public static JTT808Bean resolve808(byte[] bArr) {
        JTT808Bean jTT808Bean = new JTT808Bean();
        byte[] bArrCopyOfRange = Arrays.copyOfRange(bArr, 0, 2);
        byte[] bArrCopyOfRange2 = Arrays.copyOfRange(bArr, 2, 4);
        byte[] bArrCopyOfRange3 = Arrays.copyOfRange(bArr, 4, 10);
        byte[] bArrCopyOfRange4 = Arrays.copyOfRange(bArr, 10, 12);
        jTT808Bean.setMsgId(bArrCopyOfRange);
        jTT808Bean.setMsgBodyAttributes(bArrCopyOfRange2);
        jTT808Bean.setPhoneNumber(bArrCopyOfRange3);
        jTT808Bean.setMsgFlowNumber(bArrCopyOfRange4);
        jTT808Bean.setReplyFlowNumber(Arrays.copyOfRange(bArr, 12, 14));
        if (33024 == jTT808Bean.getMsgId() || 33025 == jTT808Bean.getMsgId()) {
            byte b = bArr[14];
            byte[] bArrCopyOfRange5 = Arrays.copyOfRange(bArr, 15, bArr.length);
            jTT808Bean.setReplyResult(b);
            jTT808Bean.setAuthenticationCode(bArrCopyOfRange5);
        } else if (32769 == jTT808Bean.getMsgId()) {
            byte[] bArrCopyOfRange6 = Arrays.copyOfRange(bArr, 14, 16);
            jTT808Bean.setReplyResult(bArr[bArr.length - 1]);
            jTT808Bean.setReturnMsgId(bArrCopyOfRange6);
        }
        return jTT808Bean;
    }

    public static Header808Bean resolve808ToHeader(byte[] bArr) {
        Header808Bean header808Bean = new Header808Bean();
        byte[] bArrCopyOfRange = Arrays.copyOfRange(bArr, 0, 2);
        byte[] bArrCopyOfRange2 = Arrays.copyOfRange(bArr, 2, 4);
        byte[] bArrCopyOfRange3 = Arrays.copyOfRange(bArr, 4, 10);
        byte[] bArrCopyOfRange4 = Arrays.copyOfRange(bArr, 10, 12);
        header808Bean.setMsgID(ByteUtil.bytes2Int(bArrCopyOfRange));
        header808Bean.setMobile(HexUtil.byte2HexStrNoSpace(bArrCopyOfRange3));
        header808Bean.setSeqNO(ByteUtil.bytes2Int(bArrCopyOfRange4));
        Header808Bean.BodyAttrBean bodyAttrBean = new Header808Bean.BodyAttrBean();
        bodyAttrBean.setBodyLength(BitOperator.msgHeaderGetBodyLength(bArrCopyOfRange2));
        String strByteToBit = ByteUtil.byteToBit(bArrCopyOfRange2[0]);
        bodyAttrBean.setEncrypt(!"000".equals(strByteToBit.substring(3, 6)));
        bodyAttrBean.setSplit(!MessageService.MSG_DB_READY_REPORT.equals(strByteToBit.substring(2, 3)));
        header808Bean.setBodyAttr(bodyAttrBean);
        return header808Bean;
    }

    private static byte[] msgBodyAttributes(int i, int i2) {
        byte[] bArrNumToByteArray = BitOperator.numToByteArray(i, 2);
        String str = "" + ((int) ((byte) ((bArrNumToByteArray[0] >> 1) & 1))) + ((int) ((byte) ((bArrNumToByteArray[0] >> 0) & 1))) + ((int) ((byte) ((bArrNumToByteArray[1] >> 7) & 1))) + ((int) ((byte) ((bArrNumToByteArray[1] >> 6) & 1))) + ((int) ((byte) ((bArrNumToByteArray[1] >> 5) & 1))) + ((int) ((byte) ((bArrNumToByteArray[1] >> 4) & 1))) + ((int) ((byte) ((bArrNumToByteArray[1] >> 3) & 1))) + ((int) ((byte) ((bArrNumToByteArray[1] >> 2) & 1))) + ((int) ((byte) ((bArrNumToByteArray[1] >> 1) & 1))) + ((int) ((byte) ((bArrNumToByteArray[1] >> 0) & 1)));
        String str2 = SocketConfig.JT808HEADER_ENCRYPT;
        String strValueOf = String.valueOf(i2);
        String str3 = SocketConfig.JT808HEADER_RESERVE;
        return BitOperator.numToByteArray(Integer.parseInt(str3 + strValueOf + str2 + str, 2), 2);
    }
}
