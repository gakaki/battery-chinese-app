.class public Lcom/ali/telescope/internal/plugins/memleak/LeakResult$LeakItem;
.super Ljava/lang/Object;
.source "LeakResult.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ali/telescope/internal/plugins/memleak/LeakResult;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "LeakItem"
.end annotation


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/ali/telescope/internal/plugins/memleak/LeakResult$LeakItem;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public key:Ljava/lang/String;

.field private keyBytes:[B

.field public leakClass:Ljava/lang/String;

.field public leakTrace:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 125
    new-instance v0, Lcom/ali/telescope/internal/plugins/memleak/LeakResult$LeakItem$1;

    invoke-direct {v0}, Lcom/ali/telescope/internal/plugins/memleak/LeakResult$LeakItem$1;-><init>()V

    sput-object v0, Lcom/ali/telescope/internal/plugins/memleak/LeakResult$LeakItem;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 103
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method protected constructor <init>(Landroid/os/Parcel;)V
    .locals 1

    .line 105
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 106
    invoke-virtual {p1}, Landroid/os/Parcel;->createStringArray()[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/ali/telescope/internal/plugins/memleak/LeakResult$LeakItem;->leakTrace:[Ljava/lang/String;

    .line 107
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/ali/telescope/internal/plugins/memleak/LeakResult$LeakItem;->key:Ljava/lang/String;

    .line 108
    invoke-virtual {p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v0

    iput-object v0, p0, Lcom/ali/telescope/internal/plugins/memleak/LeakResult$LeakItem;->keyBytes:[B

    .line 109
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/ali/telescope/internal/plugins/memleak/LeakResult$LeakItem;->leakClass:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$000(Lcom/ali/telescope/internal/plugins/memleak/LeakResult$LeakItem;)[B
    .locals 0

    .line 93
    iget-object p0, p0, Lcom/ali/telescope/internal/plugins/memleak/LeakResult$LeakItem;->keyBytes:[B

    return-object p0
.end method


# virtual methods
.method public describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 0

    .line 114
    iget-object p2, p0, Lcom/ali/telescope/internal/plugins/memleak/LeakResult$LeakItem;->leakTrace:[Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeStringArray([Ljava/lang/String;)V

    .line 115
    iget-object p2, p0, Lcom/ali/telescope/internal/plugins/memleak/LeakResult$LeakItem;->key:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 116
    iget-object p2, p0, Lcom/ali/telescope/internal/plugins/memleak/LeakResult$LeakItem;->keyBytes:[B

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 117
    iget-object p2, p0, Lcom/ali/telescope/internal/plugins/memleak/LeakResult$LeakItem;->leakClass:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return-void
.end method
