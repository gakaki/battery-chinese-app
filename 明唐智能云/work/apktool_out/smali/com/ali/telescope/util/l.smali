.class public final Lcom/ali/telescope/util/l;
.super Ljava/lang/Object;
.source "TimeConsStackAnalyzer.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ali/telescope/util/l$a;
    }
.end annotation


# instance fields
.field private a:Lcom/ali/telescope/util/l$a;

.field private a:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Lcom/ali/telescope/util/l$a;",
            ">;"
        }
    .end annotation
.end field

.field private ae:J

.field private b:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lcom/ali/telescope/util/l;->a:Ljava/util/LinkedList;

    .line 26
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lcom/ali/telescope/util/l;->b:Ljava/util/LinkedList;

    const-string v0, "root"

    .line 29
    invoke-static {v0}, Lcom/ali/telescope/util/l;->a(Ljava/lang/String;)Lcom/ali/telescope/util/l$a;

    move-result-object v0

    iput-object v0, p0, Lcom/ali/telescope/util/l;->a:Lcom/ali/telescope/util/l$a;

    return-void
.end method

.method private static a(Ljava/lang/String;)Lcom/ali/telescope/util/l$a;
    .locals 3

    .line 166
    new-instance v0, Lcom/ali/telescope/util/l$a;

    invoke-direct {v0}, Lcom/ali/telescope/util/l$a;-><init>()V

    const-wide/16 v1, 0x0

    .line 167
    iput-wide v1, v0, Lcom/ali/telescope/util/l$a;->af:J

    .line 168
    iput-object p0, v0, Lcom/ali/telescope/util/l$a;->q:Ljava/lang/String;

    return-object v0
.end method

.method private a(Ljava/lang/StackTraceElement;)Ljava/lang/String;
    .locals 2

    .line 129
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Ljava/lang/StackTraceElement;->getClassName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 130
    invoke-virtual {p1}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " at:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 131
    invoke-virtual {p1}, Ljava/lang/StackTraceElement;->getLineNumber()I

    move-result p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public static a([Ljava/lang/StackTraceElement;)Ljava/lang/String;
    .locals 5

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 178
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 180
    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    aget-object v3, p0, v2

    if-eqz v3, :cond_1

    .line 182
    invoke-virtual {v3}, Ljava/lang/StackTraceElement;->getClassName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "."

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " at:"

    .line 183
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StackTraceElement;->getLineNumber()I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v3, 0xa

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 187
    :cond_2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private a(Lcom/ali/telescope/util/l$a;Lcom/ali/telescope/util/l$a;Ljava/util/Iterator;J)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/ali/telescope/util/l$a;",
            "Lcom/ali/telescope/util/l$a;",
            "Ljava/util/Iterator<",
            "Lcom/ali/telescope/util/l$a;",
            ">;J)V"
        }
    .end annotation

    if-nez p1, :cond_0

    .line 115
    iget-object p1, p0, Lcom/ali/telescope/util/l;->a:Lcom/ali/telescope/util/l$a;

    .line 116
    :cond_0
    iget-object p1, p1, Lcom/ali/telescope/util/l$a;->c:Ljava/util/LinkedList;

    invoke-virtual {p1, p2}, Ljava/util/LinkedList;->addLast(Ljava/lang/Object;)V

    .line 117
    iget-wide v0, p2, Lcom/ali/telescope/util/l$a;->af:J

    add-long/2addr v0, p4

    iput-wide v0, p2, Lcom/ali/telescope/util/l$a;->af:J

    .line 119
    :goto_0
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 120
    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/ali/telescope/util/l$a;

    .line 121
    iget-wide v0, p1, Lcom/ali/telescope/util/l$a;->af:J

    add-long/2addr v0, p4

    iput-wide v0, p1, Lcom/ali/telescope/util/l$a;->af:J

    .line 122
    iget-object v0, p0, Lcom/ali/telescope/util/l;->a:Ljava/util/LinkedList;

    invoke-virtual {v0, p1}, Ljava/util/LinkedList;->remove(Ljava/lang/Object;)Z

    .line 123
    iget-object p2, p2, Lcom/ali/telescope/util/l$a;->c:Ljava/util/LinkedList;

    invoke-virtual {p2, p1}, Ljava/util/LinkedList;->addLast(Ljava/lang/Object;)V

    move-object p2, p1

    goto :goto_0

    :cond_1
    return-void
.end method


