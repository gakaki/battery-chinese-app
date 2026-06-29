.class public Lcom/tencent/tencentmap/lbssdk/officialservice/TencentRtkJni;
.super Ljava/lang/Object;
.source "TML"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static setData(ILjava/lang/String;Ljava/lang/String;)V
    .locals 2

    const/16 v0, 0x3e9

    if-ne p0, v0, :cond_0

    .line 1
    invoke-static {p1, p2}, Lc/t/m/g/u4;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 3
    :cond_0
    invoke-static {}, Lc/t/m/g/i2;->a()Lc/t/m/g/i2;

    move-result-object v0

    new-instance v1, Lc/t/m/g/n2;

    invoke-direct {v1, p0, p1, p2}, Lc/t/m/g/n2;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lc/t/m/g/i2;->a(Lc/t/m/g/j2;)V

    return-void
.end method

.method public static native setGlobalConfigStringValue([B[B)V
.end method

.method public static native startLog(Z)V
.end method

.method public static native startRtk(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIILjava/lang/String;ILjava/lang/String;)I
.end method

.method public static native stopRtk()I
.end method
