package com.alibaba.sdk.android.feedback.xblink.g;

import com.alibaba.sdk.android.feedback.xblink.i.g;
import com.huawei.hms.push.constant.RemoteMessageConst;
import javax.net.ssl.HandshakeCompletedEvent;
import javax.net.ssl.HandshakeCompletedListener;

/* JADX INFO: loaded from: classes.dex */
class c implements HandshakeCompletedListener {
    final /* synthetic */ b a;

    c(b bVar) {
        this.a = bVar;
    }

    @Override // javax.net.ssl.HandshakeCompletedListener
    public void handshakeCompleted(HandshakeCompletedEvent handshakeCompletedEvent) {
        g.a(RemoteMessageConst.Notification.TAG, "Handshake finished!");
        g.a(RemoteMessageConst.Notification.TAG, "\t CipherSuite:" + handshakeCompletedEvent.getCipherSuite());
        g.a(RemoteMessageConst.Notification.TAG, "\t SessionId " + handshakeCompletedEvent.getSession());
        g.a(RemoteMessageConst.Notification.TAG, "\t PeerHost " + handshakeCompletedEvent.getSession().getPeerHost());
    }
}
