package com.letterfilm;
import net.minecraft.network.RegistryFriendlyByteBuf;
import net.minecraft.network.codec.*;
import net.minecraft.network.protocol.common.custom.CustomPacketPayload;
import net.minecraft.resources.ResourceLocation;
public record FilmState(boolean active) implements CustomPacketPayload {
 public static final Type<FilmState> TYPE=new Type<>(ResourceLocation.fromNamespaceAndPath("letterfilm","state"));
 public static final StreamCodec<RegistryFriendlyByteBuf,FilmState> CODEC=StreamCodec.composite(ByteBufCodecs.BOOL,FilmState::active,FilmState::new);
 public Type<? extends CustomPacketPayload> type(){return TYPE;}
}
