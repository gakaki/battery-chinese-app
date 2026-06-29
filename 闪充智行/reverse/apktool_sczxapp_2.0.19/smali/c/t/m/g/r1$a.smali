.class public abstract Lc/t/m/g/r1$a;
.super Landroid/os/Binder;
.source "TML"

# interfaces
.implements Lc/t/m/g/r1;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lc/t/m/g/r1;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lc/t/m/g/r1$a$a;
    }
.end annotation


# direct methods
.method public static a(Landroid/os/IBinder;)Lc/t/m/g/r1;
    .locals 2

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    const-string v0, "com.heytap.openid.IOpenID"

    .line 1
    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 2
    instance-of v1, v0, Lc/t/m/g/r1;

    if-nez v1, :cond_1

    goto :goto_0

    .line 5
    :cond_1
    check-cast v0, Lc/t/m/g/r1;

    return-object v0

    .line 6
    :cond_2
    :goto_0
    new-instance v0, Lc/t/m/g/r1$a$a;

    invoke-direct {v0, p0}, Lc/t/m/g/r1$a$a;-><init>(Landroid/os/IBinder;)V

    return-object v0
.end method
