.class public Lcom/taobao/monitor/impl/data/g;
.super Ljava/lang/Object;
.source "LineTreeCalculator.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/taobao/monitor/impl/data/g$c;,
        Lcom/taobao/monitor/impl/data/g$b;,
        Lcom/taobao/monitor/impl/data/g$a;
    }
.end annotation


# static fields
.field private static final g:Z

.field private static final h:Z


# instance fields
.field private final padding:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 19
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    sput-boolean v0, Lcom/taobao/monitor/impl/data/g;->g:Z

    .line 20
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    sput-boolean v0, Lcom/taobao/monitor/impl/data/g;->h:Z

    return-void
.end method

.method public constructor <init>(I)V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    iput p1, p0, Lcom/taobao/monitor/impl/data/g;->padding:I

    return-void
.end method

.method private a(IILjava/util/List;)I
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II",
            "Ljava/util/List<",
            "Lcom/taobao/monitor/impl/data/g$a;",
            ">;)I"
        }
    .end annotation

    .line 67
    new-instance v0, Lcom/taobao/monitor/impl/data/g$c;

    const/4 v1, 0x0

    invoke-direct {v0, v1, p1, p2}, Lcom/taobao/monitor/impl/data/g$c;-><init>(III)V

    .line 71
    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 p2, 0x0

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/taobao/monitor/impl/data/g$a;

    .line 72
    iget v2, p3, Lcom/taobao/monitor/impl/data/g$a;->x:I

    if-le v2, p2, :cond_1

    .line 73
    iget v2, v0, Lcom/taobao/monitor/impl/data/g$c;->e:I

    const/4 v3, 0x1

    if-le v2, v3, :cond_0

    .line 74
    iget v2, p3, Lcom/taobao/monitor/impl/data/g$a;->x:I

    sub-int/2addr v2, p2

    iget p2, v0, Lcom/taobao/monitor/impl/data/g$c;->e:I

    sub-int/2addr p2, v3

    mul-int v2, v2, p2

    add-int/2addr v1, v2

    .line 76
    :cond_0
    iget p2, p3, Lcom/taobao/monitor/impl/data/g$a;->x:I

    .line 78
    :cond_1
    iget v2, p3, Lcom/taobao/monitor/impl/data/g$a;->direction:I

    if-nez v2, :cond_2

    sget-boolean v2, Lcom/taobao/monitor/impl/data/g;->g:Z

    goto :goto_1

    :cond_2
    sget-boolean v2, Lcom/taobao/monitor/impl/data/g;->h:Z

    .line 79
    :goto_1
    invoke-direct {p0, v0, p3, v2}, Lcom/taobao/monitor/impl/data/g;->a(Lcom/taobao/monitor/impl/data/g$c;Lcom/taobao/monitor/impl/data/g$a;Z)V

    goto :goto_0

    :cond_3
    return v1
.end method

.method private a(Lcom/taobao/monitor/impl/data/g$c;)I
    .locals 2

    .line 173
    iget-object v0, p1, Lcom/taobao/monitor/impl/data/g$c;->a:Lcom/taobao/monitor/impl/data/g$c;

    .line 174
    iget-object v1, p1, Lcom/taobao/monitor/impl/data/g$c;->b:Lcom/taobao/monitor/impl/data/g$c;

    if-nez v0, :cond_0

    .line 175
    iget v0, p1, Lcom/taobao/monitor/impl/data/g$c;->count:I

    goto :goto_0

    :cond_0
    iget v0, v0, Lcom/taobao/monitor/impl/data/g$c;->count:I

    :goto_0
    if-nez v1, :cond_1

    .line 176
    iget p1, p1, Lcom/taobao/monitor/impl/data/g$c;->count:I

    goto :goto_1

    :cond_1
    iget p1, v1, Lcom/taobao/monitor/impl/data/g$c;->count:I

    .line 178
    :goto_1
    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    return p1
.end method

