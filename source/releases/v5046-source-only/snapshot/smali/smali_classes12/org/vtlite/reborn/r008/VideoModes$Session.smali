.class final Lorg/vtlite/reborn/r008/VideoModes$Session;
.super Ljava/lang/Object;
.source "VideoModes.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/vtlite/reborn/r008/VideoModes;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Session"
.end annotation


# instance fields
.field final account:Ljava/lang/Object;

.field final activity:Lcom/vk/video/VideoActivity;

.field final created:J

.field exitAt:J

.field hidden:Z

.field idleSince:J

.field lastAction:I

.field lastMove:J

.field final mediaKey:Ljava/lang/String;

.field final mode:I

.field final noisy:Landroid/content/BroadcastReceiver;

.field open:Landroid/app/PendingIntent;

.field final opened:Lcom/vk/dto/common/VideoFile;

.field final openedView:Lcom/vk/libvideo/ui/VideoView;

.field paused:Z

.field pipAction:Landroid/app/PendingIntent;

.field pipSeen:Z

.field final player:Lcom/vk/libvideo/autoplay/VideoAutoPlay;

.field previous:I

.field final refresh:Ljava/lang/Runnable;

.field registered:Z

.field service:Lorg/vtlite/reborn/r008/VideoService;

.field stop:Landroid/app/PendingIntent;

.field toggle:Landroid/app/PendingIntent;

.field final token:Ljava/lang/String;

.field wasKeepScreen:Z


# direct methods
.method constructor <init>(Lcom/vk/video/VideoActivity;Lcom/vk/libvideo/autoplay/VideoAutoPlay;I)V
    .registers 6

    .line 227
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 210
    invoke-static {}, Lcom/vtosters/lite/auth/VKAccountManager;->d()Lcom/vk/auth/api/VKAccount;

    move-result-object v0

    iput-object v0, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->account:Ljava/lang/Object;

    .line 212
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->token:Ljava/lang/String;

    .line 213
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->created:J

    .line 214
    new-instance v0, Lorg/vtlite/reborn/r008/VideoModes$Session$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lorg/vtlite/reborn/r008/VideoModes$Session$$ExternalSyntheticLambda0;-><init>(Lorg/vtlite/reborn/r008/VideoModes$Session;)V

    iput-object v0, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->refresh:Ljava/lang/Runnable;

    .line 215
    new-instance v0, Lorg/vtlite/reborn/r008/VideoModes$Session$1;

    invoke-direct {v0, p0}, Lorg/vtlite/reborn/r008/VideoModes$Session$1;-><init>(Lorg/vtlite/reborn/r008/VideoModes$Session;)V

    iput-object v0, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->noisy:Landroid/content/BroadcastReceiver;

    .line 222
    iget-wide v0, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->created:J

    iput-wide v0, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->lastMove:J

    iget-wide v0, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->created:J

    iput-wide v0, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->idleSince:J

    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->exitAt:J

    .line 223
    const/4 v0, -0x1

    iput v0, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->previous:I

    iput v0, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->lastAction:I

    .line 228
    iput-object p1, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->activity:Lcom/vk/video/VideoActivity;

    iput-object p2, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->player:Lcom/vk/libvideo/autoplay/VideoAutoPlay;

    iput p3, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->mode:I

    .line 229
    invoke-virtual {p2}, Lcom/vk/libvideo/autoplay/VideoAutoPlay;->P()Lcom/vk/dto/common/VideoFile;

    move-result-object p2

    iput-object p2, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->opened:Lcom/vk/dto/common/VideoFile;

    invoke-virtual {p1}, Lcom/vk/video/VideoActivity;->r008View()Lcom/vk/libvideo/ui/VideoView;

    move-result-object p2

    iput-object p2, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->openedView:Lcom/vk/libvideo/ui/VideoView;

    iget-object p2, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->opened:Lcom/vk/dto/common/VideoFile;

    if-nez p2, :cond_50

    const/4 p2, 0x0

    goto :goto_56

    :cond_50
    iget-object p2, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->opened:Lcom/vk/dto/common/VideoFile;

    invoke-virtual {p2}, Lcom/vk/dto/common/VideoFile;->J1()Ljava/lang/String;

    move-result-object p2

    :goto_56
    iput-object p2, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->mediaKey:Ljava/lang/String;

    .line 230
    new-instance p2, Landroid/content/IntentFilter;

    const-string p3, "android.media.AUDIO_BECOMING_NOISY"

    invoke-direct {p2, p3}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 231
    const-string p3, "android.intent.action.SCREEN_OFF"

    invoke-virtual {p2, p3}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 233
    :try_start_64
    sget p3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x21

    if-lt p3, v0, :cond_70

    iget-object p3, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->noisy:Landroid/content/BroadcastReceiver;

    invoke-static {p1, p3, p2}, Lorg/vtlite/reborn/r008/VideoModes$Api33;->register(Landroid/content/Context;Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)V

    goto :goto_75

    .line 234
    :cond_70
    iget-object p3, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->noisy:Landroid/content/BroadcastReceiver;

    invoke-virtual {p1, p3, p2}, Lcom/vk/video/VideoActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 235
    :goto_75
    const/4 p1, 0x1

    iput-boolean p1, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->registered:Z
    :try_end_78
    .catch Ljava/lang/IllegalArgumentException; {:try_start_64 .. :try_end_78} :catch_7b
    .catch Ljava/lang/SecurityException; {:try_start_64 .. :try_end_78} :catch_79

    goto :goto_7c

    .line 236
    :catch_79
    move-exception p1

    goto :goto_7c

    :catch_7b
    move-exception p1

    :goto_7c
    nop

    .line 237
    return-void
