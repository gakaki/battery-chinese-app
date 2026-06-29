.class public final Lcom/autonavi/aps/amapapi/d;
.super Ljava/lang/Object;
.source "DNSIPDelegate.java"


# instance fields
.field private a:[Ljava/lang/String;

.field private b:Ljava/lang/String;

.field private c:Ljava/lang/String;

.field private d:Z

.field private e:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 11
    iput-boolean v0, p0, Lcom/autonavi/aps/amapapi/d;->d:Z

    .line 13
    iput-boolean v0, p0, Lcom/autonavi/aps/amapapi/d;->e:Z

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/String;)V
    .locals 0

    .line 28
    iput-object p1, p0, Lcom/autonavi/aps/amapapi/d;->b:Ljava/lang/String;

    return-void
.end method

.method public final a(Z)V
    .locals 0

    .line 44
    iput-boolean p1, p0, Lcom/autonavi/aps/amapapi/d;->d:Z

    return-void
.end method

.method public final a([Ljava/lang/String;)V
    .locals 0

    .line 20
    iput-object p1, p0, Lcom/autonavi/aps/amapapi/d;->a:[Ljava/lang/String;

    return-void
.end method

.method public final a()[Ljava/lang/String;
    .locals 1

    .line 16
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/d;->a:[Ljava/lang/String;

    return-object v0
.end method

.method public final b()Ljava/lang/String;
    .locals 1

    .line 24
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/d;->b:Ljava/lang/String;

    return-object v0
.end method

.method public final b(Ljava/lang/String;)V
    .locals 0

    .line 36
    iput-object p1, p0, Lcom/autonavi/aps/amapapi/d;->c:Ljava/lang/String;

    return-void
.end method

.method public final b(Z)V
    .locals 0

    .line 52
    iput-boolean p1, p0, Lcom/autonavi/aps/amapapi/d;->e:Z

    return-void
.end method

.method public final c()Ljava/lang/String;
    .locals 1

    .line 32
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/d;->c:Ljava/lang/String;

    return-object v0
.end method

.method public final d()Z
    .locals 1

    .line 40
    iget-boolean v0, p0, Lcom/autonavi/aps/amapapi/d;->d:Z

    return v0
.end method

.method public final e()Z
    .locals 1

    .line 48
    iget-boolean v0, p0, Lcom/autonavi/aps/amapapi/d;->e:Z

    return v0
.end method