.method private a(IIIILjava/util/List;)Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(IIII",
            "Ljava/util/List<",
            "Lcom/taobao/monitor/impl/data/k;",
            ">;)",
            "Ljava/util/List<",
            "Lcom/taobao/monitor/impl/data/g$a;",
            ">;"
        }
    .end annotation

    .line 86
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 88
    invoke-interface {p5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p5

    :cond_0
    :goto_0
    invoke-interface {p5}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {p5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/taobao/monitor/impl/data/k;

    .line 89
    iget v2, v1, Lcom/taobao/monitor/impl/data/k;->top:I

    iget v3, p0, Lcom/taobao/monitor/impl/data/g;->padding:I

    sub-int/2addr v2, v3

    invoke-static {p1, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 90
    iget v3, v1, Lcom/taobao/monitor/impl/data/k;->bottom:I

    iget v4, p0, Lcom/taobao/monitor/impl/data/g;->padding:I

    add-int/2addr v3, v4

    invoke-static {p2, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    if-gt v2, v3, :cond_0

    .line 93
    iget v4, v1, Lcom/taobao/monitor/impl/data/k;->left:I

    iget v5, p0, Lcom/taobao/monitor/impl/data/g;->padding:I

    sub-int/2addr v4, v5

    if-lt v4, p3, :cond_1

    iget v4, v1, Lcom/taobao/monitor/impl/data/k;->left:I

    iget v5, p0, Lcom/taobao/monitor/impl/data/g;->padding:I

    sub-int/2addr v4, v5

    goto :goto_1

    :cond_1
    move v4, p3

    :goto_1
    invoke-static {v4, v2, v3}, Lcom/taobao/monitor/impl/data/g$a;->b(III)Lcom/taobao/monitor/impl/data/g$a;

    move-result-object v4

    const/4 v5, 0x0

    .line 94
    iput v5, v4, Lcom/taobao/monitor/impl/data/g$a;->direction:I

    .line 95
    iget v1, v1, Lcom/taobao/monitor/impl/data/k;->right:I

    iget v5, p0, Lcom/taobao/monitor/impl/data/g;->padding:I

    add-int/2addr v1, v5

    if-gt v1, p4, :cond_2

    goto :goto_2

    :cond_2
    move v1, p4

    .line 96
    :goto_2
    invoke-static {v1, v2, v3}, Lcom/taobao/monitor/impl/data/g$a;->b(III)Lcom/taobao/monitor/impl/data/g$a;

    move-result-object v1

    const/4 v2, 0x1

    .line 97
    iput v2, v1, Lcom/taobao/monitor/impl/data/g$a;->direction:I

    .line 99
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 100
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_3
    return-object v0
.end method

.method private a(Lcom/taobao/monitor/impl/data/g$c;Lcom/taobao/monitor/impl/data/g$a;Z)V
    .locals 7

    .line 108
    iget v0, p1, Lcom/taobao/monitor/impl/data/g$c;->start:I

    .line 109
    iget v1, p1, Lcom/taobao/monitor/impl/data/g$c;->end:I

    .line 111
    iget v2, p2, Lcom/taobao/monitor/impl/data/g$a;->start:I

    const/4 v3, 0x0

    if-gt v2, v0, :cond_5

    iget v2, p2, Lcom/taobao/monitor/impl/data/g$a;->end:I

    if-lt v2, v1, :cond_5

    if-eqz p3, :cond_0

    .line 113
    iget v2, p1, Lcom/taobao/monitor/impl/data/g$c;->count:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p1, Lcom/taobao/monitor/impl/data/g$c;->count:I

    goto :goto_0

    .line 115
    :cond_0
    iget v2, p1, Lcom/taobao/monitor/impl/data/g$c;->count:I

    add-int/lit8 v2, v2, -0x1

    iput v2, p1, Lcom/taobao/monitor/impl/data/g$c;->count:I

    .line 118
    :goto_0
    iget-object v2, p1, Lcom/taobao/monitor/impl/data/g$c;->a:Lcom/taobao/monitor/impl/data/g$c;

    if-eqz v2, :cond_1

    .line 119
    iget-object v2, p1, Lcom/taobao/monitor/impl/data/g$c;->a:Lcom/taobao/monitor/impl/data/g$c;

    invoke-direct {p0, v2, p2, p3}, Lcom/taobao/monitor/impl/data/g;->a(Lcom/taobao/monitor/impl/data/g$c;Lcom/taobao/monitor/impl/data/g$a;Z)V

    .line 121
    :cond_1
    iget-object v2, p1, Lcom/taobao/monitor/impl/data/g$c;->b:Lcom/taobao/monitor/impl/data/g$c;

    if-eqz v2, :cond_2

    .line 122
    iget-object v2, p1, Lcom/taobao/monitor/impl/data/g$c;->b:Lcom/taobao/monitor/impl/data/g$c;

    invoke-direct {p0, v2, p2, p3}, Lcom/taobao/monitor/impl/data/g;->a(Lcom/taobao/monitor/impl/data/g$c;Lcom/taobao/monitor/impl/data/g$a;Z)V

    .line 125
    :cond_2
    iget p2, p1, Lcom/taobao/monitor/impl/data/g$c;->count:I

    if-lez p2, :cond_3

    sub-int/2addr v1, v0

    add-int/lit8 v1, v1, 0x1

    .line 126
    iput v1, p1, Lcom/taobao/monitor/impl/data/g$c;->e:I

    goto/16 :goto_1

    .line 128
    :cond_3
    iput v3, p1, Lcom/taobao/monitor/impl/data/g$c;->e:I

    .line 129
    iget-object p2, p1, Lcom/taobao/monitor/impl/data/g$c;->a:Lcom/taobao/monitor/impl/data/g$c;

    if-eqz p2, :cond_4

    .line 130
    iget p2, p1, Lcom/taobao/monitor/impl/data/g$c;->e:I

    iget-object p3, p1, Lcom/taobao/monitor/impl/data/g$c;->a:Lcom/taobao/monitor/impl/data/g$c;

    iget p3, p3, Lcom/taobao/monitor/impl/data/g$c;->e:I

    add-int/2addr p2, p3

    iput p2, p1, Lcom/taobao/monitor/impl/data/g$c;->e:I

    .line 133
    :cond_4
    iget-object p2, p1, Lcom/taobao/monitor/impl/data/g$c;->b:Lcom/taobao/monitor/impl/data/g$c;

    if-eqz p2, :cond_c

    .line 134
    iget p2, p1, Lcom/taobao/monitor/impl/data/g$c;->e:I

    iget-object p3, p1, Lcom/taobao/monitor/impl/data/g$c;->b:Lcom/taobao/monitor/impl/data/g$c;

    iget p3, p3, Lcom/taobao/monitor/impl/data/g$c;->e:I

    add-int/2addr p2, p3

    iput p2, p1, Lcom/taobao/monitor/impl/data/g$c;->e:I

    goto :goto_1

    :cond_5
    add-int v2, v0, v1

    .line 139
    div-int/lit8 v2, v2, 0x2

    .line 141
    iget v4, p2, Lcom/taobao/monitor/impl/data/g$a;->start:I

    if-lt v2, v4, :cond_7

    .line 142
    iget-object v4, p1, Lcom/taobao/monitor/impl/data/g$c;->a:Lcom/taobao/monitor/impl/data/g$c;

    if-nez v4, :cond_6

    .line 143
    new-instance v4, Lcom/taobao/monitor/impl/data/g$c;

    iget v5, p1, Lcom/taobao/monitor/impl/data/g$c;->count:I

    iget v6, p1, Lcom/taobao/monitor/impl/data/g$c;->start:I

    invoke-direct {v4, v5, v6, v2}, Lcom/taobao/monitor/impl/data/g$c;-><init>(III)V

    iput-object v4, p1, Lcom/taobao/monitor/impl/data/g$c;->a:Lcom/taobao/monitor/impl/data/g$c;

    .line 145
    :cond_6
    iget-object v4, p1, Lcom/taobao/monitor/impl/data/g$c;->a:Lcom/taobao/monitor/impl/data/g$c;

    invoke-direct {p0, v4, p2, p3}, Lcom/taobao/monitor/impl/data/g;->a(Lcom/taobao/monitor/impl/data/g$c;Lcom/taobao/monitor/impl/data/g$a;Z)V

    .line 148
    :cond_7
    iget v4, p2, Lcom/taobao/monitor/impl/data/g$a;->end:I

    if-ge v2, v4, :cond_9

    .line 149
    iget-object v4, p1, Lcom/taobao/monitor/impl/data/g$c;->b:Lcom/taobao/monitor/impl/data/g$c;

    if-nez v4, :cond_8

    .line 150
    new-instance v4, Lcom/taobao/monitor/impl/data/g$c;

    iget v5, p1, Lcom/taobao/monitor/impl/data/g$c;->count:I

    add-int/lit8 v2, v2, 0x1

    iget v6, p1, Lcom/taobao/monitor/impl/data/g$c;->end:I

    invoke-direct {v4, v5, v2, v6}, Lcom/taobao/monitor/impl/data/g$c;-><init>(III)V

    iput-object v4, p1, Lcom/taobao/monitor/impl/data/g$c;->b:Lcom/taobao/monitor/impl/data/g$c;

    .line 152
    :cond_8
    iget-object v2, p1, Lcom/taobao/monitor/impl/data/g$c;->b:Lcom/taobao/monitor/impl/data/g$c;

    invoke-direct {p0, v2, p2, p3}, Lcom/taobao/monitor/impl/data/g;->a(Lcom/taobao/monitor/impl/data/g$c;Lcom/taobao/monitor/impl/data/g$a;Z)V

    .line 155
    :cond_9
    invoke-direct {p0, p1}, Lcom/taobao/monitor/impl/data/g;->a(Lcom/taobao/monitor/impl/data/g$c;)I

    move-result p2

    iput p2, p1, Lcom/taobao/monitor/impl/data/g$c;->count:I

    .line 157
    iget p2, p1, Lcom/taobao/monitor/impl/data/g$c;->count:I

    if-lez p2, :cond_a

    sub-int/2addr v1, v0

    add-int/lit8 v1, v1, 0x1

    .line 158
    iput v1, p1, Lcom/taobao/monitor/impl/data/g$c;->e:I

    goto :goto_1

    .line 160
    :cond_a
    iput v3, p1, Lcom/taobao/monitor/impl/data/g$c;->e:I

    .line 161
    iget-object p2, p1, Lcom/taobao/monitor/impl/data/g$c;->a:Lcom/taobao/monitor/impl/data/g$c;

    if-eqz p2, :cond_b

    .line 162
    iget p2, p1, Lcom/taobao/monitor/impl/data/g$c;->e:I

    iget-object p3, p1, Lcom/taobao/monitor/impl/data/g$c;->a:Lcom/taobao/monitor/impl/data/g$c;

    iget p3, p3, Lcom/taobao/monitor/impl/data/g$c;->e:I

    add-int/2addr p2, p3

    iput p2, p1, Lcom/taobao/monitor/impl/data/g$c;->e:I

    .line 165
    :cond_b
    iget-object p2, p1, Lcom/taobao/monitor/impl/data/g$c;->b:Lcom/taobao/monitor/impl/data/g$c;

    if-eqz p2, :cond_c

    .line 166
    iget p2, p1, Lcom/taobao/monitor/impl/data/g$c;->e:I

    iget-object p3, p1, Lcom/taobao/monitor/impl/data/g$c;->b:Lcom/taobao/monitor/impl/data/g$c;

    iget p3, p3, Lcom/taobao/monitor/impl/data/g$c;->e:I

    add-int/2addr p2, p3

    iput p2, p1, Lcom/taobao/monitor/impl/data/g$c;->e:I

    :cond_c
    :goto_1
    return-void
.end method


# virtual methods
.method public a(Landroid/view/View;Ljava/util/List;Landroid/view/View;)F
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            "Ljava/util/List<",
            "Lcom/taobao/monitor/impl/data/k;",
            ">;",
            "Landroid/view/View;",
            ")F"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p2, :cond_6

    .line 29
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    if-nez v1, :cond_0

    goto/16 :goto_2

    .line 33
    :cond_0
    invoke-static {p1, p3}, Lcom/taobao/monitor/impl/data/l;->a(Landroid/view/View;Landroid/view/View;)[I

    move-result-object p3

    const/4 v1, 0x1

    .line 35
    aget v2, p3, v1

    const/4 v3, 0x0

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 36
    sget v4, Lcom/taobao/monitor/impl/data/l;->h:I

    aget v1, p3, v1

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v5

    add-int/2addr v1, v5

    invoke-static {v4, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 38
    aget v4, p3, v3

    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v7

    .line 39
    sget v4, Lcom/taobao/monitor/impl/data/l;->g:I

    aget p3, p3, v3

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result p1

    add-int/2addr p3, p1

    invoke-static {v4, p3}, Ljava/lang/Math;->min(II)I

    move-result v8

    sub-int p1, v8, v7

    if-lez p1, :cond_1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    sub-int p3, v1, v2

    if-lez p3, :cond_2

    move v3, p3

    :cond_2
    mul-int p1, p1, v3

    if-nez p1, :cond_3

    return v0

    :cond_3
    move-object v4, p0

    move v5, v2

    move v6, v1

    move-object v9, p2

    .line 49
    invoke-direct/range {v4 .. v9}, Lcom/taobao/monitor/impl/data/g;->a(IIIILjava/util/List;)Ljava/util/List;

    move-result-object p2

    .line 50
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p3

    if-nez p3, :cond_4

    return v0

    .line 54
    :cond_4
    new-instance p3, Lcom/taobao/monitor/impl/data/g$b;

    const/4 v0, 0x0

    invoke-direct {p3, v0}, Lcom/taobao/monitor/impl/data/g$b;-><init>(Lcom/taobao/monitor/impl/data/g$1;)V

    invoke-static {p2, p3}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    const/high16 p3, 0x3f800000    # 1.0f

    .line 55
    invoke-direct {p0, v2, v1, p2}, Lcom/taobao/monitor/impl/data/g;->a(IILjava/util/List;)I

    move-result v0

    int-to-float v0, v0

    mul-float v0, v0, p3

    int-to-float p1, p1

    div-float/2addr v0, p1

    .line 57
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_5
    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_6

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/taobao/monitor/impl/data/g$a;

    if-eqz p2, :cond_5

    .line 59
    invoke-static {p2}, Lcom/taobao/monitor/impl/data/g$a;->a(Lcom/taobao/monitor/impl/data/g$a;)V

    goto :goto_1

    :cond_6
    :goto_2
    return v0
.end method
