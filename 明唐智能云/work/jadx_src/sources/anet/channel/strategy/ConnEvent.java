package anet.channel.strategy;

import kotlin.jvm.internal.LongCompanionObject;

/* JADX INFO: compiled from: Taobao */
/* JADX INFO: loaded from: classes.dex */
public class ConnEvent {
    public boolean isSuccess = false;
    public long connTime = LongCompanionObject.MAX_VALUE;
    public boolean isAccs = false;

    public String toString() {
        return this.isSuccess ? "ConnEvent#Success" : "ConnEvent#Fail";
    }
}
