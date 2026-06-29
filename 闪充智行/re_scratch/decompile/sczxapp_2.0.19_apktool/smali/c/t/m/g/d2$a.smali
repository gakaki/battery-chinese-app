.class public Lc/t/m/g/d2$a;
.super Ljava/lang/Object;
.source "TML"

# interfaces
.implements Lc/t/m/g/u2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lc/t/m/g/d2;->d()Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:[Z

.field public final synthetic b:Ljava/lang/StringBuilder;

.field public final synthetic c:Lc/t/m/g/d2;


# direct methods
.method public constructor <init>(Lc/t/m/g/d2;[ZLjava/lang/StringBuilder;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lc/t/m/g/d2$a;->c:Lc/t/m/g/d2;

    iput-object p2, p0, Lc/t/m/g/d2$a;->a:[Z

    iput-object p3, p0, Lc/t/m/g/d2$a;->b:Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/String;)V
    .locals 3

    .line 1
    iget-object v0, p0, Lc/t/m/g/d2$a;->a:[Z

    const/4 v1, 0x0

    aput-boolean v1, v0, v1

    .line 2
    iget-object v0, p0, Lc/t/m/g/d2$a;->b:Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3
    iget-object v0, p0, Lc/t/m/g/d2$a;->c:Lc/t/m/g/d2;

    invoke-static {v0}, Lc/t/m/g/d2;->a(Lc/t/m/g/d2;)Lc/t/m/g/z1;

    move-result-object v0

    iget-object v2, p0, Lc/t/m/g/d2$a;->c:Lc/t/m/g/d2;

    invoke-static {v2}, Lc/t/m/g/d2;->b(Lc/t/m/g/d2;)[B

    move-result-object v2

    invoke-virtual {v0, v2, v1, p1}, Lc/t/m/g/z1;->a([BZLjava/lang/String;)V

    return-void
.end method

.method public b(Ljava/lang/String;)V
    .locals 3

    .line 1
    iget-object v0, p0, Lc/t/m/g/d2$a;->a:[Z

    iget-object v1, p0, Lc/t/m/g/d2$a;->c:Lc/t/m/g/d2;

    invoke-static {v1}, Lc/t/m/g/d2;->a(Lc/t/m/g/d2;)Lc/t/m/g/z1;

    move-result-object v1

    invoke-virtual {v1, p1}, Lc/t/m/g/z1;->a(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    aput-boolean v1, v0, v2

    .line 2
    iget-object v0, p0, Lc/t/m/g/d2$a;->b:Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3
    iget-object v0, p0, Lc/t/m/g/d2$a;->c:Lc/t/m/g/d2;

    invoke-static {v0}, Lc/t/m/g/d2;->a(Lc/t/m/g/d2;)Lc/t/m/g/z1;

    move-result-object v0

    iget-object v1, p0, Lc/t/m/g/d2$a;->c:Lc/t/m/g/d2;

    invoke-static {v1}, Lc/t/m/g/d2;->b(Lc/t/m/g/d2;)[B

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2, p1}, Lc/t/m/g/z1;->a([BZLjava/lang/String;)V

    return-void
.end method
