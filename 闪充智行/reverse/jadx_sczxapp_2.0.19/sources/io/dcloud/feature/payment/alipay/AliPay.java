package io.dcloud.feature.payment.alipay;

import android.content.Context;
import android.os.Handler;
import android.os.Message;
import com.alipay.sdk.app.PayTask;
import io.dcloud.application.DCLoudApplicationImpl;
import io.dcloud.feature.payment.AbsPaymentChannel;

/* JADX INFO: loaded from: classes2.dex */
public class AliPay extends AbsPaymentChannel {
    private static final int SDK_PAY_FLAG = 1;
    static String TAG = "AliPay";
    boolean DEBUG = false;
    private boolean isPayV2 = false;
    private Handler mHandler = new Handler() { // from class: io.dcloud.feature.payment.alipay.AliPay.2
        /* JADX WARN: Removed duplicated region for block: B:46:0x0137 A[Catch: Exception -> 0x0294, TryCatch #0 {Exception -> 0x0294, blocks: (B:6:0x000e, B:9:0x001e, B:11:0x0043, B:13:0x0075, B:15:0x0078, B:17:0x0081, B:19:0x008d, B:21:0x0095, B:22:0x009f, B:24:0x00a9, B:26:0x00b3, B:27:0x00bf, B:29:0x00c9, B:30:0x00d4, B:44:0x0131, B:46:0x0137, B:50:0x0146, B:54:0x0152, B:58:0x015e, B:62:0x0168, B:64:0x017d, B:67:0x0187, B:69:0x018f, B:97:0x0280, B:70:0x01a2, B:72:0x01ad, B:73:0x01bd, B:75:0x01c5, B:76:0x01d5, B:78:0x01dd, B:79:0x01ed, B:81:0x01f5, B:82:0x0208, B:84:0x0210, B:85:0x021f, B:87:0x0227, B:88:0x0239, B:90:0x0241, B:91:0x0253, B:93:0x025b, B:95:0x026f, B:32:0x00db, B:34:0x00ec, B:36:0x0109, B:38:0x011c), top: B:103:0x000e }] */
        /* JADX WARN: Removed duplicated region for block: B:63:0x017b  */
        @Override // android.os.Handler
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        public void handleMessage(android.os.Message r20) {
            /*
                Method dump skipped, instruction units count: 694
                To view this dump add '--comments-level debug' option
            */
            throw new UnsupportedOperationException("Method not decompiled: io.dcloud.feature.payment.alipay.AliPay.AnonymousClass2.handleMessage(android.os.Message):void");
        }
    };

    @Override // io.dcloud.feature.payment.AbsPaymentChannel
    protected void installService() {
    }

    @Override // io.dcloud.feature.payment.AbsPaymentChannel
    protected void request(final String str) {
        new Thread(new Runnable() { // from class: io.dcloud.feature.payment.alipay.AliPay.1
            @Override // java.lang.Runnable
            public void run() {
                Object objPayV2;
                AliPay.this.isPayV2 = !str.contains("mobile.securitypay.pay");
                PayTask payTask = new PayTask(AliPay.this.mWebview.getActivity());
                if (!AliPay.this.isPayV2) {
                    objPayV2 = payTask.pay(str, true);
                } else {
                    objPayV2 = payTask.payV2(str, true);
                }
                Message message = new Message();
                message.what = 1;
                message.obj = objPayV2;
                AliPay.this.mHandler.sendMessage(message);
            }
        }).start();
    }

    @Override // io.dcloud.feature.payment.AbsPaymentChannel
    public void init(Context context) {
        super.init(context);
        this.description = DCLoudApplicationImpl.self().getContext().getString(R.string.dcloud_feature_alipay_plugin_name);
        this.serviceReady = true;
    }
}
