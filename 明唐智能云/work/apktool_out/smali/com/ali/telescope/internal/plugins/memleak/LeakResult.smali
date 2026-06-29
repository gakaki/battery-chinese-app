.class public Lcom/ali/telescope/internal/plugins/memleak/LeakResult;
.super Ljava/lang/Object;
.source "LeakResult.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ali/telescope/internal/plugins/memleak/LeakResult$LeakItem;
    }
.end annotation


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/ali/telescope/internal/plugins/memleak/LeakResult;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public hasLeak:Z

.field public leakList:[Lcom/ali/telescope/internal/plugins/memleak/LeakResult$LeakItem;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 40
    new-instance v0, Lcom/ali/telescope/internal/plugins/memleak/LeakResult$1;

    invoke-direct {v0}, Lcom/ali/telescope/internal/plugins/memleak/LeakResult$1;-><init>()V

    sput-object v0, Lcom/ali/telescope/internal/plugins/memleak/LeakResult;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method protected constructor <init>(Landroid/os/Parcel;)V
    .locals 1

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    sget-object v0, Lcom/ali/telescope/internal/plugins/memleak/LeakResult$LeakItem;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->createTypedArray(Landroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/ali/telescope/internal/plugins/memleak/LeakResult$LeakItem;

    iput-object v0, p0, Lcom/ali/telescope/internal/plugins/memleak/LeakResult;->leakList:[Lcom/ali/telescope/internal/plugins/memleak/LeakResult$LeakItem;

    .line 26
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-boolean p1, p0, Lcom/ali/telescope/internal/plugins/memleak/LeakResult;->hasLeak:Z

    return-void
.end method


# virtual methods
.method public describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method resolve()Lcom/ali/telescope/internal/plugins/memleak/LeakResult;
    .locals 6

    .line 53
    iget-boolean v0, p0, Lcom/ali/telescope/internal/plugins/memleak/LeakResult;->hasLeak:Z

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/memleak/LeakResult;->leakList:[Lcom/ali/telescope/internal/plugins/memleak/LeakResult$LeakItem;

    if-eqz v0, :cond_2

    .line 54
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    aget-object v3, v0, v2

    .line 55
    invoke-static {v3}, Lcom/ali/telescope/internal/plugins/memleak/LeakResult$LeakItem;->access$000(Lcom/ali/telescope/internal/plugins/memleak/LeakResult$LeakItem;)[B

    move-result-object v4

    if-eqz v4, :cond_0

    .line 56
    new-instance v4, Ljava/lang/String;

    invoke-static {v3}, Lcom/ali/telescope/internal/plugins/memleak/LeakResult$LeakItem;->access$000(Lcom/ali/telescope/internal/plugins/memleak/LeakResult$LeakItem;)[B

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/String;-><init>([B)V

    iput-object v4, v3, Lcom/ali/telescope/internal/plugins/memleak/LeakResult$LeakItem;->key:Ljava/lang/String;

    .line 58
    :cond_0
    iget-object v4, v3, Lcom/ali/telescope/internal/plugins/memleak/LeakResult$LeakItem;->leakTrace:[Ljava/lang/String;

    if-eqz v4, :cond_1

    iget-object v4, v3, Lcom/ali/telescope/internal/plugins/memleak/LeakResult$LeakItem;->leakTrace:[Ljava/lang/String;

    array-length v4, v4

    if-lez v4, :cond_1

    .line 59
    iget-object v4, v3, Lcom/ali/telescope/internal/plugins/memleak/LeakResult$LeakItem;->leakTrace:[Ljava/lang/String;

    iget-object v5, v3, Lcom/ali/telescope/internal/plugins/memleak/LeakResult$LeakItem;->leakTrace:[Ljava/lang/String;

    array-length v5, v5

    add-int/lit8 v5, v5, -0x1

    aget-object v4, v4, v5

    iput-object v4, v3, Lcom/ali/telescope/internal/plugins/memleak/LeakResult$LeakItem;->leakClass:Ljava/lang/String;

    goto :goto_1

    :cond_1
    const-string v4, ""

    .line 61
    iput-object v4, v3, Lcom/ali/telescope/internal/plugins/memleak/LeakResult$LeakItem;->leakClass:Ljava/lang/String;

    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .locals 12

    .line 69
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 70
    iget-boolean v1, p0, Lcom/ali/telescope/internal/plugins/memleak/LeakResult;->hasLeak:Z

    if-eqz v1, :cond_2

    const-string v1, "memory has leak\n"

    .line 71
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 72
    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/memleak/LeakResult;->leakList:[Lcom/ali/telescope/internal/plugins/memleak/LeakResult$LeakItem;

    if-eqz v1, :cond_3

    .line 73
    array-length v2, v1

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v2, :cond_3

    aget-object v5, v1, v4

    const-string v6, "leak item :\n"

    .line 74
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 75
    iget-object v6, v5, Lcom/ali/telescope/internal/plugins/memleak/LeakResult$LeakItem;->leakTrace:[Ljava/lang/String;

    const-string v7, "\n"

    if-eqz v6, :cond_0

    .line 76
    iget-object v6, v5, Lcom/ali/telescope/internal/plugins/memleak/LeakResult$LeakItem;->leakTrace:[Ljava/lang/String;

    array-length v8, v6

    const/4 v9, 0x0

    :goto_1
    if-ge v9, v8, :cond_0

    aget-object v10, v6, v9

    .line 77
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v9, v9, 0x1

    goto :goto_1

    .line 80
    :cond_0
    invoke-static {v5}, Lcom/ali/telescope/internal/plugins/memleak/LeakResult$LeakItem;->access$000(Lcom/ali/telescope/internal/plugins/memleak/LeakResult$LeakItem;)[B

    move-result-object v6

    if-eqz v6, :cond_1

    .line 81
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "key: "

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v8, Ljava/lang/String;

    invoke-static {v5}, Lcom/ali/telescope/internal/plugins/memleak/LeakResult$LeakItem;->access$000(Lcom/ali/telescope/internal/plugins/memleak/LeakResult$LeakItem;)[B

    move-result-object v9

    invoke-direct {v8, v9}, Ljava/lang/String;-><init>([B)V

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 83
    :cond_1
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "leak class: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v5, Lcom/ali/telescope/internal/plugins/memleak/LeakResult$LeakItem;->leakClass:Ljava/lang/String;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_2
    const-string v1, "no memory leak found"

    .line 87
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 89
    :cond_3
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 1

    .line 31
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/memleak/LeakResult;->leakList:[Lcom/ali/telescope/internal/plugins/memleak/LeakResult$LeakItem;

    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeTypedArray([Landroid/os/Parcelable;I)V

    .line 32
    iget-boolean p2, p0, Lcom/ali/telescope/internal/plugins/memleak/LeakResult;->hasLeak:Z

    int-to-byte p2, p2

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByte(B)V

    return-void
.end method
