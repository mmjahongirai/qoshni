"""Platforms that can receive push notifications."""

from __future__ import annotations

from enum import StrEnum


class PushPlatform(StrEnum):
    ANDROID = "android"
    IOS = "ios"
    WEB = "web"


PUSH_PLATFORMS: tuple[str, ...] = tuple(platform.value for platform in PushPlatform)

# FCM registration tokens are about 150-200 characters; leave generous room.
PUSH_TOKEN_MAX_LENGTH = 512

# A user rarely has more than a few devices. Older tokens beyond this are dropped.
PUSH_TOKENS_PER_USER_MAX = 10
