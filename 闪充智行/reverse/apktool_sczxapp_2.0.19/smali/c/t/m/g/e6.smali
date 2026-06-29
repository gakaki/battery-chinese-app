.class public Lc/t/m/g/e6;
.super Ljava/lang/Object;
.source "TML"


# static fields
.field public static a:Z = false

.field public static b:I = 0x0

.field public static c:Z = false


# direct methods
.method public static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public static a(I)F
    .locals 2

    .line 15
    sget-boolean v0, Lc/t/m/g/e6;->c:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    sget-boolean v0, Lc/t/m/g/e6;->a:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    and-int/lit8 p0, p0, 0x10

    if-eqz p0, :cond_1

    const p0, 0x3f666666    # 0.9f

    return p0

    :cond_1
    :goto_0
    return v1
.end method

.method public static a()I
    .locals 2

    .line 9
    sget-boolean v0, Lc/t/m/g/e6;->c:Z

    if-eqz v0, :cond_1

    sget-boolean v0, Lc/t/m/g/e6;->a:Z

    if-eqz v0, :cond_0

    goto :goto_0

    .line 13
    :cond_0
    sget v0, Lc/t/m/g/e6;->b:I

    return v0

    .line 14
    :cond_1
    :goto_0
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "fakeReason 0,"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-boolean v1, Lc/t/m/g/e6;->c:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-boolean v1, Lc/t/m/g/e6;->a:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "AntiMockProvider"

    invoke-static {v1, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    const/4 v0, 0x0

    return v0
.end method

.method public static a(IZ)V
    .locals 3

    const-string v0, "AntiMockProvider"

    if-nez p1, :cond_0

    .line 2
    sget v1, Lc/t/m/g/e6;->b:I

    and-int v2, v1, p0

    if-eqz v2, :cond_0

    sub-int/2addr v1, p0

    .line 3
    sput v1, Lc/t/m/g/e6;->b:I

    .line 4
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v1

    if-eqz v1, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "delete fakeReason "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    if-eqz p1, :cond_1

    .line 6
    sget p1, Lc/t/m/g/e6;->b:I

    and-int v1, p1, p0

    if-nez v1, :cond_1

    add-int/2addr p1, p0

    .line 7
    sput p1, Lc/t/m/g/e6;->b:I

    .line 8
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result p1

    if-eqz p1, :cond_1

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "add fakeReason "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method public static a(Z)V
    .locals 0

    .line 1
    sput-boolean p0, Lc/t/m/g/e6;->c:Z

    return-void
.end method

.method public static b(Z)V
    .locals 0

    .line 1
    sput-boolean p0, Lc/t/m/g/e6;->a:Z

    return-void
.end method

.method public static b()Z
    .locals 1

    .line 2
    sget-boolean v0, Lc/t/m/g/e6;->a:Z

    return v0
.end method

.method public static c()V
    .locals 1

    const/4 v0, 0x0

    .line 1
    sput v0, Lc/t/m/g/e6;->b:I

    return-void
.end method
