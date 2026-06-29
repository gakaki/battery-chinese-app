.class public abstract Lcom/taobao/sophix/aidl/b$a;
.super Landroid/os/Binder;
.source "Sophix"

# interfaces
.implements Lcom/taobao/sophix/aidl/b;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/taobao/sophix/aidl/b;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/taobao/sophix/aidl/b$a$a;
    }
.end annotation


# direct methods
.method public static a()Lcom/taobao/sophix/aidl/b;
    .locals 1

    .line 125
    sget-object v0, Lcom/taobao/sophix/aidl/b$a$a;->a:Lcom/taobao/sophix/aidl/b;

    return-object v0
.end method

.method public static a(Landroid/os/IBinder;)Lcom/taobao/sophix/aidl/b;
    .locals 2

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    const-string v0, "com.taobao.sophix.aidl.IPatchStatusCallback"

    .line 36
    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 37
    instance-of v1, v0, Lcom/taobao/sophix/aidl/b;

    if-eqz v1, :cond_1

    .line 38
    check-cast v0, Lcom/taobao/sophix/aidl/b;

    return-object v0

    .line 40
    :cond_1
    new-instance v0, Lcom/taobao/sophix/aidl/b$a$a;

    invoke-direct {v0, p0}, Lcom/taobao/sophix/aidl/b$a$a;-><init>(Landroid/os/IBinder;)V

    return-object v0
.end method


# virtual methods
.method public onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .locals 3

    const/4 v0, 0x1

    const-string v1, "com.taobao.sophix.aidl.IPatchStatusCallback"

    if-eq p1, v0, :cond_1

    const v2, 0x5f4e5446

    if-eq p1, v2, :cond_0

    .line 73
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p1

    return p1

    .line 53
    :cond_0
    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v0

    .line 58
    :cond_1
    invoke-virtual {p2, v1}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 60
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 62
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p4

    .line 64
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 66
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    .line 67
    invoke-virtual {p0, p1, p4, v1, p2}, Lcom/taobao/sophix/aidl/b$a;->a(IILjava/lang/String;I)V

    .line 68
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v0
.end method
