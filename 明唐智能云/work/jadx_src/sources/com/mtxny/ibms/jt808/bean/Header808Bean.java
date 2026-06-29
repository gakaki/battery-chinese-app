package com.mtxny.ibms.jt808.bean;

/* JADX INFO: loaded from: classes2.dex */
public class Header808Bean {
    private BodyAttrBean bodyAttr;
    private String mobile;
    private int msgID;
    private int seqNO;

    public String getMobile() {
        return this.mobile;
    }

    public void setMobile(String str) {
        this.mobile = str;
    }

    public int getMsgID() {
        return this.msgID;
    }

    public void setMsgID(int i) {
        this.msgID = i;
    }

    public BodyAttrBean getBodyAttr() {
        return this.bodyAttr;
    }

    public void setBodyAttr(BodyAttrBean bodyAttrBean) {
        this.bodyAttr = bodyAttrBean;
    }

    public int getSeqNO() {
        return this.seqNO;
    }

    public void setSeqNO(int i) {
        this.seqNO = i;
    }

    public static class BodyAttrBean {
        private int bodyLength;
        private boolean encrypt;
        private boolean split;

        public boolean isSplit() {
            return this.split;
        }

        public void setSplit(boolean z) {
            this.split = z;
        }

        public boolean isEncrypt() {
            return this.encrypt;
        }

        public void setEncrypt(boolean z) {
            this.encrypt = z;
        }

        public int getBodyLength() {
            return this.bodyLength;
        }

        public void setBodyLength(int i) {
            this.bodyLength = i;
        }

        public String toString() {
            return "BodyAttrBean{split=" + this.split + ", encrypt=" + this.encrypt + ", bodyLength=" + this.bodyLength + '}';
        }
    }

    public String toString() {
        return "Header808Bean{mobile='" + this.mobile + "', msgID=" + this.msgID + ", bodyAttr=" + this.bodyAttr.toString() + ", seqNO=" + this.seqNO + '}';
    }
}
