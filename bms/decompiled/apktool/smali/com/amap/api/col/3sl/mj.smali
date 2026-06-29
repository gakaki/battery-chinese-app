.class public final Lcom/amap/api/col/3sl/mj;
.super Lcom/amap/api/col/3sl/oc;
.source "RobustFlatBufferBuilder.java"


# direct methods
.method constructor <init>(Ljava/nio/ByteBuffer;)V
    .locals 0

    .line 15
    invoke-direct {p0, p1}, Lcom/amap/api/col/3sl/oc;-><init>(Ljava/nio/ByteBuffer;)V

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/CharSequence;)I
    .locals 0

    .line 21
    :try_start_0
    invoke-super {p0, p1}, Lcom/amap/api/col/3sl/oc;->a(Ljava/lang/CharSequence;)I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    :catchall_0
    move-exception p1

    .line 23
    invoke-static {p1}, Lcom/amap/api/col/3sl/nv;->a(Ljava/lang/Throwable;)V

    const-string p1, ""

    .line 27
    invoke-super {p0, p1}, Lcom/amap/api/col/3sl/oc;->a(Ljava/lang/CharSequence;)I

    move-result p1

    return p1
.end method
