package c.t.m.g;

import android.telephony.CellLocation;
import android.telephony.SignalStrength;
import com.taobao.weex.el.parse.Operators;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class j7 extends h7 {
    public CellLocation f;
    public SignalStrength g;

    public j7() {
        this.a = "CELL_TYPE_CELLLOCATION";
    }

    @Override // c.t.m.g.h7
    public void c() {
        super.c();
        this.f = null;
        this.g = null;
    }

    public String toString() {
        return "TxSystemCellLocation{cellLocation=" + this.f + ", strength=" + this.g + ", mCellType='" + this.a + "', mGetFromSystemTime=" + this.b + ", isFromListenChanged=" + this.f124c + ", mLastTxCellInfo=" + this.d + ", mTxCellInfoUpdateTime=" + this.e + Operators.BLOCK_END;
    }
}