.end method


# virtual methods
.method action(Ljava/lang/String;)Landroid/app/PendingIntent;
    .registers 5

    .line 263
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->activity:Lcom/vk/video/VideoActivity;

    const-class v2, Lorg/vtlite/reborn/r008/VideoAction;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "reborn.r008.video."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->token:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    iget-object v1, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->token:Ljava/lang/String;

    .line 264
    const-string v2, "r008.token"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "command"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    .line 265
    iget-object v0, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->activity:Lcom/vk/video/VideoActivity;

    const/4 v1, 0x0

    const/high16 v2, 0xc000000

    invoke-static {v0, v1, p1, v2}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p1

    return-object p1
.end method

.method allowed()Z
    .registers 3

    .line 279
    # getter for: Lorg/vtlite/reborn/r008/VideoModes;->active:Lorg/vtlite/reborn/r008/VideoModes$Session;
    invoke-static {}, Lorg/vtlite/reborn/r008/VideoModes;->access$200()Lorg/vtlite/reborn/r008/VideoModes$Session;

    move-result-object v0

    if-ne v0, p0, :cond_4a

    iget-object v0, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->activity:Lcom/vk/video/VideoActivity;

    invoke-virtual {v0}, Lcom/vk/video/VideoActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_4a

    invoke-virtual {p0}, Lorg/vtlite/reborn/r008/VideoModes$Session;->sameMedia()Z

    move-result v0

    if-eqz v0, :cond_4a

    iget-object v0, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->activity:Lcom/vk/video/VideoActivity;

    iget-object v1, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->player:Lcom/vk/libvideo/autoplay/VideoAutoPlay;

    # invokes: Lorg/vtlite/reborn/r008/VideoModes;->eligible(Lcom/vk/video/VideoActivity;Lcom/vk/libvideo/autoplay/VideoAutoPlay;)Z
    invoke-static {v0, v1}, Lorg/vtlite/reborn/r008/VideoModes;->access$100(Lcom/vk/video/VideoActivity;Lcom/vk/libvideo/autoplay/VideoAutoPlay;)Z

    move-result v0

    if-eqz v0, :cond_4a

    iget-object v0, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->account:Ljava/lang/Object;

    invoke-static {}, Lcom/vtosters/lite/auth/VKAccountManager;->d()Lcom/vk/auth/api/VKAccount;

    move-result-object v1

    if-ne v0, v1, :cond_4a

    iget v0, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->mode:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_36

    iget-object v0, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->activity:Lcom/vk/video/VideoActivity;

    .line 280
    const-string v1, "pip"

    invoke-static {v0, v1}, Lorg/vtlite/reborn/r008/VideoModes;->enabled(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4a

    goto :goto_48

    :cond_36
    iget-object v0, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->activity:Lcom/vk/video/VideoActivity;

    const-string v1, "background"

    invoke-static {v0, v1}, Lorg/vtlite/reborn/r008/VideoModes;->enabled(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4a

    iget-object v0, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->activity:Lcom/vk/video/VideoActivity;

    invoke-static {v0}, Lorg/vtlite/reborn/r008/VideoModes;->notices(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_4a

    :goto_48
    const/4 v0, 0x1

    goto :goto_4b

    :cond_4a
    const/4 v0, 0x0

    .line 279
    :goto_4b
    return v0
.end method

.method command(Ljava/lang/String;J)V
    .registers 6

    .line 283
    invoke-virtual {p0}, Lorg/vtlite/reborn/r008/VideoModes$Session;->allowed()Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_b

    invoke-virtual {p0, v1, v1}, Lorg/vtlite/reborn/r008/VideoModes$Session;->stop(ZZ)V

    return-void

    .line 284
    :cond_b
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_94

    :cond_12
    goto :goto_45

    :sswitch_13
    const-string v0, "PAUSE"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_12

    const/4 p1, 0x2

    goto :goto_46

    :sswitch_1d
    const-string v0, "STOP"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_12

    const/4 p1, 0x0

    goto :goto_46

    :sswitch_27
    const-string v0, "SEEK"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_12

    const/4 p1, 0x4

    goto :goto_46

    :sswitch_31
    const-string v0, "PLAY"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_12

    const/4 p1, 0x3

    goto :goto_46

    :sswitch_3b
    const-string v0, "TOGGLE"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_12

    const/4 p1, 0x1

    goto :goto_46

    :goto_45
    const/4 p1, -0x1

    :goto_46
    packed-switch p1, :pswitch_data_aa

    .line 290
    return-void

    .line 289
    :pswitch_4a
    const-wide/16 v0, 0x0

    cmp-long p1, p2, v0

    if-ltz p1, :cond_8c

    iget-object p1, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->player:Lcom/vk/libvideo/autoplay/VideoAutoPlay;

    invoke-virtual {p1}, Lcom/vk/libvideo/autoplay/VideoAutoPlay;->getDuration()I

    move-result p1

    int-to-long v0, p1

    cmp-long p1, p2, v0

    if-gtz p1, :cond_8c

    iget-object p1, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->player:Lcom/vk/libvideo/autoplay/VideoAutoPlay;

    invoke-virtual {p1, p2, p3}, Lcom/vk/libvideo/autoplay/VideoAutoPlay;->a(J)V

    goto :goto_8c

    .line 288
    :pswitch_61
    iget-object p1, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->player:Lcom/vk/libvideo/autoplay/VideoAutoPlay;

    # invokes: Lorg/vtlite/reborn/r008/VideoModes;->going(Lcom/vk/libvideo/autoplay/VideoAutoPlay;)Z
    invoke-static {p1}, Lorg/vtlite/reborn/r008/VideoModes;->access$300(Lcom/vk/libvideo/autoplay/VideoAutoPlay;)Z

    move-result p1

    if-nez p1, :cond_8c

    invoke-virtual {p0}, Lorg/vtlite/reborn/r008/VideoModes$Session;->play()V

    goto :goto_8c

    .line 287
    :pswitch_6d
    iget-object p1, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->player:Lcom/vk/libvideo/autoplay/VideoAutoPlay;

    # invokes: Lorg/vtlite/reborn/r008/VideoModes;->going(Lcom/vk/libvideo/autoplay/VideoAutoPlay;)Z
    invoke-static {p1}, Lorg/vtlite/reborn/r008/VideoModes;->access$300(Lcom/vk/libvideo/autoplay/VideoAutoPlay;)Z

    move-result p1

    if-eqz p1, :cond_8c

    iget-object p1, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->player:Lcom/vk/libvideo/autoplay/VideoAutoPlay;

    invoke-virtual {p1}, Lcom/vk/libvideo/autoplay/VideoAutoPlay;->e()V

    goto :goto_8c

    .line 286
    :pswitch_7b
    iget-object p1, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->player:Lcom/vk/libvideo/autoplay/VideoAutoPlay;

    # invokes: Lorg/vtlite/reborn/r008/VideoModes;->going(Lcom/vk/libvideo/autoplay/VideoAutoPlay;)Z
    invoke-static {p1}, Lorg/vtlite/reborn/r008/VideoModes;->access$300(Lcom/vk/libvideo/autoplay/VideoAutoPlay;)Z

    move-result p1

    if-eqz p1, :cond_89

    iget-object p1, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->player:Lcom/vk/libvideo/autoplay/VideoAutoPlay;

    invoke-virtual {p1}, Lcom/vk/libvideo/autoplay/VideoAutoPlay;->e()V

    goto :goto_8c

    :cond_89
    invoke-virtual {p0}, Lorg/vtlite/reborn/r008/VideoModes$Session;->play()V

    .line 292
    :cond_8c
    :goto_8c
    invoke-virtual {p0}, Lorg/vtlite/reborn/r008/VideoModes$Session;->tick()V

    .line 293
    return-void

    .line 285
    :pswitch_90
    invoke-virtual {p0, v1, v1}, Lorg/vtlite/reborn/r008/VideoModes$Session;->stop(ZZ)V

    return-void

    :sswitch_data_94
    .sparse-switch
        -0x6c2e50ac -> :sswitch_3b
        0x258334 -> :sswitch_31
        0x26c678 -> :sswitch_27
        0x270002 -> :sswitch_1d
        0x4862dd6 -> :sswitch_13
    .end sparse-switch

    :pswitch_data_aa
    .packed-switch 0x0
        :pswitch_90
        :pswitch_7b
        :pswitch_6d
        :pswitch_61
        :pswitch_4a
    .end packed-switch
.end method

.method hide()V
    .registers 3

    .line 239
    iget-boolean v0, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->hidden:Z

    if-nez v0, :cond_2e

    iget-object v0, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->activity:Lcom/vk/video/VideoActivity;

    invoke-virtual {v0}, Lcom/vk/video/VideoActivity;->r008View()Lcom/vk/libvideo/ui/VideoView;

    move-result-object v0

    if-eqz v0, :cond_2e

    .line 240
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->hidden:Z

    .line 241
    iget-object v0, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->activity:Lcom/vk/video/VideoActivity;

    invoke-virtual {v0}, Lcom/vk/video/VideoActivity;->r008View()Lcom/vk/libvideo/ui/VideoView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/vk/libvideo/ui/VideoView;->getKeepScreenOn()Z

    move-result v0

    iput-boolean v0, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->wasKeepScreen:Z

    .line 242
    iget-object v0, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->activity:Lcom/vk/video/VideoActivity;

    invoke-virtual {v0}, Lcom/vk/video/VideoActivity;->r008View()Lcom/vk/libvideo/ui/VideoView;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/vk/libvideo/ui/VideoView;->setKeepScreenOn(Z)V

    .line 243
    iget-object v0, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->activity:Lcom/vk/video/VideoActivity;

    invoke-virtual {v0}, Lcom/vk/video/VideoActivity;->r008View()Lcom/vk/libvideo/ui/VideoView;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/vk/libvideo/ui/VideoView;->setUIVisibility(Z)V

    .line 245
    :cond_2e
    return-void
.end method

.method open()Landroid/app/PendingIntent;
    .registers 5

    .line 268
    iget-object v0, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->open:Landroid/app/PendingIntent;

    if-nez v0, :cond_48

    .line 269
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->activity:Lcom/vk/video/VideoActivity;

    const-class v2, Lcom/vk/video/VideoActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "org.vtlite.reborn.r008.OPEN"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 270
    const/high16 v1, 0x20020000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v0

    iget-object v1, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->token:Ljava/lang/String;

    .line 271
    const-string v2, "r008.token"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 272
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "reborn-video://open/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->token:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 273
    iget-object v1, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->activity:Lcom/vk/video/VideoActivity;

    const/4 v2, 0x0

    const/high16 v3, 0xc000000

    invoke-static {v1, v2, v0, v3}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    iput-object v0, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->open:Landroid/app/PendingIntent;

    .line 275
    :cond_48
    iget-object v0, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->open:Landroid/app/PendingIntent;

    return-object v0
.end method

.method pipParams()Landroid/app/PictureInPictureParams;
    .registers 9

    .line 247
    iget-object v0, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->activity:Lcom/vk/video/VideoActivity;

    invoke-virtual {v0}, Lcom/vk/video/VideoActivity;->r008View()Lcom/vk/libvideo/ui/VideoView;

    move-result-object v0

    .line 248
    invoke-virtual {v0}, Lcom/vk/libvideo/ui/VideoView;->getVideoWidth()I

    move-result v1

    invoke-virtual {v0}, Lcom/vk/libvideo/ui/VideoView;->getVideoHeight()I

    move-result v2

    invoke-static {v1, v2}, Lorg/vtlite/reborn/r008/Policy;->ratio(II)D

    move-result-wide v1

    .line 249
    new-instance v3, Landroid/app/PictureInPictureParams$Builder;

    invoke-direct {v3}, Landroid/app/PictureInPictureParams$Builder;-><init>()V

    new-instance v4, Landroid/util/Rational;

    const-wide v5, 0x408f400000000000L    # 1000.0

    mul-double v1, v1, v5

    .line 250
    invoke-static {v1, v2}, Ljava/lang/Math;->round(D)J

    move-result-wide v1

    long-to-int v2, v1

    const/16 v1, 0x3e8

    invoke-direct {v4, v2, v1}, Landroid/util/Rational;-><init>(II)V

    invoke-virtual {v3, v4}, Landroid/app/PictureInPictureParams$Builder;->setAspectRatio(Landroid/util/Rational;)Landroid/app/PictureInPictureParams$Builder;

    move-result-object v1

    .line 251
    new-instance v2, Landroid/graphics/Rect;

    invoke-direct {v2}, Landroid/graphics/Rect;-><init>()V

    .line 252
    invoke-virtual {v0}, Lcom/vk/libvideo/ui/VideoView;->getVideoView()Lcom/vk/media/player/video/view/VideoTextureView;

    move-result-object v0

    invoke-virtual {v0, v2}, Lcom/vk/media/player/video/view/VideoTextureView;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    move-result v0

    if-eqz v0, :cond_46

    invoke-virtual {v2}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_46

    invoke-virtual {v1, v2}, Landroid/app/PictureInPictureParams$Builder;->setSourceRectHint(Landroid/graphics/Rect;)Landroid/app/PictureInPictureParams$Builder;

    .line 253
    :cond_46
    new-instance v0, Ljava/util/ArrayList;

    const/4 v2, 0x1

    invoke-direct {v0, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 254
    iget-object v2, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->player:Lcom/vk/libvideo/autoplay/VideoAutoPlay;

    # invokes: Lorg/vtlite/reborn/r008/VideoModes;->going(Lcom/vk/libvideo/autoplay/VideoAutoPlay;)Z
    invoke-static {v2}, Lorg/vtlite/reborn/r008/VideoModes;->access$300(Lcom/vk/libvideo/autoplay/VideoAutoPlay;)Z

    move-result v2

    .line 255
    iget-object v3, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->pipAction:Landroid/app/PendingIntent;

    if-eqz v3, :cond_5b

    iget-object v3, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->pipAction:Landroid/app/PendingIntent;

    invoke-virtual {v3}, Landroid/app/PendingIntent;->cancel()V

    .line 256
    :cond_5b
    if-eqz v2, :cond_60

    const-string v3, "PAUSE"

    goto :goto_62

    :cond_60
    const-string v3, "PLAY"

    :goto_62
    invoke-virtual {p0, v3}, Lorg/vtlite/reborn/r008/VideoModes$Session;->action(Ljava/lang/String;)Landroid/app/PendingIntent;

    move-result-object v3

    iput-object v3, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->pipAction:Landroid/app/PendingIntent;

    .line 257
    new-instance v3, Landroid/app/RemoteAction;

    iget-object v4, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->activity:Lcom/vk/video/VideoActivity;

    if-eqz v2, :cond_72

    const v5, 0x1080023

    goto :goto_75

    :cond_72
    const v5, 0x1080024

    :goto_75
    invoke-static {v4, v5}, Landroid/graphics/drawable/Icon;->createWithResource(Landroid/content/Context;I)Landroid/graphics/drawable/Icon;

    move-result-object v4

    .line 258
    const-string v5, "\u041f\u0430\u0443\u0437\u0430"

    const-string v6, "\u0418\u0433\u0440\u0430\u0442\u044c"

    if-eqz v2, :cond_81

    move-object v7, v5

    goto :goto_82

    :cond_81
    move-object v7, v6

    :goto_82
    if-eqz v2, :cond_85

    goto :goto_86

    :cond_85
    move-object v5, v6

    :goto_86
    iget-object v6, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->pipAction:Landroid/app/PendingIntent;

    invoke-direct {v3, v4, v7, v5, v6}, Landroid/app/RemoteAction;-><init>(Landroid/graphics/drawable/Icon;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Landroid/app/PendingIntent;)V

    .line 257
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 259
    iput v2, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->lastAction:I

    .line 260
    invoke-virtual {v1, v0}, Landroid/app/PictureInPictureParams$Builder;->setActions(Ljava/util/List;)Landroid/app/PictureInPictureParams$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/PictureInPictureParams$Builder;->build()Landroid/app/PictureInPictureParams;

    move-result-object v0

    return-object v0
.end method

.method play()V
    .registers 3

    .line 295
    iget v0, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->mode:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_e

    iget-object v0, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->activity:Lcom/vk/video/VideoActivity;

    # invokes: Lorg/vtlite/reborn/r008/VideoModes;->screenOn(Landroid/app/Activity;)Z
    invoke-static {v0}, Lorg/vtlite/reborn/r008/VideoModes;->access$400(Landroid/app/Activity;)Z

    move-result v0

    if-nez v0, :cond_e

    return-void

    .line 296
    :cond_e
    iget v0, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->mode:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_18

    iget-object v0, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->service:Lorg/vtlite/reborn/r008/VideoService;

    if-nez v0, :cond_18

    return-void

    .line 297
    :cond_18
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->idleSince:J

    iput-wide v0, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->lastMove:J

    .line 298
    iget-object v0, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->activity:Lcom/vk/video/VideoActivity;

    invoke-virtual {v0}, Lcom/vk/video/VideoActivity;->r008View()Lcom/vk/libvideo/ui/VideoView;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/vk/libvideo/ui/VideoView;->b(Z)V

    .line 299
    iget-object v0, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->activity:Lcom/vk/video/VideoActivity;

    invoke-virtual {v0}, Lcom/vk/video/VideoActivity;->r008View()Lcom/vk/libvideo/ui/VideoView;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/vk/libvideo/ui/VideoView;->setKeepScreenOn(Z)V

    .line 300
    return-void
.end method

.method sameMedia()Z
    .registers 4

    .line 277
    iget-object v0, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->activity:Lcom/vk/video/VideoActivity;

    invoke-virtual {v0}, Lcom/vk/video/VideoActivity;->r008Player()Lcom/vk/libvideo/autoplay/VideoAutoPlay;

    move-result-object v0

    iget-object v1, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->player:Lcom/vk/libvideo/autoplay/VideoAutoPlay;

    if-ne v0, v1, :cond_26

    iget-object v0, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->activity:Lcom/vk/video/VideoActivity;

    invoke-virtual {v0}, Lcom/vk/video/VideoActivity;->r008View()Lcom/vk/libvideo/ui/VideoView;

    move-result-object v0

    iget-object v1, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->openedView:Lcom/vk/libvideo/ui/VideoView;

    if-ne v0, v1, :cond_26

    iget-object v0, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->opened:Lcom/vk/dto/common/VideoFile;

    iget-object v1, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->mediaKey:Ljava/lang/String;

    iget-object v2, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->player:Lcom/vk/libvideo/autoplay/VideoAutoPlay;

    invoke-virtual {v2}, Lcom/vk/libvideo/autoplay/VideoAutoPlay;->P()Lcom/vk/dto/common/VideoFile;

    move-result-object v2

    # invokes: Lorg/vtlite/reborn/r008/VideoModes;->sameFile(Lcom/vk/dto/common/VideoFile;Ljava/lang/String;Lcom/vk/dto/common/VideoFile;)Z
    invoke-static {v0, v1, v2}, Lorg/vtlite/reborn/r008/VideoModes;->access$000(Lcom/vk/dto/common/VideoFile;Ljava/lang/String;Lcom/vk/dto/common/VideoFile;)Z

    move-result v0

    if-eqz v0, :cond_26

    const/4 v0, 0x1

    goto :goto_27

    :cond_26
    const/4 v0, 0x0

    :goto_27
    return v0
.end method

.method stop(ZZ)V
    .registers 10

    .line 326
    # getter for: Lorg/vtlite/reborn/r008/VideoModes;->active:Lorg/vtlite/reborn/r008/VideoModes$Session;
    invoke-static {}, Lorg/vtlite/reborn/r008/VideoModes;->access$200()Lorg/vtlite/reborn/r008/VideoModes$Session;

    move-result-object v0

    if-eq v0, p0, :cond_7

    return-void

    .line 327
    :cond_7
    const/4 v0, 0x0

    # setter for: Lorg/vtlite/reborn/r008/VideoModes;->active:Lorg/vtlite/reborn/r008/VideoModes$Session;
    invoke-static {v0}, Lorg/vtlite/reborn/r008/VideoModes;->access$202(Lorg/vtlite/reborn/r008/VideoModes$Session;)Lorg/vtlite/reborn/r008/VideoModes$Session;

    sget-object v0, Lorg/vtlite/reborn/r008/VideoModes;->MAIN:Landroid/os/Handler;

    iget-object v1, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->refresh:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 328
    iget-object v0, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->service:Lorg/vtlite/reborn/r008/VideoService;

    if-eqz v0, :cond_1b

    iget-object v0, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->service:Lorg/vtlite/reborn/r008/VideoService;

    invoke-virtual {v0, p0}, Lorg/vtlite/reborn/r008/VideoService;->release(Lorg/vtlite/reborn/r008/VideoModes$Session;)V

    .line 329
    :cond_1b
    nop

    .line 330
    const/4 v0, 0x0

    :try_start_1d
    invoke-virtual {p0}, Lorg/vtlite/reborn/r008/VideoModes$Session;->sameMedia()Z

    move-result v1
    :try_end_21
    .catch Ljava/lang/RuntimeException; {:try_start_1d .. :try_end_21} :catch_22

    goto :goto_24

    :catch_22
    move-exception v1

    const/4 v1, 0x0

    .line 331
    :goto_24
    const/4 v2, 0x1

    if-eqz p2, :cond_2b

    if-eqz v1, :cond_2b

    const/4 p2, 0x1

    goto :goto_2c

    :cond_2b
    const/4 p2, 0x0

    .line 333
    :goto_2c
    if-eqz p1, :cond_51

    if-eqz v1, :cond_51

    :try_start_30
    iget-object p1, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->activity:Lcom/vk/video/VideoActivity;

    invoke-virtual {p1}, Lcom/vk/video/VideoActivity;->r008View()Lcom/vk/libvideo/ui/VideoView;

    move-result-object p1

    if-eqz p1, :cond_51

    iget-object p1, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->player:Lcom/vk/libvideo/autoplay/VideoAutoPlay;

    iget-object v3, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->activity:Lcom/vk/video/VideoActivity;

    invoke-virtual {v3}, Lcom/vk/video/VideoActivity;->r008View()Lcom/vk/libvideo/ui/VideoView;

    move-result-object v3

    invoke-virtual {v3}, Lcom/vk/libvideo/ui/VideoView;->getVideoView()Lcom/vk/media/player/video/view/VideoTextureView;

    move-result-object v3

    invoke-virtual {p1, v3}, Lcom/vk/libvideo/autoplay/VideoAutoPlay;->a(Lcom/vk/media/player/video/view/VideoTextureView;)Z

    move-result p1

    if-eqz p1, :cond_51

    iget-object p1, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->player:Lcom/vk/libvideo/autoplay/VideoAutoPlay;

    invoke-virtual {p1}, Lcom/vk/libvideo/autoplay/VideoAutoPlay;->e()V
    :try_end_4f
    .catch Ljava/lang/RuntimeException; {:try_start_30 .. :try_end_4f} :catch_50

    goto :goto_51

    .line 334
    :catch_50
    move-exception p1

    :cond_51
    :goto_51
    nop

    .line 335
    iget-boolean p1, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->registered:Z

    if-eqz p1, :cond_61

    .line 336
    :try_start_56
    iget-object p1, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->activity:Lcom/vk/video/VideoActivity;

    iget-object v3, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->noisy:Landroid/content/BroadcastReceiver;

    invoke-virtual {p1, v3}, Lcom/vk/video/VideoActivity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_5d
    .catch Ljava/lang/RuntimeException; {:try_start_56 .. :try_end_5d} :catch_5e

    goto :goto_5f

    :catch_5e
    move-exception p1

    .line 337
    :goto_5f
    iput-boolean v0, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->registered:Z

    .line 340
    :cond_61
    :try_start_61
    iget-object p1, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->openedView:Lcom/vk/libvideo/ui/VideoView;

    if-eqz p1, :cond_94

    .line 341
    iget-boolean p1, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->hidden:Z

    if-eqz p1, :cond_6e

    iget-object p1, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->openedView:Lcom/vk/libvideo/ui/VideoView;

    invoke-virtual {p1, v2}, Lcom/vk/libvideo/ui/VideoView;->setUIVisibility(Z)V

    .line 342
    :cond_6e
    if-eqz v1, :cond_94

    iget-boolean p1, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->hidden:Z

    if-nez p1, :cond_78

    iget p1, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->mode:I

    if-ne p1, v2, :cond_94

    :cond_78
    iget-object p1, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->openedView:Lcom/vk/libvideo/ui/VideoView;

    if-nez p2, :cond_8e

    iget-object v1, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->player:Lcom/vk/libvideo/autoplay/VideoAutoPlay;

    # invokes: Lorg/vtlite/reborn/r008/VideoModes;->going(Lcom/vk/libvideo/autoplay/VideoAutoPlay;)Z
    invoke-static {v1}, Lorg/vtlite/reborn/r008/VideoModes;->access$300(Lcom/vk/libvideo/autoplay/VideoAutoPlay;)Z

    move-result v1

    if-eqz v1, :cond_8e

    iget v1, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->mode:I

    if-eq v1, v2, :cond_8c

    iget-boolean v1, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->wasKeepScreen:Z

    if-eqz v1, :cond_8e

    :cond_8c
    const/4 v1, 0x1

    goto :goto_8f

    :cond_8e
    const/4 v1, 0x0

    :goto_8f
    invoke-virtual {p1, v1}, Lcom/vk/libvideo/ui/VideoView;->setKeepScreenOn(Z)V
    :try_end_92
    .catch Ljava/lang/RuntimeException; {:try_start_61 .. :try_end_92} :catch_93

    goto :goto_94

    .line 344
    :catch_93
    move-exception p1

    :cond_94
    :goto_94
    nop

    .line 345
    iget-object p1, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->open:Landroid/app/PendingIntent;

    iget-object v1, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->toggle:Landroid/app/PendingIntent;

    iget-object v3, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->stop:Landroid/app/PendingIntent;

    iget-object v4, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->pipAction:Landroid/app/PendingIntent;

    const/4 v5, 0x4

    new-array v6, v5, [Landroid/app/PendingIntent;

    aput-object p1, v6, v0

    aput-object v1, v6, v2

    const/4 p1, 0x2

    aput-object v3, v6, p1

    const/4 p1, 0x3

    aput-object v4, v6, p1

    :goto_aa
    if-ge v0, v5, :cond_b8

    aget-object p1, v6, v0

    .line 346
    if-eqz p1, :cond_b5

    :try_start_b0
    invoke-virtual {p1}, Landroid/app/PendingIntent;->cancel()V
    :try_end_b3
    .catch Ljava/lang/RuntimeException; {:try_start_b0 .. :try_end_b3} :catch_b4

    goto :goto_b5

    :catch_b4
    move-exception p1

    .line 345
    :cond_b5
    :goto_b5
    add-int/lit8 v0, v0, 0x1

    goto :goto_aa

    .line 348
    :cond_b8
    if-eqz p2, :cond_c7

    iget-object p1, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->activity:Lcom/vk/video/VideoActivity;

    invoke-virtual {p1}, Lcom/vk/video/VideoActivity;->isFinishing()Z

    move-result p1

    if-nez p1, :cond_c7

    iget-object p1, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->activity:Lcom/vk/video/VideoActivity;

    invoke-virtual {p1}, Lcom/vk/video/VideoActivity;->finish()V

    .line 349
    :cond_c7
    return-void
.end method

.method tick()V
    .registers 15

    .line 302
    sget-object v0, Lorg/vtlite/reborn/r008/VideoModes;->MAIN:Landroid/os/Handler;

    iget-object v1, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->refresh:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 303
    # getter for: Lorg/vtlite/reborn/r008/VideoModes;->active:Lorg/vtlite/reborn/r008/VideoModes$Session;
    invoke-static {}, Lorg/vtlite/reborn/r008/VideoModes;->access$200()Lorg/vtlite/reborn/r008/VideoModes$Session;

    move-result-object v0

    if-eq v0, p0, :cond_e

    return-void

    .line 304
    :cond_e
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 305
    invoke-virtual {p0}, Lorg/vtlite/reborn/r008/VideoModes$Session;->allowed()Z

    move-result v2

    const-wide/16 v3, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x2

    const/4 v7, 0x1

    if-eqz v2, :cond_e0

    iget v2, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->mode:I

    if-ne v2, v7, :cond_2f

    iget-object v2, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->service:Lorg/vtlite/reborn/r008/VideoService;

    if-nez v2, :cond_2f

    iget-wide v8, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->created:J

    sub-long v8, v0, v8

    const-wide/16 v10, 0xfa0

    cmp-long v2, v8, v10

    if-gez v2, :cond_e0

    :cond_2f
    iget v2, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->mode:I

    const-wide/16 v8, 0x3e8

    if-ne v2, v6, :cond_5b

    iget-object v2, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->activity:Lcom/vk/video/VideoActivity;

    .line 306
    invoke-virtual {v2}, Lcom/vk/video/VideoActivity;->isInPictureInPictureMode()Z

    move-result v2

    if-nez v2, :cond_5b

    iget-wide v10, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->exitAt:J

    cmp-long v2, v10, v3

    if-ltz v2, :cond_4b

    iget-wide v10, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->exitAt:J

    sub-long v10, v0, v10

    cmp-long v2, v10, v8

    if-gez v2, :cond_e0

    :cond_4b
    iget-boolean v2, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->pipSeen:Z

    if-nez v2, :cond_5b

    iget-wide v10, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->created:J

    sub-long v10, v0, v10

    const-wide/16 v12, 0x9c4

    cmp-long v2, v10, v12

    if-ltz v2, :cond_5b

    goto/16 :goto_e0

    .line 310
    :cond_5b
    iget-object v2, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->player:Lcom/vk/libvideo/autoplay/VideoAutoPlay;

    # invokes: Lorg/vtlite/reborn/r008/VideoModes;->going(Lcom/vk/libvideo/autoplay/VideoAutoPlay;)Z
    invoke-static {v2}, Lorg/vtlite/reborn/r008/VideoModes;->access$300(Lcom/vk/libvideo/autoplay/VideoAutoPlay;)Z

    move-result v2

    .line 311
    iget-object v3, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->player:Lcom/vk/libvideo/autoplay/VideoAutoPlay;

    invoke-virtual {v3}, Lcom/vk/libvideo/autoplay/VideoAutoPlay;->getPosition()I

    move-result v3

    .line 312
    iget v4, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->previous:I

    if-eq v3, v4, :cond_6f

    iput v3, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->previous:I

    iput-wide v0, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->lastMove:J

    .line 313
    :cond_6f
    if-eqz v2, :cond_74

    iput-wide v0, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->idleSince:J

    goto :goto_76

    .line 314
    :cond_74
    iput-wide v0, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->lastMove:J

    .line 315
    :goto_76
    iget-wide v10, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->lastMove:J

    invoke-static {v0, v1, v10, v11, v2}, Lorg/vtlite/reborn/r008/Policy;->stalled(JJZ)Z

    move-result v4

    if-eqz v4, :cond_84

    iget-object v2, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->player:Lcom/vk/libvideo/autoplay/VideoAutoPlay;

    invoke-virtual {v2}, Lcom/vk/libvideo/autoplay/VideoAutoPlay;->e()V

    const/4 v2, 0x0

    .line 316
    :cond_84
    iget-object v4, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->player:Lcom/vk/libvideo/autoplay/VideoAutoPlay;

    invoke-virtual {v4}, Lcom/vk/libvideo/autoplay/VideoAutoPlay;->s()Z

    move-result v4

    if-nez v4, :cond_d7

    if-nez v2, :cond_9a

    iget-wide v10, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->idleSince:J

    sub-long v10, v0, v10

    const-wide/32 v12, 0x493e0

    cmp-long v4, v10, v12

    if-ltz v4, :cond_9a

    goto :goto_d7

    .line 317
    :cond_9a
    iget-object v4, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->service:Lorg/vtlite/reborn/r008/VideoService;

    if-eqz v4, :cond_a3

    iget-object v4, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->service:Lorg/vtlite/reborn/r008/VideoService;

    invoke-virtual {v4, v2, v3, v0, v1}, Lorg/vtlite/reborn/r008/VideoService;->sync(ZIJ)V

    .line 318
    :cond_a3
    # getter for: Lorg/vtlite/reborn/r008/VideoModes;->active:Lorg/vtlite/reborn/r008/VideoModes$Session;
    invoke-static {}, Lorg/vtlite/reborn/r008/VideoModes;->access$200()Lorg/vtlite/reborn/r008/VideoModes$Session;

    move-result-object v0

    if-eq v0, p0, :cond_aa

    return-void

    .line 319
    :cond_aa
    iget v0, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->mode:I

    if-ne v0, v6, :cond_ca

    iget-object v0, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->activity:Lcom/vk/video/VideoActivity;

    invoke-virtual {v0}, Lcom/vk/video/VideoActivity;->isInPictureInPictureMode()Z

    move-result v0

    if-eqz v0, :cond_ca

    iget v0, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->lastAction:I

    if-eq v2, v0, :cond_ca

    .line 320
    :try_start_ba
    iget-object v0, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->activity:Lcom/vk/video/VideoActivity;

    invoke-virtual {p0}, Lorg/vtlite/reborn/r008/VideoModes$Session;->pipParams()Landroid/app/PictureInPictureParams;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/vk/video/VideoActivity;->setPictureInPictureParams(Landroid/app/PictureInPictureParams;)V
    :try_end_c3
    .catch Ljava/lang/IllegalStateException; {:try_start_ba .. :try_end_c3} :catch_c8
    .catch Ljava/lang/IllegalArgumentException; {:try_start_ba .. :try_end_c3} :catch_c6
    .catch Ljava/lang/SecurityException; {:try_start_ba .. :try_end_c3} :catch_c4

    goto :goto_c9

    .line 321
    :catch_c4
    move-exception v0

    goto :goto_c9

    :catch_c6
    move-exception v0

    goto :goto_c9

    :catch_c8
    move-exception v0

    :goto_c9
    nop

    .line 323
    :cond_ca
    sget-object v0, Lorg/vtlite/reborn/r008/VideoModes;->MAIN:Landroid/os/Handler;

    iget-object v1, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->refresh:Ljava/lang/Runnable;

    if-eqz v2, :cond_d1

    goto :goto_d3

    :cond_d1
    const-wide/16 v8, 0x7d0

    :goto_d3
    invoke-virtual {v0, v1, v8, v9}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 324
    return-void

    .line 316
    :cond_d7
    :goto_d7
    iget v0, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->mode:I

    if-ne v0, v6, :cond_dc

    const/4 v5, 0x1

    :cond_dc
    invoke-virtual {p0, v7, v5}, Lorg/vtlite/reborn/r008/VideoModes$Session;->stop(ZZ)V

    return-void

    .line 308
    :cond_e0
    :goto_e0
    iget v0, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->mode:I

    if-ne v0, v6, :cond_ef

    iget-boolean v0, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->pipSeen:Z

    if-eqz v0, :cond_ef

    iget-wide v0, p0, Lorg/vtlite/reborn/r008/VideoModes$Session;->exitAt:J

    cmp-long v2, v0, v3

    if-gez v2, :cond_ef

    const/4 v5, 0x1

    :cond_ef
    invoke-virtual {p0, v7, v5}, Lorg/vtlite/reborn/r008/VideoModes$Session;->stop(ZZ)V

    return-void
.end method