# virtual methods
.method public a([Ljava/lang/StackTraceElement;J)V
    .locals 12

    if-nez p1, :cond_0

    return-void

    .line 35
    :cond_0
    iget-object v0, p0, Lcom/ali/telescope/util/l;->b:Ljava/util/LinkedList;

    invoke-static {p1}, Lcom/ali/telescope/util/l;->a([Ljava/lang/StackTraceElement;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->addLast(Ljava/lang/Object;)V

    .line 37
    iget-wide v0, p0, Lcom/ali/telescope/util/l;->ae:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_1

    .line 38
    iput-wide p2, p0, Lcom/ali/telescope/util/l;->ae:J

    .line 41
    :cond_1
    iget-wide v0, p0, Lcom/ali/telescope/util/l;->ae:J

    sub-long v0, p2, v0

    .line 42
    iput-wide p2, p0, Lcom/ali/telescope/util/l;->ae:J

    .line 44
    iget-object p2, p0, Lcom/ali/telescope/util/l;->a:Lcom/ali/telescope/util/l$a;

    iget-wide v2, p2, Lcom/ali/telescope/util/l$a;->af:J

    add-long/2addr v2, v0

    iput-wide v2, p2, Lcom/ali/telescope/util/l$a;->af:J

    .line 46
    iget-object p2, p0, Lcom/ali/telescope/util/l;->a:Ljava/util/LinkedList;

    invoke-virtual {p2}, Ljava/util/LinkedList;->isEmpty()Z

    move-result p2

    const/4 p3, 0x0

    if-eqz p2, :cond_2

    .line 47
    array-length p2, p1

    :goto_0
    if-ge p3, p2, :cond_7

    aget-object v0, p1, p3

    .line 48
    iget-object v1, p0, Lcom/ali/telescope/util/l;->a:Ljava/util/LinkedList;

    invoke-direct {p0, v0}, Lcom/ali/telescope/util/l;->a(Ljava/lang/StackTraceElement;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/ali/telescope/util/l;->a(Ljava/lang/String;)Lcom/ali/telescope/util/l$a;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/util/LinkedList;->addFirst(Ljava/lang/Object;)V

    add-int/lit8 p3, p3, 0x1

    goto :goto_0

    :cond_2
    const/4 p2, 0x0

    .line 55
    new-instance v2, Ljava/util/LinkedList;

    iget-object v3, p0, Lcom/ali/telescope/util/l;->a:Ljava/util/LinkedList;

    invoke-direct {v2, v3}, Ljava/util/LinkedList;-><init>(Ljava/util/Collection;)V

    .line 56
    invoke-virtual {v2}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object v8

    .line 59
    array-length v2, p1

    const/4 v9, 0x1

    sub-int/2addr v2, v9

    move-object v3, p2

    move p2, v2

    :goto_1
    if-ltz p2, :cond_6

    .line 60
    aget-object v2, p1, p2

    invoke-direct {p0, v2}, Lcom/ali/telescope/util/l;->a(Ljava/lang/StackTraceElement;)Ljava/lang/String;

    move-result-object v10

    if-nez p3, :cond_5

    .line 63
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    .line 64
    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v11, v2

    check-cast v11, Lcom/ali/telescope/util/l$a;

    .line 65
    iget-object v2, v11, Lcom/ali/telescope/util/l$a;->q:Ljava/lang/String;

    invoke-virtual {v2, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 66
    iget-wide v2, v11, Lcom/ali/telescope/util/l$a;->af:J

    add-long/2addr v2, v0

    iput-wide v2, v11, Lcom/ali/telescope/util/l$a;->af:J

    goto :goto_2

    .line 68
    :cond_3
    iget-object p3, p0, Lcom/ali/telescope/util/l;->a:Ljava/util/LinkedList;

    invoke-virtual {p3, v11}, Ljava/util/LinkedList;->remove(Ljava/lang/Object;)Z

    move-object v2, p0

    move-object v4, v11

    move-object v5, v8

    move-wide v6, v0

    .line 69
    invoke-direct/range {v2 .. v7}, Lcom/ali/telescope/util/l;->a(Lcom/ali/telescope/util/l$a;Lcom/ali/telescope/util/l$a;Ljava/util/Iterator;J)V

    .line 70
    iget-object p3, p0, Lcom/ali/telescope/util/l;->a:Ljava/util/LinkedList;

    invoke-static {v10}, Lcom/ali/telescope/util/l;->a(Ljava/lang/String;)Lcom/ali/telescope/util/l$a;

    move-result-object v2

    invoke-virtual {p3, v2}, Ljava/util/LinkedList;->addLast(Ljava/lang/Object;)V

    const/4 p3, 0x1

    :goto_2
    move-object v3, v11

    goto :goto_3

    .line 76
    :cond_4
    iget-object p3, p0, Lcom/ali/telescope/util/l;->a:Ljava/util/LinkedList;

    invoke-static {v10}, Lcom/ali/telescope/util/l;->a(Ljava/lang/String;)Lcom/ali/telescope/util/l$a;

    move-result-object v2

    invoke-virtual {p3, v2}, Ljava/util/LinkedList;->addLast(Ljava/lang/Object;)V

    const/4 p3, 0x1

    goto :goto_3

    .line 80
    :cond_5
    iget-object v2, p0, Lcom/ali/telescope/util/l;->a:Ljava/util/LinkedList;

    invoke-static {v10}, Lcom/ali/telescope/util/l;->a(Ljava/lang/String;)Lcom/ali/telescope/util/l$a;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/util/LinkedList;->addLast(Ljava/lang/Object;)V

    :goto_3
    add-int/lit8 p2, p2, -0x1

    goto :goto_1

    :cond_6
    if-nez p3, :cond_7

    .line 84
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_7

    .line 85
    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    move-object v4, p1

    check-cast v4, Lcom/ali/telescope/util/l$a;

    .line 86
    iget-object p1, p0, Lcom/ali/telescope/util/l;->a:Ljava/util/LinkedList;

    invoke-virtual {p1, v4}, Ljava/util/LinkedList;->remove(Ljava/lang/Object;)Z

    move-object v2, p0

    move-object v5, v8

    move-wide v6, v0

    .line 87
    invoke-direct/range {v2 .. v7}, Lcom/ali/telescope/util/l;->a(Lcom/ali/telescope/util/l$a;Lcom/ali/telescope/util/l$a;Ljava/util/Iterator;J)V

    :cond_7
    return-void
.end method

.method public b()Lorg/json/JSONObject;
    .locals 7

    .line 93
    iget-object v0, p0, Lcom/ali/telescope/util/l;->a:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 94
    iget-object v0, p0, Lcom/ali/telescope/util/l;->a:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    .line 95
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Lcom/ali/telescope/util/l$a;

    .line 96
    invoke-interface {v4}, Ljava/util/Iterator;->remove()V

    const/4 v2, 0x0

    const-wide/16 v5, 0x0

    move-object v1, p0

    .line 97
    invoke-direct/range {v1 .. v6}, Lcom/ali/telescope/util/l;->a(Lcom/ali/telescope/util/l$a;Lcom/ali/telescope/util/l$a;Ljava/util/Iterator;J)V

    .line 99
    :cond_0
    iget-object v0, p0, Lcom/ali/telescope/util/l;->a:Lcom/ali/telescope/util/l$a;

    iget-object v0, v0, Lcom/ali/telescope/util/l$a;->c:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->size()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_1

    return-object v1

    .line 102
    :cond_1
    iget-object v0, p0, Lcom/ali/telescope/util/l;->a:Lcom/ali/telescope/util/l$a;

    const-wide/16 v2, 0x0

    invoke-virtual {v0, v2, v3, v1}, Lcom/ali/telescope/util/l$a;->a(JLjava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    return-object v0
.end method

.method public reset()V
    .locals 3

    const-wide/16 v0, 0x0

    .line 107
    iput-wide v0, p0, Lcom/ali/telescope/util/l;->ae:J

    .line 108
    iget-object v2, p0, Lcom/ali/telescope/util/l;->a:Lcom/ali/telescope/util/l$a;

    iget-object v2, v2, Lcom/ali/telescope/util/l$a;->c:Ljava/util/LinkedList;

    invoke-virtual {v2}, Ljava/util/LinkedList;->clear()V

    .line 109
    iget-object v2, p0, Lcom/ali/telescope/util/l;->a:Lcom/ali/telescope/util/l$a;

    iput-wide v0, v2, Lcom/ali/telescope/util/l$a;->af:J

    .line 110
    iget-object v0, p0, Lcom/ali/telescope/util/l;->a:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->clear()V

    .line 111
    iget-object v0, p0, Lcom/ali/telescope/util/l;->b:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->clear()V

    return-void
.end method
