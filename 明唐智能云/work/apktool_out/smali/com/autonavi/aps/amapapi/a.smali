.class public final Lcom/autonavi/aps/amapapi/a;
.super Ljava/lang/Object;
.source "AMapLocationStaticsEntity.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/autonavi/aps/amapapi/a;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private a:J

.field private b:J

.field private c:J

.field private d:J

.field private e:Ljava/lang/String;

.field private f:Ljava/lang/String;

.field private g:Ljava/lang/String;

.field private h:Ljava/lang/String;

.field private i:Ljava/lang/String;

.field private j:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 172
    new-instance v0, Lcom/autonavi/aps/amapapi/a$1;

    invoke-direct {v0}, Lcom/autonavi/aps/amapapi/a$1;-><init>()V

    sput-object v0, Lcom/autonavi/aps/amapapi/a;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    .line 20
    iput-wide v0, p0, Lcom/autonavi/aps/amapapi/a;->a:J

    .line 22
    iput-wide v0, p0, Lcom/autonavi/aps/amapapi/a;->b:J

    .line 24
    iput-wide v0, p0, Lcom/autonavi/aps/amapapi/a;->c:J

    .line 26
    iput-wide v0, p0, Lcom/autonavi/aps/amapapi/a;->d:J

    const-string v0, "first"

    .line 33
    iput-object v0, p0, Lcom/autonavi/aps/amapapi/a;->g:Ljava/lang/String;

    const-string v0, ""

    .line 35
    iput-object v0, p0, Lcom/autonavi/aps/amapapi/a;->h:Ljava/lang/String;

    .line 39
    iput-object v0, p0, Lcom/autonavi/aps/amapapi/a;->i:Ljava/lang/String;

    const/4 v0, 0x0

    .line 97
    iput-object v0, p0, Lcom/autonavi/aps/amapapi/a;->j:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final a()J
    .locals 9

    .line 43
    iget-wide v0, p0, Lcom/autonavi/aps/amapapi/a;->d:J

    iget-wide v2, p0, Lcom/autonavi/aps/amapapi/a;->c:J

    sub-long v4, v0, v2

    const-wide/16 v6, 0x0

    cmp-long v8, v4, v6

    if-gtz v8, :cond_0

    return-wide v6

    :cond_0
    sub-long/2addr v0, v2

    return-wide v0
.end method

.method public final a(J)V
    .locals 0

    .line 63
    iput-wide p1, p0, Lcom/autonavi/aps/amapapi/a;->c:J

    return-void
.end method

.method public final a(Ljava/lang/String;)V
    .locals 0

    .line 55
    iput-object p1, p0, Lcom/autonavi/aps/amapapi/a;->i:Ljava/lang/String;

    return-void
.end method

.method public final b()Ljava/lang/String;
    .locals 1

    .line 51
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/a;->i:Ljava/lang/String;

    return-object v0
.end method

.method public final b(J)V
    .locals 0

    .line 71
    iput-wide p1, p0, Lcom/autonavi/aps/amapapi/a;->d:J

    return-void
.end method

.method public final b(Ljava/lang/String;)V
    .locals 0

    .line 94
    iput-object p1, p0, Lcom/autonavi/aps/amapapi/a;->j:Ljava/lang/String;

    return-void
.end method

.method public final c()Ljava/lang/String;
    .locals 1

    .line 90
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/a;->j:Ljava/lang/String;

    return-object v0
.end method

.method public final c(J)V
    .locals 0

    .line 79
    iput-wide p1, p0, Lcom/autonavi/aps/amapapi/a;->a:J

    return-void
.end method

.method public final c(Ljava/lang/String;)V
    .locals 0

    .line 104
    iput-object p1, p0, Lcom/autonavi/aps/amapapi/a;->e:Ljava/lang/String;

    return-void
.end method

.method public final d()Ljava/lang/String;
    .locals 1

    .line 100
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/a;->e:Ljava/lang/String;

    return-object v0
.end method

.method public final d(J)V
    .locals 0

    .line 87
    iput-wide p1, p0, Lcom/autonavi/aps/amapapi/a;->b:J

    return-void
.end method

.method public final d(Ljava/lang/String;)V
    .locals 0

    .line 112
    iput-object p1, p0, Lcom/autonavi/aps/amapapi/a;->f:Ljava/lang/String;

    return-void
.end method

.method public final describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public final e()Ljava/lang/String;
    .locals 1

    .line 108
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/a;->f:Ljava/lang/String;

    return-object v0
.end method

.method public final e(Ljava/lang/String;)V
    .locals 0

    .line 120
    iput-object p1, p0, Lcom/autonavi/aps/amapapi/a;->g:Ljava/lang/String;

    return-void
.end method

.method public final f()Ljava/lang/String;
    .locals 1

    .line 116
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/a;->g:Ljava/lang/String;

    return-object v0
.end method

.method public final f(Ljava/lang/String;)V
    .locals 0

    .line 128
    iput-object p1, p0, Lcom/autonavi/aps/amapapi/a;->h:Ljava/lang/String;

    return-void
.end method

.method public final g()Ljava/lang/String;
    .locals 1

    .line 124
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/a;->h:Ljava/lang/String;

    return-object v0
.end method

.method public final h()J
    .locals 5

    .line 133
    iget-wide v0, p0, Lcom/autonavi/aps/amapapi/a;->b:J

    iget-wide v2, p0, Lcom/autonavi/aps/amapapi/a;->a:J

    cmp-long v4, v0, v2

    if-gtz v4, :cond_0

    const-wide/16 v0, 0x0

    return-wide v0

    :cond_0
    sub-long/2addr v0, v2

    return-wide v0
.end method

.method public final writeToParcel(Landroid/os/Parcel;I)V
    .locals 2

    .line 152
    :try_start_0
    iget-object p2, p0, Lcom/autonavi/aps/amapapi/a;->e:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 153
    iget-object p2, p0, Lcom/autonavi/aps/amapapi/a;->f:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 154
    iget-object p2, p0, Lcom/autonavi/aps/amapapi/a;->g:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 155
    iget-object p2, p0, Lcom/autonavi/aps/amapapi/a;->h:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 156
    iget-object p2, p0, Lcom/autonavi/aps/amapapi/a;->j:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 157
    iget-wide v0, p0, Lcom/autonavi/aps/amapapi/a;->a:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 158
    iget-wide v0, p0, Lcom/autonavi/aps/amapapi/a;->b:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 159
    iget-wide v0, p0, Lcom/autonavi/aps/amapapi/a;->c:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 160
    iget-wide v0, p0, Lcom/autonavi/aps/amapapi/a;->d:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 161
    iget-object p2, p0, Lcom/autonavi/aps/amapapi/a;->i:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method
