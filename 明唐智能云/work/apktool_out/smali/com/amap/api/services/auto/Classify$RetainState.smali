.class public Lcom/amap/api/services/auto/Classify$RetainState;
.super Ljava/lang/Object;
.source "Classify.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/amap/api/services/auto/Classify;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "RetainState"
.end annotation


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/amap/api/services/auto/Classify$RetainState;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public classifyBusinessType:Ljava/lang/String;

.field public classifyConf:Ljava/lang/String;

.field public classifyRetainLevel2:Ljava/lang/String;

.field public level2All:Ljava/lang/String;

.field public newClassifyCityadcode:Ljava/lang/String;

.field public newClassifyFlag:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 531
    new-instance v0, Lcom/amap/api/services/auto/Classify$RetainState$1;

    invoke-direct {v0}, Lcom/amap/api/services/auto/Classify$RetainState$1;-><init>()V

    sput-object v0, Lcom/amap/api/services/auto/Classify$RetainState;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 520
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method protected constructor <init>(Landroid/os/Parcel;)V
    .locals 1

    .line 522
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 523
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/services/auto/Classify$RetainState;->classifyBusinessType:Ljava/lang/String;

    .line 524
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/services/auto/Classify$RetainState;->classifyConf:Ljava/lang/String;

    .line 525
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/services/auto/Classify$RetainState;->classifyRetainLevel2:Ljava/lang/String;

    .line 526
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/services/auto/Classify$RetainState;->level2All:Ljava/lang/String;

    .line 527
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/services/auto/Classify$RetainState;->newClassifyCityadcode:Ljava/lang/String;

    .line 528
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/amap/api/services/auto/Classify$RetainState;->newClassifyFlag:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 0

    .line 550
    iget-object p2, p0, Lcom/amap/api/services/auto/Classify$RetainState;->classifyBusinessType:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 551
    iget-object p2, p0, Lcom/amap/api/services/auto/Classify$RetainState;->classifyConf:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 552
    iget-object p2, p0, Lcom/amap/api/services/auto/Classify$RetainState;->classifyRetainLevel2:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 553
    iget-object p2, p0, Lcom/amap/api/services/auto/Classify$RetainState;->level2All:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 554
    iget-object p2, p0, Lcom/amap/api/services/auto/Classify$RetainState;->newClassifyCityadcode:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 555
    iget-object p2, p0, Lcom/amap/api/services/auto/Classify$RetainState;->newClassifyFlag:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return-void
.end method
