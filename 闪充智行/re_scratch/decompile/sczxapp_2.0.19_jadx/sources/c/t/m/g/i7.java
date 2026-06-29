package c.t.m.g;

import android.telephony.CellInfo;
import com.taobao.weex.el.parse.Operators;
import java.util.List;

/* JADX INFO: compiled from: TML */
/* JADX INFO: loaded from: classes.dex */
public class i7 extends h7 {
    public List<CellInfo> f;

    public i7() {
        this.a = "CELL_TYPE_CELLINFOS";
    }

    @Override // c.t.m.g.h7
    public void c() {
        super.c();
        this.f = null;
    }

    public String toString() {
        return "TxSystemCellInfo{cellInfos=" + this.f + ", mCellType='" + this.a + "', mGetFromSystemTime=" + this.b + ", isFromListenChanged=" + this.f124c + ", mLastTxCellInfo=" + this.d + ", mTxCellInfoUpdateTime=" + this.e + Operators.BLOCK_END;
    }
}
