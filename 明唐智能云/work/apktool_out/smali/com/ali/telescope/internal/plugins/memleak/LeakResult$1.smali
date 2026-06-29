.class final Lcom/ali/telescope/internal/plugins/memleak/LeakResult$1;
.super Ljava/lang/Object;
.source "LeakResult.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ali/telescope/internal/plugins/memleak/LeakResult;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Lcom/ali/telescope/internal/plugins/memleak/LeakResult;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Landroid/os/Parcel;)Lcom/ali/telescope/internal/plugins/memleak/LeakResult;
    .locals 1

    .line 43
    new-instance v0, Lcom/ali/telescope/internal/plugins/memleak/LeakResult;

    invoke-direct {v0, p1}, Lcom/ali/telescope/internal/plugins/memleak/LeakResult;-><init>(Landroid/os/Parcel;)V

    return-object v0
.end method

.method public a(I)[Lcom/ali/telescope/internal/plugins/memleak/LeakResult;
    .locals 0

    .line 48
    new-array p1, p1, [Lcom/ali/telescope/internal/plugins/memleak/LeakResult;

    return-object p1
.end method

.method public synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .locals 0

    .line 40
    invoke-virtual {p0, p1}, Lcom/ali/telescope/internal/plugins/memleak/LeakResult$1;->a(Landroid/os/Parcel;)Lcom/ali/telescope/internal/plugins/memleak/LeakResult;

    move-result-object p1

    return-object p1
.end method

.method public synthetic newArray(I)[Ljava/lang/Object;
    .locals 0

    .line 40
    invoke-virtual {p0, p1}, Lcom/ali/telescope/internal/plugins/memleak/LeakResult$1;->a(I)[Lcom/ali/telescope/internal/plugins/memleak/LeakResult;

    move-result-object p1

    return-object p1
.end method
