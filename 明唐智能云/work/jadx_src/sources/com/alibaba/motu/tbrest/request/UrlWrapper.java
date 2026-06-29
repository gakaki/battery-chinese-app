package com.alibaba.motu.tbrest.request;

import anetwork.channel.util.RequestConstant;
import com.alibaba.motu.tbrest.SendService;

/* JADX INFO: loaded from: classes.dex */
public class UrlWrapper {
    private static final int MAX_CONNECTION_TIME_OUT = 10000;
    private static final int MAX_READ_CONNECTION_STREAM_TIME_OUT = 60000;
    public static int mErrorCode;
    private static RestSslSocketFactory mRestSslSocketFactory;

    static {
        System.setProperty("http.keepAlive", RequestConstant.TRUE);
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Removed duplicated region for block: B:112:0x01f3 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:130:0x019f A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:75:0x018a  */
    /* JADX WARN: Type inference failed for: r1v10 */
    /* JADX WARN: Type inference failed for: r1v11 */
    /* JADX WARN: Type inference failed for: r1v14, types: [java.io.DataOutputStream] */
    /* JADX WARN: Type inference failed for: r1v37 */
    /* JADX WARN: Type inference failed for: r1v38 */
    /* JADX WARN: Type inference failed for: r1v9 */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static com.alibaba.motu.tbrest.request.BizResponse sendRequest(java.lang.String r8, java.lang.String r9, byte[] r10) throws java.lang.Throwable {
        /*
            Method dump skipped, instruction units count: 513
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.alibaba.motu.tbrest.request.UrlWrapper.sendRequest(java.lang.String, java.lang.String, byte[]):com.alibaba.motu.tbrest.request.BizResponse");
    }

    public static BizResponse sendRequest(String str, byte[] bArr) {
        String str2;
        String str3 = SendService.getInstance().appKey;
        if (SendService.getInstance().openHttp.booleanValue()) {
            str2 = "http://" + str + "/upload";
        } else {
            str2 = "https://" + str + "/upload";
        }
        return sendRequest(str3, str2, bArr);
    }

    public static BizResponse sendRequestByUrl(String str, byte[] bArr) {
        return sendRequest(SendService.getInstance().appKey, str, bArr);
    }
}
