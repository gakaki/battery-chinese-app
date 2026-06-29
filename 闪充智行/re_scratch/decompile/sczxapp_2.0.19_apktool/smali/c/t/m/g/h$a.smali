.class public Lc/t/m/g/h$a;
.super Lc/t/m/g/r4;
.source "TML"

# interfaces
.implements Lc/t/m/g/u2;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lc/t/m/g/h;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field public volatile c:Ljava/lang/String;

.field public volatile d:I


# direct methods
.method public constructor <init>(Ljava/lang/String;I)V
    .locals 1

    .line 1
    invoke-direct {p0}, Lc/t/m/g/r4;-><init>()V

    const/4 v0, 0x0

    .line 2
    iput v0, p0, Lc/t/m/g/h$a;->d:I

    .line 5
    invoke-static {p1}, Lc/t/m/g/b5;->a(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, ""

    .line 6
    iput-object p1, p0, Lc/t/m/g/h$a;->c:Ljava/lang/String;

    goto :goto_0

    .line 8
    :cond_0
    iput-object p1, p0, Lc/t/m/g/h$a;->c:Ljava/lang/String;

    .line 10
    :goto_0
    iput p2, p0, Lc/t/m/g/h$a;->d:I

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public final a([B)V
    .locals 6

    .line 1
    invoke-static {p1}, Lc/t/m/g/y3;->a([B)[B

    move-result-object v0

    .line 2
    array-length v1, v0

    invoke-static {v1}, Lc/t/m/g/v3;->a(I)[B

    move-result-object v1

    .line 4
    array-length v2, v1

    const/4 v3, 0x1

    add-int/2addr v2, v3

    array-length v4, v0

    add-int/2addr v2, v4

    new-array v2, v2, [B

    const/4 v4, 0x0

    .line 5
    aput-byte v3, v2, v4

    .line 6
    array-length v5, v1

    invoke-static {v1, v4, v2, v3, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 7
    array-length v1, v1

    add-int/2addr v1, v3

    array-length v3, v0

    invoke-static {v0, v4, v2, v1, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    const-string v0, "fc_gps_for_navi"

    .line 9
    invoke-static {v0}, Lc/t/m/g/f4;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 10
    invoke-static {v2, v0}, Lc/t/m/g/f4;->a([BLjava/lang/String;)[B

    move-result-object v0

    .line 12
    invoke-static {}, Lc/t/m/g/u4;->a()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 13
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "start upload:strBytes="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    array-length p1, p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ",encBytes="

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length p1, v0

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "GpsNaviPro"

    invoke-static {v1, p1}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 15
    :cond_0
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lc/t/m/g/d4;->b:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "?type=sdk&key=5e1fe70424035ee83066ac22b24f31dc"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lc/t/m/g/h;->b(Ljava/lang/String;)Ljava/lang/String;

    .line 17
    sget-object p1, Lc/t/m/g/v2;->b:Lc/t/m/g/v2;

    invoke-static {}, Lc/t/m/g/h;->g()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v1, v0, p0}, Lc/t/m/g/v2;->a(Ljava/lang/String;[BLc/t/m/g/u2;)Landroid/os/Bundle;

    return-void
.end method

.method public b(Ljava/lang/String;)V
    .locals 2

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "NaviGps,"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lc/t/m/g/h$a;->d:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "FC"

    invoke-static {v1, v0}, Lc/t/m/g/u4;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    invoke-static {}, Lc/t/m/g/u4;->a()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 3
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "upload success:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "GpsNaviPro"

    invoke-static {v0, p1}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public c()V
    .locals 3

    const-string v0, "GpsNaviPro"

    const-string v1, "upload str:"

    .line 1
    :try_start_0
    iget-object v2, p0, Lc/t/m/g/h$a;->c:Ljava/lang/String;

    invoke-static {v2}, Lc/t/m/g/b5;->a(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    .line 5
    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lc/t/m/g/h$a;->c:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lc/t/m/g/u4;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 7
    iget-object v1, p0, Lc/t/m/g/h$a;->c:Ljava/lang/String;

    const-string v2, "UTF-8"

    invoke-virtual {v1, v2}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v1

    const-string v2, ""

    .line 8
    iput-object v2, p0, Lc/t/m/g/h$a;->c:Ljava/lang/String;

    .line 9
    invoke-virtual {p0, v1}, Lc/t/m/g/h$a;->a([B)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v1

    .line 11
    invoke-static {}, Lc/t/m/g/u4;->a()Z

    move-result v2

    if-eqz v2, :cond_1

    const-string v2, "upload error."

    .line 12
    invoke-static {v0, v2, v1}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_1
    :goto_0
    return-void
.end method
