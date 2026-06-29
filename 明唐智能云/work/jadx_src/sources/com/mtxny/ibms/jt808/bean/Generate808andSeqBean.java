package com.mtxny.ibms.jt808.bean;

/* JADX INFO: loaded from: classes2.dex */
public class Generate808andSeqBean {
    private byte[] bytes;
    private int seqNo;
    private long timestamp;

    public Generate808andSeqBean() {
    }

    public Generate808andSeqBean(int i, byte[] bArr) {
        this.seqNo = i;
        this.bytes = bArr;
    }

    public Generate808andSeqBean(int i, byte[] bArr, long j) {
        this.seqNo = i;
        this.bytes = bArr;
        this.timestamp = j;
    }

    public long getTimestamp() {
        return this.timestamp;
    }

    public void setTimestamp(long j) {
        this.timestamp = j;
    }

    public int getSeqNo() {
        return this.seqNo;
    }

    public void setSeqNo(int i) {
        this.seqNo = i;
    }

    public byte[] getBytes() {
        return this.bytes;
    }

    public void setBytes(byte[] bArr) {
        this.bytes = bArr;
    }
}
