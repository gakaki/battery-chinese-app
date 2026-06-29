package com.uc.crashsdk.a;

import anet.channel.util.HttpConstant;
import com.alibaba.sdk.android.feedback.xblink.webview.XBHybridWebView;
import com.taobao.accs.ErrorCode;
import org.apache.commons.net.nntp.NNTPReply;
import org.apache.commons.net.smtp.SMTPReply;

/* JADX INFO: compiled from: ProGuard */
/* JADX INFO: loaded from: classes2.dex */
public class e implements Runnable {
    static final /* synthetic */ boolean a = !e.class.desiredAssertionStatus();
    private final int b;
    private final Object[] c;

    public e(int i) {
        this.b = i;
        this.c = null;
    }

    public e(int i, Object[] objArr) {
        this.b = i;
        this.c = objArr;
    }

    @Override // java.lang.Runnable
    public void run() {
        int i = this.b;
        if (i == 10) {
            f.a(i, this.c);
            return;
        }
        if (i == 500) {
            d.a(i);
            return;
        }
        if (i == 700) {
            com.uc.crashsdk.f.b(i);
            return;
        }
        if (i == 800) {
            g.a(i);
            return;
        }
        if (i != 201 && i != 202) {
            switch (i) {
                case 100:
                case 101:
                case 102:
                case 103:
                case 104:
                    com.uc.crashsdk.b.a(i);
                    return;
                default:
                    switch (i) {
                        case 301:
                        case ErrorCode.DM_DEVICEID_INVALID /* 302 */:
                        case ErrorCode.DM_APPKEY_INVALID /* 303 */:
                            h.a(i, this.c);
                            return;
                        default:
                            switch (i) {
                                case 401:
                                case XBHybridWebView.NOTIFY_PAGE_ERROR /* 402 */:
                                case 403:
                                    break;
                                default:
                                    switch (i) {
                                        case XBHybridWebView.NOTIFY_SAVE_IMAGE_FAIL /* 405 */:
                                        case XBHybridWebView.NOTIFY_TOOL_BAR_SETTING /* 406 */:
                                        case 407:
                                        case 408:
                                        case 409:
                                        case 410:
                                        case NNTPReply.NO_SUCH_NEWSGROUP /* 411 */:
                                        case NNTPReply.NO_NEWSGROUP_SELECTED /* 412 */:
                                        case 413:
                                        case 414:
                                        case 415:
                                        case HttpConstant.SC_REQUESTED_RANGE_NOT_SATISFIABLE /* 416 */:
                                            break;
                                        default:
                                            a.d("crashsdk", "Unknown async runnable: " + toString());
                                            if (!a) {
                                                throw new AssertionError();
                                            }
                                            return;
                                    }
                                    break;
                            }
                            com.uc.crashsdk.e.a(this.b, this.c);
                            return;
                    }
            }
        }
        com.uc.crashsdk.a.a(this.b);
    }

    public final boolean a() {
        int i = this.b;
        if (i != 451 && i != 452) {
            switch (i) {
                case 351:
                case 352:
                case 353:
                case SMTPReply.START_MAIL_INPUT /* 354 */:
                    return h.b(i, this.c);
                default:
                    switch (i) {
                        case 751:
                        case 752:
                        case 753:
                        case 754:
                        case 755:
                        case 756:
                            return com.uc.crashsdk.f.a(i, this.c);
                        default:
                            a.d("crashsdk", "Unknown sync runnable: " + toString());
                            if (a) {
                                return false;
                            }
                            throw new AssertionError();
                    }
            }
        }
        return com.uc.crashsdk.e.b(this.b, this.c);
    }

    public String toString() {
        return super.toString() + "@action_" + this.b;
    }
}
