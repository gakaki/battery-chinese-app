.class public Lcom/mtxny/ibms/Record;
.super Lcom/mtxny/ibms/base/BaseAct;
.source "Record.java"


# instance fields
.field private fruitList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mtxny/ibms/Fruit333;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 13
    invoke-direct {p0}, Lcom/mtxny/ibms/base/BaseAct;-><init>()V

    .line 15
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mtxny/ibms/Record;->fruitList:Ljava/util/List;

    return-void
.end method

.method private intFruits()V
    .locals 6

    .line 46
    iget-object v0, p0, Lcom/mtxny/ibms/Record;->fruitList:Ljava/util/List;

    new-instance v1, Lcom/mtxny/ibms/Fruit333;

    const-string v2, "2020/05/26 12:50:22"

    const-string v3, "\u6307\u4ee4\u4e0b\u53d1\u6210\u529f"

    const-string v4, "\u4e0a\u62a5\u65f6\u95f4\u95f4\u9694"

    const-string v5, "180\uff0c0\uff0c2"

    invoke-direct {v1, v4, v5, v3, v2}, Lcom/mtxny/ibms/Fruit333;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 48
    iget-object v0, p0, Lcom/mtxny/ibms/Record;->fruitList:Ljava/util/List;

    new-instance v1, Lcom/mtxny/ibms/Fruit333;

    const-string v4, "\u6587\u672c\u4fe1\u606f\u4e0b\u53d1"

    const-string v5, "0\uff0c\u6d4b\u8bd5\u6d4b\u8bd5"

    invoke-direct {v1, v4, v5, v3, v2}, Lcom/mtxny/ibms/Fruit333;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 19
    invoke-super {p0, p1}, Lcom/mtxny/ibms/base/BaseAct;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c0080

    .line 20
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/Record;->setContentView(I)V

    .line 21
    invoke-virtual {p0, p0}, Lcom/mtxny/ibms/Record;->addActivity(Landroid/app/Activity;)V

    .line 23
    iget-object p1, p0, Lcom/mtxny/ibms/Record;->fruitList:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->clear()V

    .line 24
    invoke-direct {p0}, Lcom/mtxny/ibms/Record;->intFruits()V

    .line 25
    new-instance p1, Lcom/mtxny/ibms/FruitAdapter333;

    iget-object v0, p0, Lcom/mtxny/ibms/Record;->fruitList:Ljava/util/List;

    const v1, 0x7f0c005f

    invoke-direct {p1, p0, v1, v0}, Lcom/mtxny/ibms/FruitAdapter333;-><init>(Landroid/content/Context;ILjava/util/List;)V

    const v0, 0x7f0901a0

    .line 26
    invoke-virtual {p0, v0}, Lcom/mtxny/ibms/Record;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    .line 27
    invoke-virtual {v0, p1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    const p1, 0x7f090095

    .line 30
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/Record;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    .line 31
    new-instance v0, Lcom/mtxny/ibms/Record$1;

    invoke-direct {v0, p0}, Lcom/mtxny/ibms/Record$1;-><init>(Lcom/mtxny/ibms/Record;)V

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method
