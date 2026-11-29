package com.letterfilm.mixin;
import com.letterfilm.FilmClient;
import net.minecraft.client.MouseHandler;
import org.spongepowered.asm.mixin.Mixin;
import org.spongepowered.asm.mixin.injection.*;
import org.spongepowered.asm.mixin.injection.callback.CallbackInfo;
@Mixin(MouseHandler.class)
public class MouseMixin {
 @Inject(method="turnPlayer",at=@At("HEAD"),cancellable=true)
 private void lock(CallbackInfo ci){if(FilmClient.active)ci.cancel();}
}
