.class public Lcom/ali/telescope/internal/plugins/e/i;
.super Ljava/lang/Object;
.source "PageStat.java"

# interfaces
.implements Ljava/io/Serializable;


# instance fields
.field A:J

.field public F:Z

.field public T:I

.field public U:I

.field public V:I

.field public W:I

.field public X:I

.field Y:I

.field public e:Ljava/lang/String;

.field public f:Ljava/lang/String;

.field public o:S

.field public p:S

.field public q:S

.field public r:S

.field public s:S

.field public t:S

.field public u:S

.field public v:S

.field public x:J

.field public y:J

.field public z:J


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    .line 7
    iput-object v0, p0, Lcom/ali/telescope/internal/plugins/e/i;->e:Ljava/lang/String;

    .line 9
    iput-object v0, p0, Lcom/ali/telescope/internal/plugins/e/i;->f:Ljava/lang/String;

    const/4 v0, 0x0

    .line 13
    iput v0, p0, Lcom/ali/telescope/internal/plugins/e/i;->T:I

    const-wide/16 v1, 0x0

    .line 17
    iput-wide v1, p0, Lcom/ali/telescope/internal/plugins/e/i;->x:J

    .line 22
    iput v0, p0, Lcom/ali/telescope/internal/plugins/e/i;->U:I

    .line 26
    iput v0, p0, Lcom/ali/telescope/internal/plugins/e/i;->V:I

    .line 30
    iput-boolean v0, p0, Lcom/ali/telescope/internal/plugins/e/i;->F:Z

    return-void
.end method
