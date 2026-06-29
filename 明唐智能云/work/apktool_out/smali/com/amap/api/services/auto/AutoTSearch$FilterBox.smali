.class public Lcom/amap/api/services/auto/AutoTSearch$FilterBox;
.super Ljava/lang/Object;
.source "AutoTSearch.java"

# interfaces
.implements Landroid/os/Parcelable;
.implements Ljava/lang/Cloneable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/amap/api/services/auto/AutoTSearch;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "FilterBox"
.end annotation


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/amap/api/services/auto/AutoTSearch$FilterBox;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private a:Ljava/lang/String;

.field private b:Ljava/lang/String;

.field private c:Ljava/lang/String;

.field private d:Ljava/lang/String;

.field private e:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 204
    new-instance v0, Lcom/amap/api/services/auto/AutoTSearch$FilterBox$1;

    invoke-direct {v0}, Lcom/amap/api/services/auto/AutoTSearch$FilterBox$1;-><init>()V

    sput-object v0, Lcom/amap/api/services/auto/AutoTSearch$FilterBox;->CREATOR:Landroid/os/Parcelable$Creator;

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

    .line 196
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 197
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/services/auto/AutoTSearch$FilterBox;->a:Ljava/lang/String;

    .line 198
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/services/auto/AutoTSearch$FilterBox;->b:Ljava/lang/String;

    .line 199
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/services/auto/AutoTSearch$FilterBox;->c:Ljava/lang/String;

    .line 200
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/services/auto/AutoTSearch$FilterBox;->d:Ljava/lang/String;

    .line 201
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/amap/api/services/auto/AutoTSearch$FilterBox;->e:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public clone()Lcom/amap/api/services/auto/AutoTSearch$FilterBox;
    .locals 2

    .line 233
    :try_start_0
    invoke-super {p0}, Ljava/lang/Object;->clone()Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/CloneNotSupportedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 235
    invoke-virtual {v0}, Ljava/lang/CloneNotSupportedException;->printStackTrace()V

    .line 237
    :goto_0
    new-instance v0, Lcom/amap/api/services/auto/AutoTSearch$FilterBox;

    invoke-direct {v0}, Lcom/amap/api/services/auto/AutoTSearch$FilterBox;-><init>()V

    .line 238
    iget-object v1, p0, Lcom/amap/api/services/auto/AutoTSearch$FilterBox;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/amap/api/services/auto/AutoTSearch$FilterBox;->setRetainState(Ljava/lang/String;)V

    .line 239
    iget-object v1, p0, Lcom/amap/api/services/auto/AutoTSearch$FilterBox;->b:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/amap/api/services/auto/AutoTSearch$FilterBox;->setCheckedLevel(Ljava/lang/String;)V

    .line 240
    iget-object v1, p0, Lcom/amap/api/services/auto/AutoTSearch$FilterBox;->c:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/amap/api/services/auto/AutoTSearch$FilterBox;->setClassifyV2Data(Ljava/lang/String;)V

    .line 241
    iget-object v1, p0, Lcom/amap/api/services/auto/AutoTSearch$FilterBox;->d:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/amap/api/services/auto/AutoTSearch$FilterBox;->setClassifyV2Level2Data(Ljava/lang/String;)V

    .line 242
    iget-object v1, p0, Lcom/amap/api/services/auto/AutoTSearch$FilterBox;->e:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/amap/api/services/auto/AutoTSearch$FilterBox;->setClassifyV2Level3Data(Ljava/lang/String;)V

    return-object v0
.end method

.method public bridge synthetic clone()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 96
    invoke-virtual {p0}, Lcom/amap/api/services/auto/AutoTSearch$FilterBox;->clone()Lcom/amap/api/services/auto/AutoTSearch$FilterBox;

    move-result-object v0

    return-object v0
.end method

.method public describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getCheckedLevel()Ljava/lang/String;
    .locals 1

    .line 130
    iget-object v0, p0, Lcom/amap/api/services/auto/AutoTSearch$FilterBox;->b:Ljava/lang/String;

    return-object v0
.end method

.method public getClassifyV2Data()Ljava/lang/String;
    .locals 1

    .line 148
    iget-object v0, p0, Lcom/amap/api/services/auto/AutoTSearch$FilterBox;->c:Ljava/lang/String;

    return-object v0
.end method

.method public getClassifyV2Level2Data()Ljava/lang/String;
    .locals 1

    .line 166
    iget-object v0, p0, Lcom/amap/api/services/auto/AutoTSearch$FilterBox;->d:Ljava/lang/String;

    return-object v0
.end method

.method public getClassifyV2Level3Data()Ljava/lang/String;
    .locals 1

    .line 184
    iget-object v0, p0, Lcom/amap/api/services/auto/AutoTSearch$FilterBox;->e:Ljava/lang/String;

    return-object v0
.end method

.method public getRetainState()Ljava/lang/String;
    .locals 1

    .line 112
    iget-object v0, p0, Lcom/amap/api/services/auto/AutoTSearch$FilterBox;->a:Ljava/lang/String;

    return-object v0
.end method

.method public setCheckedLevel(Ljava/lang/String;)V
    .locals 0

    .line 139
    iput-object p1, p0, Lcom/amap/api/services/auto/AutoTSearch$FilterBox;->b:Ljava/lang/String;

    return-void
.end method

.method public setClassifyV2Data(Ljava/lang/String;)V
    .locals 0

    .line 157
    iput-object p1, p0, Lcom/amap/api/services/auto/AutoTSearch$FilterBox;->c:Ljava/lang/String;

    return-void
.end method

.method public setClassifyV2Level2Data(Ljava/lang/String;)V
    .locals 0

    .line 175
    iput-object p1, p0, Lcom/amap/api/services/auto/AutoTSearch$FilterBox;->d:Ljava/lang/String;

    return-void
.end method

.method public setClassifyV2Level3Data(Ljava/lang/String;)V
    .locals 0

    .line 193
    iput-object p1, p0, Lcom/amap/api/services/auto/AutoTSearch$FilterBox;->e:Ljava/lang/String;

    return-void
.end method

.method public setRetainState(Ljava/lang/String;)V
    .locals 0

    .line 121
    iput-object p1, p0, Lcom/amap/api/services/auto/AutoTSearch$FilterBox;->a:Ljava/lang/String;

    return-void
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 0

    .line 223
    iget-object p2, p0, Lcom/amap/api/services/auto/AutoTSearch$FilterBox;->a:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 224
    iget-object p2, p0, Lcom/amap/api/services/auto/AutoTSearch$FilterBox;->b:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 225
    iget-object p2, p0, Lcom/amap/api/services/auto/AutoTSearch$FilterBox;->c:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 226
    iget-object p2, p0, Lcom/amap/api/services/auto/AutoTSearch$FilterBox;->d:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 227
    iget-object p2, p0, Lcom/amap/api/services/auto/AutoTSearch$FilterBox;->e:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return-void
.end method
