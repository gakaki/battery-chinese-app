.class Lcom/mtxny/ibms/HomeBottomFragment2$19;
.super Lcom/mtxny/ibms/okhttp/CallBackUtil$CallBackString;
.source "HomeBottomFragment2.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/HomeBottomFragment2;->getListCount()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/HomeBottomFragment2;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/HomeBottomFragment2;)V
    .locals 0

    .line 1157
    iput-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$19;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-direct {p0}, Lcom/mtxny/ibms/okhttp/CallBackUtil$CallBackString;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(Lokhttp3/Call;Ljava/lang/Exception;)V
    .locals 0

    return-void
.end method

.method public bridge synthetic onResponse(Ljava/lang/Object;)V
    .locals 0

    .line 1157
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/HomeBottomFragment2$19;->onResponse(Ljava/lang/String;)V

    return-void
.end method

.method public onResponse(Ljava/lang/String;)V
    .locals 3

    .line 1165
    :try_start_0
    const-class v0, Lcom/mtxny/ibms/bean/ListCountBean;

    invoke-static {p1, v0}, Lcom/mtxny/ibms/util/GsonUtil;->GsonToBean(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mtxny/ibms/bean/ListCountBean;

    if-nez p1, :cond_0

    return-void

    .line 1167
    :cond_0
    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/ListCountBean;->getResult()Ljava/lang/String;

    move-result-object v0

    const-string v1, "1"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1168
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment2$19;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-static {v0}, Lcom/mtxny/ibms/HomeBottomFragment2;->access$2000(Lcom/mtxny/ibms/HomeBottomFragment2;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 1170
    new-instance v0, Lcom/mtxny/ibms/bean/SatusCountListBean$DataBean;

    invoke-direct {v0}, Lcom/mtxny/ibms/bean/SatusCountListBean$DataBean;-><init>()V

    .line 1171
    iget-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$19;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    const v2, 0x7f0f0279

    invoke-virtual {v1, v2}, Lcom/mtxny/ibms/HomeBottomFragment2;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mtxny/ibms/bean/SatusCountListBean$DataBean;->setTitle(Ljava/lang/String;)V

    .line 1172
    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/ListCountBean;->getData()Lcom/mtxny/ibms/bean/ListCountBean$DataBean;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mtxny/ibms/bean/ListCountBean$DataBean;->getAll()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mtxny/ibms/bean/SatusCountListBean$DataBean;->setCount(Ljava/lang/String;)V

    .line 1173
    iget-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$19;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-static {v1}, Lcom/mtxny/ibms/HomeBottomFragment2;->access$2000(Lcom/mtxny/ibms/HomeBottomFragment2;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1176
    new-instance v0, Lcom/mtxny/ibms/bean/SatusCountListBean$DataBean;

    invoke-direct {v0}, Lcom/mtxny/ibms/bean/SatusCountListBean$DataBean;-><init>()V

    .line 1177
    iget-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$19;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    const v2, 0x7f0f027f

    invoke-virtual {v1, v2}, Lcom/mtxny/ibms/HomeBottomFragment2;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mtxny/ibms/bean/SatusCountListBean$DataBean;->setTitle(Ljava/lang/String;)V

    .line 1178
    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/ListCountBean;->getData()Lcom/mtxny/ibms/bean/ListCountBean$DataBean;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mtxny/ibms/bean/ListCountBean$DataBean;->getOnline()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mtxny/ibms/bean/SatusCountListBean$DataBean;->setCount(Ljava/lang/String;)V

    .line 1179
    iget-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$19;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-static {v1}, Lcom/mtxny/ibms/HomeBottomFragment2;->access$2000(Lcom/mtxny/ibms/HomeBottomFragment2;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1182
    new-instance v0, Lcom/mtxny/ibms/bean/SatusCountListBean$DataBean;

    invoke-direct {v0}, Lcom/mtxny/ibms/bean/SatusCountListBean$DataBean;-><init>()V

    .line 1183
    iget-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$19;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    const v2, 0x7f0f027e

    invoke-virtual {v1, v2}, Lcom/mtxny/ibms/HomeBottomFragment2;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mtxny/ibms/bean/SatusCountListBean$DataBean;->setTitle(Ljava/lang/String;)V

    .line 1184
    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/ListCountBean;->getData()Lcom/mtxny/ibms/bean/ListCountBean$DataBean;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mtxny/ibms/bean/ListCountBean$DataBean;->getOffline()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mtxny/ibms/bean/SatusCountListBean$DataBean;->setCount(Ljava/lang/String;)V

    .line 1185
    iget-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$19;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-static {v1}, Lcom/mtxny/ibms/HomeBottomFragment2;->access$2000(Lcom/mtxny/ibms/HomeBottomFragment2;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1188
    new-instance v0, Lcom/mtxny/ibms/bean/SatusCountListBean$DataBean;

    invoke-direct {v0}, Lcom/mtxny/ibms/bean/SatusCountListBean$DataBean;-><init>()V

    .line 1189
    iget-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$19;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    const v2, 0x7f0f0280

    invoke-virtual {v1, v2}, Lcom/mtxny/ibms/HomeBottomFragment2;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mtxny/ibms/bean/SatusCountListBean$DataBean;->setTitle(Ljava/lang/String;)V

    .line 1190
    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/ListCountBean;->getData()Lcom/mtxny/ibms/bean/ListCountBean$DataBean;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mtxny/ibms/bean/ListCountBean$DataBean;->getExpire()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mtxny/ibms/bean/SatusCountListBean$DataBean;->setCount(Ljava/lang/String;)V

    .line 1191
    iget-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$19;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-static {v1}, Lcom/mtxny/ibms/HomeBottomFragment2;->access$2000(Lcom/mtxny/ibms/HomeBottomFragment2;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1194
    new-instance v0, Lcom/mtxny/ibms/bean/SatusCountListBean$DataBean;

    invoke-direct {v0}, Lcom/mtxny/ibms/bean/SatusCountListBean$DataBean;-><init>()V

    .line 1195
    iget-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$19;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    const v2, 0x7f0f027d

    invoke-virtual {v1, v2}, Lcom/mtxny/ibms/HomeBottomFragment2;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mtxny/ibms/bean/SatusCountListBean$DataBean;->setTitle(Ljava/lang/String;)V

    .line 1196
    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/ListCountBean;->getData()Lcom/mtxny/ibms/bean/ListCountBean$DataBean;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/ListCountBean$DataBean;->getInitail()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/mtxny/ibms/bean/SatusCountListBean$DataBean;->setCount(Ljava/lang/String;)V

    .line 1197
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$19;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-static {p1}, Lcom/mtxny/ibms/HomeBottomFragment2;->access$2000(Lcom/mtxny/ibms/HomeBottomFragment2;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1199
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$19;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-static {p1}, Lcom/mtxny/ibms/HomeBottomFragment2;->access$1200(Lcom/mtxny/ibms/HomeBottomFragment2;)Lcom/lxj/easyadapter/CommonAdapter;

    move-result-object p1

    invoke-virtual {p1}, Lcom/lxj/easyadapter/CommonAdapter;->notifyDataSetChanged()V

    .line 1201
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$19;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-static {p1}, Lcom/mtxny/ibms/HomeBottomFragment2;->access$2100(Lcom/mtxny/ibms/HomeBottomFragment2;)V

    goto :goto_0

    .line 1203
    :cond_1
    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/ListCountBean;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/mtxny/ibms/util/ToastUtil;->showMsg(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 1206
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method
