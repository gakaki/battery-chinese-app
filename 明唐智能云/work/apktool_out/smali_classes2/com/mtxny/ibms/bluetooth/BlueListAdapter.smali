.class public Lcom/mtxny/ibms/bluetooth/BlueListAdapter;
.super Landroid/widget/BaseAdapter;
.source "BlueListAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mtxny/ibms/bluetooth/BlueListAdapter$BlueToothWapper;,
        Lcom/mtxny/ibms/bluetooth/BlueListAdapter$ViewHolder;
    }
.end annotation


# static fields
.field public static CONNECTED:I = 0xd

.field private static final TAG:Ljava/lang/String; = "BlueListAdapter"


# instance fields
.field private mBlueList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/mtxny/ibms/bluetooth/BlueListAdapter$BlueToothWapper;",
            ">;"
        }
    .end annotation
.end field

.field private mContext:Landroid/content/Context;

.field private mStateArray:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/util/ArrayList;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/ArrayList<",
            "Lcom/mtxny/ibms/bluetooth/BlueListAdapter$BlueToothWapper;",
            ">;)V"
        }
    .end annotation

    .line 27
    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    .line 23
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mtxny/ibms/bluetooth/BlueListAdapter;->mBlueList:Ljava/util/ArrayList;

    const-string v0, "\u672a\u7ed1\u5b9a"

    const-string v1, "\u7ed1\u5b9a\u4e2d"

    const-string v2, "\u5df2\u7ed1\u5b9a"

    const-string v3, "\u5df2\u8fde\u63a5"

    .line 24
    filled-new-array {v0, v1, v2, v3}, [Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mtxny/ibms/bluetooth/BlueListAdapter;->mStateArray:[Ljava/lang/String;

    .line 28
    iput-object p1, p0, Lcom/mtxny/ibms/bluetooth/BlueListAdapter;->mContext:Landroid/content/Context;

    .line 30
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    const/4 v0, 0x0

    .line 31
    :goto_0
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 32
    invoke-virtual {p2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mtxny/ibms/bluetooth/BlueListAdapter$BlueToothWapper;

    invoke-static {v1}, Lcom/mtxny/ibms/bluetooth/BlueListAdapter$BlueToothWapper;->access$000(Lcom/mtxny/ibms/bluetooth/BlueListAdapter$BlueToothWapper;)Landroid/bluetooth/BluetoothDevice;

    move-result-object v1

    .line 33
    invoke-virtual {p2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mtxny/ibms/bluetooth/BlueListAdapter$BlueToothWapper;

    iget-object v2, v2, Lcom/mtxny/ibms/bluetooth/BlueListAdapter$BlueToothWapper;->name:Ljava/lang/String;

    .line 34
    new-instance v3, Lcom/mtxny/ibms/bluetooth/BlueListAdapter$BlueToothWapper;

    invoke-direct {v3, v2, v1}, Lcom/mtxny/ibms/bluetooth/BlueListAdapter$BlueToothWapper;-><init>(Ljava/lang/String;Landroid/bluetooth/BluetoothDevice;)V

    .line 35
    invoke-virtual {p1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 37
    :cond_0
    iput-object p1, p0, Lcom/mtxny/ibms/bluetooth/BlueListAdapter;->mBlueList:Ljava/util/ArrayList;

    return-void
.end method

.method public constructor <init>(Ljava/util/ArrayList;Landroid/content/Context;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/mtxny/ibms/bluetooth/BlueListAdapter$BlueToothWapper;",
            ">;",
            "Landroid/content/Context;",
            ")V"
        }
    .end annotation

    .line 41
    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    .line 23
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mtxny/ibms/bluetooth/BlueListAdapter;->mBlueList:Ljava/util/ArrayList;

    const-string v0, "\u672a\u7ed1\u5b9a"

    const-string v1, "\u7ed1\u5b9a\u4e2d"

    const-string v2, "\u5df2\u7ed1\u5b9a"

    const-string v3, "\u5df2\u8fde\u63a5"

    .line 24
    filled-new-array {v0, v1, v2, v3}, [Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mtxny/ibms/bluetooth/BlueListAdapter;->mStateArray:[Ljava/lang/String;

    .line 42
    iput-object p2, p0, Lcom/mtxny/ibms/bluetooth/BlueListAdapter;->mContext:Landroid/content/Context;

    .line 43
    iput-object p1, p0, Lcom/mtxny/ibms/bluetooth/BlueListAdapter;->mBlueList:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public add(Landroid/bluetooth/BluetoothDevice;)V
    .locals 3

    const/4 v0, 0x0

    .line 117
    :goto_0
    iget-object v1, p0, Lcom/mtxny/ibms/bluetooth/BlueListAdapter;->mBlueList:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 118
    iget-object v1, p0, Lcom/mtxny/ibms/bluetooth/BlueListAdapter;->mBlueList:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mtxny/ibms/bluetooth/BlueListAdapter$BlueToothWapper;

    invoke-virtual {v1}, Lcom/mtxny/ibms/bluetooth/BlueListAdapter$BlueToothWapper;->getDevice()Landroid/bluetooth/BluetoothDevice;

    move-result-object v1

    invoke-virtual {v1}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;

    move-result-object v1

    .line 119
    invoke-virtual {p1}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 124
    :cond_1
    invoke-virtual {p1}, Landroid/bluetooth/BluetoothDevice;->getName()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 126
    new-instance v1, Lcom/mtxny/ibms/bluetooth/BlueListAdapter$BlueToothWapper;

    invoke-direct {v1, v0, p1}, Lcom/mtxny/ibms/bluetooth/BlueListAdapter$BlueToothWapper;-><init>(Ljava/lang/String;Landroid/bluetooth/BluetoothDevice;)V

    .line 127
    iget-object p1, p0, Lcom/mtxny/ibms/bluetooth/BlueListAdapter;->mBlueList:Ljava/util/ArrayList;

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 128
    invoke-virtual {p0}, Lcom/mtxny/ibms/bluetooth/BlueListAdapter;->notifyDataSetChanged()V

    :cond_2
    return-void
.end method

.method public clearList()V
    .locals 1

    .line 48
    iget-object v0, p0, Lcom/mtxny/ibms/bluetooth/BlueListAdapter;->mBlueList:Ljava/util/ArrayList;

    if-eqz v0, :cond_0

    .line 49
    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 50
    invoke-virtual {p0}, Lcom/mtxny/ibms/bluetooth/BlueListAdapter;->notifyDataSetChanged()V

    :cond_0
    return-void
.end method

.method public getCount()I
    .locals 1

    .line 61
    iget-object v0, p0, Lcom/mtxny/ibms/bluetooth/BlueListAdapter;->mBlueList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 1

    .line 66
    iget-object v0, p0, Lcom/mtxny/ibms/bluetooth/BlueListAdapter;->mBlueList:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getItemId(I)J
    .locals 2

    int-to-long v0, p1

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 4

    if-nez p2, :cond_0

    .line 78
    new-instance p2, Lcom/mtxny/ibms/bluetooth/BlueListAdapter$ViewHolder;

    invoke-direct {p2, p0}, Lcom/mtxny/ibms/bluetooth/BlueListAdapter$ViewHolder;-><init>(Lcom/mtxny/ibms/bluetooth/BlueListAdapter;)V

    .line 79
    iget-object p3, p0, Lcom/mtxny/ibms/bluetooth/BlueListAdapter;->mContext:Landroid/content/Context;

    invoke-static {p3}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p3

    const v0, 0x7f0c004f

    const/4 v1, 0x0

    invoke-virtual {p3, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p3

    const v0, 0x7f09033b

    .line 80
    invoke-virtual {p3, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p2, Lcom/mtxny/ibms/bluetooth/BlueListAdapter$ViewHolder;->tv_blue_name:Landroid/widget/TextView;

    const v0, 0x7f09033a

    .line 81
    invoke-virtual {p3, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p2, Lcom/mtxny/ibms/bluetooth/BlueListAdapter$ViewHolder;->tv_blue_address:Landroid/widget/TextView;

    const v0, 0x7f09033c

    .line 82
    invoke-virtual {p3, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p2, Lcom/mtxny/ibms/bluetooth/BlueListAdapter$ViewHolder;->tv_blue_state:Landroid/widget/TextView;

    const v0, 0x7f0900e8

    .line 83
    invoke-virtual {p3, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p2, Lcom/mtxny/ibms/bluetooth/BlueListAdapter$ViewHolder;->device_type_img:Landroid/widget/ImageView;

    .line 84
    invoke-virtual {p3, p2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    goto :goto_0

    .line 86
    :cond_0
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/mtxny/ibms/bluetooth/BlueListAdapter$ViewHolder;

    move-object v3, p3

    move-object p3, p2

    move-object p2, v3

    .line 88
    :goto_0
    iget-object v0, p2, Lcom/mtxny/ibms/bluetooth/BlueListAdapter$ViewHolder;->tv_blue_name:Landroid/widget/TextView;

    const-string v1, "#0384E6"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 90
    iget-object v0, p2, Lcom/mtxny/ibms/bluetooth/BlueListAdapter$ViewHolder;->device_type_img:Landroid/widget/ImageView;

    const v1, 0x7f08009d

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 92
    iget-object v0, p0, Lcom/mtxny/ibms/bluetooth/BlueListAdapter;->mBlueList:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mtxny/ibms/bluetooth/BlueListAdapter$BlueToothWapper;

    .line 93
    invoke-virtual {p1}, Lcom/mtxny/ibms/bluetooth/BlueListAdapter$BlueToothWapper;->getDevice()Landroid/bluetooth/BluetoothDevice;

    move-result-object v0

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothDevice;->getName()Ljava/lang/String;

    move-result-object v0

    .line 94
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "-----bt name-----"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "debug"

    invoke-static {v2, v1}, Lcom/mtxny/ibms/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v0, :cond_1

    .line 96
    iget-object v1, p2, Lcom/mtxny/ibms/bluetooth/BlueListAdapter$ViewHolder;->tv_blue_name:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const-string v1, "(B)\\d{3}[A-Z]{1}\\d{7}"

    .line 97
    invoke-virtual {v0, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 98
    iget-object v0, p2, Lcom/mtxny/ibms/bluetooth/BlueListAdapter$ViewHolder;->device_type_img:Landroid/widget/ImageView;

    const v1, 0x7f08009a

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_1

    .line 101
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "-----bt name null-----"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/mtxny/ibms/bluetooth/BlueListAdapter$BlueToothWapper;->getDevice()Landroid/bluetooth/BluetoothDevice;

    move-result-object v1

    invoke-virtual {v1}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "bletest"

    invoke-static {v1, v0}, Lcom/mtxny/ibms/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 103
    :cond_2
    :goto_1
    iget-object v0, p2, Lcom/mtxny/ibms/bluetooth/BlueListAdapter$ViewHolder;->tv_blue_address:Landroid/widget/TextView;

    invoke-virtual {p1}, Lcom/mtxny/ibms/bluetooth/BlueListAdapter$BlueToothWapper;->getDevice()Landroid/bluetooth/BluetoothDevice;

    move-result-object v1

    invoke-virtual {v1}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 104
    iget-object v0, p2, Lcom/mtxny/ibms/bluetooth/BlueListAdapter$ViewHolder;->tv_blue_state:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 106
    invoke-virtual {p1}, Lcom/mtxny/ibms/bluetooth/BlueListAdapter$BlueToothWapper;->getBondStatus()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 107
    iget-object v0, p2, Lcom/mtxny/ibms/bluetooth/BlueListAdapter$ViewHolder;->tv_blue_name:Landroid/widget/TextView;

    const-string v1, "#FF4A4A"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 108
    iget-object v0, p2, Lcom/mtxny/ibms/bluetooth/BlueListAdapter$ViewHolder;->tv_blue_state:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 109
    iget-object p2, p2, Lcom/mtxny/ibms/bluetooth/BlueListAdapter$ViewHolder;->tv_blue_state:Landroid/widget/TextView;

    invoke-virtual {p1}, Lcom/mtxny/ibms/bluetooth/BlueListAdapter$BlueToothWapper;->getBondStatus()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_3
    return-object p3
.end method

.method public getmBlueList()Ljava/util/ArrayList;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Lcom/mtxny/ibms/bluetooth/BlueListAdapter$BlueToothWapper;",
            ">;"
        }
    .end annotation

    .line 56
    iget-object v0, p0, Lcom/mtxny/ibms/bluetooth/BlueListAdapter;->mBlueList:Ljava/util/ArrayList;

    return-object v0
.end method

.method public updateConnectState(ILjava/lang/String;)V
    .locals 1

    .line 140
    iget-object v0, p0, Lcom/mtxny/ibms/bluetooth/BlueListAdapter;->mBlueList:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mtxny/ibms/bluetooth/BlueListAdapter$BlueToothWapper;

    invoke-static {p1}, Lcom/mtxny/ibms/bluetooth/BlueListAdapter$BlueToothWapper;->access$000(Lcom/mtxny/ibms/bluetooth/BlueListAdapter$BlueToothWapper;)Landroid/bluetooth/BluetoothDevice;

    move-result-object p1

    invoke-virtual {p0, p1, p2}, Lcom/mtxny/ibms/bluetooth/BlueListAdapter;->updateConnectState(Landroid/bluetooth/BluetoothDevice;Ljava/lang/String;)V

    return-void
.end method

.method public updateConnectState(Landroid/bluetooth/BluetoothDevice;Ljava/lang/String;)V
    .locals 4

    const/4 v0, 0x0

    .line 169
    :goto_0
    iget-object v1, p0, Lcom/mtxny/ibms/bluetooth/BlueListAdapter;->mBlueList:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 170
    iget-object v1, p0, Lcom/mtxny/ibms/bluetooth/BlueListAdapter;->mBlueList:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mtxny/ibms/bluetooth/BlueListAdapter$BlueToothWapper;

    invoke-virtual {v1}, Lcom/mtxny/ibms/bluetooth/BlueListAdapter$BlueToothWapper;->getDevice()Landroid/bluetooth/BluetoothDevice;

    move-result-object v1

    invoke-virtual {v1}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;

    move-result-object v1

    .line 172
    invoke-virtual {p1}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 173
    iget-object v1, p0, Lcom/mtxny/ibms/bluetooth/BlueListAdapter;->mBlueList:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mtxny/ibms/bluetooth/BlueListAdapter$BlueToothWapper;

    invoke-virtual {v1, p2}, Lcom/mtxny/ibms/bluetooth/BlueListAdapter$BlueToothWapper;->setBondStatus(Ljava/lang/String;)V

    .line 174
    invoke-virtual {p0}, Lcom/mtxny/ibms/bluetooth/BlueListAdapter;->notifyDataSetChanged()V

    goto :goto_1

    .line 176
    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "updateConnectState: \u65b0\u5730\u5740"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "---\u8fde\u63a5\u5730\u5740"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "BlueListAdapter"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 177
    iget-object v1, p0, Lcom/mtxny/ibms/bluetooth/BlueListAdapter;->mBlueList:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mtxny/ibms/bluetooth/BlueListAdapter$BlueToothWapper;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/mtxny/ibms/bluetooth/BlueListAdapter$BlueToothWapper;->setBondStatus(Ljava/lang/String;)V

    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public updateSingleConnectState(Landroid/bluetooth/BluetoothDevice;Ljava/lang/String;)V
    .locals 3

    const/4 v0, 0x0

    .line 150
    :goto_0
    iget-object v1, p0, Lcom/mtxny/ibms/bluetooth/BlueListAdapter;->mBlueList:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 151
    iget-object v1, p0, Lcom/mtxny/ibms/bluetooth/BlueListAdapter;->mBlueList:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mtxny/ibms/bluetooth/BlueListAdapter$BlueToothWapper;

    invoke-virtual {v1}, Lcom/mtxny/ibms/bluetooth/BlueListAdapter$BlueToothWapper;->getDevice()Landroid/bluetooth/BluetoothDevice;

    move-result-object v1

    invoke-virtual {v1}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;

    move-result-object v1

    .line 153
    invoke-virtual {p1}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 154
    iget-object p1, p0, Lcom/mtxny/ibms/bluetooth/BlueListAdapter;->mBlueList:Ljava/util/ArrayList;

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mtxny/ibms/bluetooth/BlueListAdapter$BlueToothWapper;

    invoke-virtual {p1, p2}, Lcom/mtxny/ibms/bluetooth/BlueListAdapter$BlueToothWapper;->setBondStatus(Ljava/lang/String;)V

    .line 155
    invoke-virtual {p0}, Lcom/mtxny/ibms/bluetooth/BlueListAdapter;->notifyDataSetChanged()V

    goto :goto_1

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    return-void
.end method
