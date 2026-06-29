package com.taobao.tao.log.message;

import android.content.Context;
import android.text.TextUtils;
import android.util.Log;
import com.taobao.android.tlog.protocol.TLogSecret;
import com.taobao.android.tlog.protocol.model.RequestResult;
import com.taobao.tao.log.CommandDataCenter;
import com.taobao.tao.log.TLogInitializer;
import com.taobao.tao.log.monitor.TLogStage;
import com.taobao.tao.log.task.PullTask;

/* JADX INFO: loaded from: classes2.dex */
public class SendMessage {
    private static String TAG = "SendMessage";

    public static void send(Context context, RequestResult requestResult) {
        send(context, requestResult, false);
    }

    public static void send(Context context, RequestResult requestResult, Boolean bool) {
        MessageReponse messageReponseSendMsg;
        TLogInitializer.getInstance().gettLogMonitor().stageInfo(TLogStage.MSG_SEND_COUNT, "SEND MESSAGE COUNT", "开始发送消息");
        MessageInfo messageInfo = new MessageInfo();
        messageInfo.context = context;
        messageInfo.content = requestResult.content;
        messageInfo.appKey = TLogInitializer.getInstance().getAppkey();
        messageInfo.ttid = TLogInitializer.getInstance().getTtid();
        messageInfo.deviceId = TLogInitializer.getUTDID();
        messageInfo.publicKeyDigest = TLogSecret.getInstance().getRsaMd5Value();
        MessageSender messageSender = TLogInitializer.getInstance().getMessageSender();
        if (messageSender != null) {
            if (bool.booleanValue()) {
                messageReponseSendMsg = messageSender.sendStartUp(messageInfo);
            } else {
                messageReponseSendMsg = messageSender.sendMsg(messageInfo);
            }
            if (messageReponseSendMsg != null && !TextUtils.isEmpty(messageReponseSendMsg.result) && !"no permission".equalsIgnoreCase(messageReponseSendMsg.result)) {
                CommandDataCenter.getInstance().onData(messageReponseSendMsg.serviceId, messageReponseSendMsg.userId, messageReponseSendMsg.dataId, messageReponseSendMsg.result.getBytes());
                return;
            }
            String str = TAG;
            StringBuilder sb = new StringBuilder();
            sb.append("send request message error,result is ");
            sb.append(messageReponseSendMsg != null ? messageReponseSendMsg.result : null);
            Log.e(str, sb.toString());
            TLogInitializer.getInstance().gettLogMonitor().stageError(TLogStage.MSG_SEND, "SEND MESSAGE", "发送消息后，收到的返回结果为空");
            return;
        }
        Log.e(TAG, "send request message error,you neee impl message sender ");
        TLogInitializer.getInstance().gettLogMonitor().stageError(TLogStage.MSG_SEND, "SEND MESSAGE", "发送消息失败，因为没有实现消息服务");
    }

    public static void pull(Context context) {
        MessageSender messageSender = TLogInitializer.getInstance().getMessageSender();
        if (messageSender != null) {
            MessageInfo messageInfo = new MessageInfo();
            messageInfo.context = context;
            messageInfo.appKey = TLogInitializer.getInstance().getAppkey();
            messageInfo.ttid = TLogInitializer.getInstance().getTtid();
            messageInfo.deviceId = TLogInitializer.getUTDID();
            messageInfo.publicKeyDigest = TLogSecret.getInstance().getRsaMd5Value();
            MessageReponse messageReponsePullMsg = messageSender.pullMsg(messageInfo);
            if (messageReponsePullMsg != null) {
                if (!TextUtils.isEmpty(messageReponsePullMsg.result) && !"no permission".equalsIgnoreCase(messageReponsePullMsg.result)) {
                    PullTask.getInstance().handle(messageReponsePullMsg);
                    return;
                }
                Log.d(TAG, "pull request message:" + messageReponsePullMsg.result);
            }
        }
    }
}
