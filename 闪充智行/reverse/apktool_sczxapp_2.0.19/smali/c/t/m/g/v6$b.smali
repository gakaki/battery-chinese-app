.class public Lc/t/m/g/v6$b;
.super Lc/t/m/g/r4;
.source "TML"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lc/t/m/g/v6;->b(Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic c:Ljava/lang/String;

.field public final synthetic d:Ljava/util/HashMap;

.field public final synthetic e:[B


# direct methods
.method public constructor <init>(Lc/t/m/g/v6;Ljava/lang/String;Ljava/util/HashMap;[B)V
    .locals 0

    .line 1
    iput-object p2, p0, Lc/t/m/g/v6$b;->c:Ljava/lang/String;

    iput-object p3, p0, Lc/t/m/g/v6$b;->d:Ljava/util/HashMap;

    iput-object p4, p0, Lc/t/m/g/v6$b;->e:[B

    invoke-direct {p0}, Lc/t/m/g/r4;-><init>()V

    return-void
.end method


# virtual methods
.method public c()V
    .locals 4

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lc/t/m/g/v6;->g()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lc/t/m/g/v6;->h()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lc/t/m/g/v6$b;->c:Ljava/lang/String;

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v1, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    iget-object v2, p0, Lc/t/m/g/v6$b;->d:Ljava/util/HashMap;

    new-instance v3, Lc/t/m/g/v6$b$a;

    invoke-direct {v3, p0}, Lc/t/m/g/v6$b$a;-><init>(Lc/t/m/g/v6$b;)V

    invoke-static {v0, v1, v2, v3}, Lc/t/m/g/o4;->a(Ljava/lang/String;[BLjava/util/HashMap;Ljava/lang/Object;)V

    return-void
.end method
