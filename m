Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87432606A31F
	for <amd-gfx@archiver.kernel.org>; Mon, 28 Dec 2026 08:26:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YLQdc0uA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2119210ED59;
	Mon, 28 Dec 2026 08:26:41 +0000 (UTC)
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 557F210E788
 for <amd-gfx@lists.freedesktop.org>; Sun, 27 Dec 2026 21:30:56 +0000 (UTC)
Received: by mail-dl1-f49.google.com with SMTP id
 a92af1059eb24-1a2761c69fbso9506402c88.0
 for <amd-gfx@lists.freedesktop.org>; Sun, 27 Dec 2026 13:30:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798407055; cv=none;
 d=google.com; s=arc-20260327;
 b=bZR4dFabvqAKyTTxyrj/XTMUw/BJIqCBUaHF09xPZoI2iyhzly/nf2wFdIV8EqjpSg
 GcoaGCKx1wCNa8HIqcjQcjBccTaGFdBByPAJMnebX1Mr7XKMgRuQ5UxPHO/S7cruwwCV
 xaCC4JD0W4KinYKfcCprKQTenwZGTpt45bfFzx8PxcQ3lVa1S+4aOkPS/8OXTgZahONc
 w9ci05B0Ba8eQD66q3JEBF2Pu64mV0+SZ4fcI8bEYlPV1aT8wHnRhT7dsAwnJGD1ZpOk
 IGSrt+YHC/RLvUWCBtOQHtpiD6qLX2lY2gAnS6PEav+L5F2WhW7LIihPWMvesOTqcEvI
 WYoQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
 bh=t4aQEHmvMThC1amy/veWGL0yTI7cQNL7xvA3bK8yTRw=;
 fh=Hco2gNIQlH9KPxD4Du+fX5o4sLXuMZJ1jii8oc5RVA4=;
 b=grVcFAc772Yg+9Eqc2S9fvFfFgsIsOoYKVPtpstx1VsT7jNShhpCG+HXIKgRSTU5hf
 0YAzuyVVDJEpYuPIsay4jOGGZzpR7Ze8/UxP6x/GiFH4xSczR9g9Q+UV9d0YaTsgJzbo
 85KvRVRtWI7xZCnxe6XEziB4MQLF0gWggSLV5/HA9sEsidpgCzKgOSbNqrNnQHuUPsIC
 rj2A8BqabIYOfX/O1SJ2mXW08G7zb7MdRxugUnCn3+rvjIlkvqpMEBOqGDvfTOOO18yi
 1TLv23llglG0Esu83YUPedPavPPZVOzTy51zMgK9t8cFCZDOE9V5oiq2gpXH7aqlMndh
 Q8mQ==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798407055; x=1799011855; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:mime-version:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=t4aQEHmvMThC1amy/veWGL0yTI7cQNL7xvA3bK8yTRw=;
 b=YLQdc0uA02/oyOtkgr/RBV3qYREMJALKH13vvFLaK54cGYaTHmIHKro53mq/JYGyFa
 PASCGrnAu4EuHiZ+kqceoluYlbE8jf4avVV6rbVLrlA9nkKyh+k/dAmOBo048B8+SESZ
 RorQG8O9wvY6+QoEp/fbWPndlHi9cfHw3s3UGekk5HwbqlTE8793dKLKOlbtMWyyhVgW
 5u5R918aHCEP4PJZsDUMlAa+9nk03ymBhEv9EgGOznoru0cfJQFjI4AGTEWWm8Xyx6zP
 n4UI+wHvZEGBBcYDwx3R/T1wrxxRc/ggCuharRSgbzR9Igdp8LrFXBtozRI1bxznEja9
 iOQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798407055; x=1799011855;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=t4aQEHmvMThC1amy/veWGL0yTI7cQNL7xvA3bK8yTRw=;
 b=FChaOnuXnso11iNMT0pHb7B6hdrgidQYnW8CXSQHqrR0x/mVdxoHKW597E2sCTbmj4
 Y+YeHIcqHfOry7Ler/qgstBgQbz3GCtU8LPpIQ6v1eWP8Sr57/CRB3MPCrmESwFNgW8I
 Ia1U7Kc8u4xELdiryA5GrZfLnaDvwsCVligOTcAZ3uSZftd9J9Z9Cgb8L5tCbedCHIGd
 wVRQOmCrInyjM7U7uSPXJGpAu67MsveN4I+1TiVhmwMdIHYe9F/fJzBwiGP4bWVviHrr
 fzBvfrJ8OX2vyXJBux56F0otLaKelnBdLO3f7lyZgoYEjhGdGDyb//3Qk0qoDN2ZIZZ8
 8SLQ==
X-Gm-Message-State: AB4q+uHqd6geZGD8JSfcJuoqnUbrqNRAg0QL8kJkMy8VZTfZd4uXK9QZ
 +PXETcOh3hVLQFNMyFzHeZCYHvY+zgcCPQwkeL3elslwd8g0TBEGopuSp5PxIjuStkOsnF9Ix1u
 IWrtH5XAAX7NpelPUmuzopRNF8ENyUwVxNdqWZrw=
X-Gm-Gg: AZFdTZcbSSJPQQVPACRW8Gr8twrbO3qN9fET2fBAuUoKjme+8NCuG6QgMZIzQIK0/d7
 9G0jTOzOhL9NlMvlrslPaO03hk+ndl3hdlD9IECbpExgkcxI8dzC6m5JLUMKwjapZh0bQW9yVg4
 RLUUX4TZStqfU1mecZsSG/5bcpbmzYxJn6ur9BWCJAa6EzC+ZOQ84HR/oTHJUL2RK1JHcekmFhd
 5ZK7OBcyN91qQz/8u9ClRf6b4RsHKdm5w7Hgjd58O1ePMVVBA+naLBNuFRsVdG3C/fEnVgXBtrf
 B4fVDiBIyqouLwv0miuwDqTE09l7443ymxs87U3EHgX3Z6+nZEUIjoJrbw9mEIMWN9ZR7ouUGQA
 vZEy2ls/FoedIJMJX/VHOjfra5BcRCXXpsPzC9S9u+P+wIGiAHpNy5d4=
X-Received: by 2002:a05:7300:6d23:b0:38d:4988:dcc3 with SMTP id
 5a478bee46e88-38d4988e50amr4724164eec.18.1798407055150; Sun, 27 Dec 2026
 13:30:55 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: William Croson <walrusbonzo@gmail.com>
Date: Sun, 27 Dec 2026 21:30:44 +0000
X-Gm-Features: Aa3M54oIfruTtH5CNEqKcCffLLaIyYo7PCwAqVT0dXWJFsvAl5iAQh4dr6PKF7g
Message-ID: <CAJkWkQfNa=TDZoOQioViCepnYZ7eeCTC=ihRByM7=k9k3r_vuQ@mail.gmail.com>
Subject: [Question] DCN 4.0.1: can the HDMI audio block send One Bit Audio
 (DSD) packets?
To: amd-gfx@lists.freedesktop.org
Cc: linux-sound@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Mailman-Approved-At: Mon, 28 Dec 2026 08:25:40 +0000
X-BeenThere: amd-gfx@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Discussion list for AMD gfx <amd-gfx.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/amd-gfx>
List-Post: <mailto:amd-gfx@lists.freedesktop.org>
List-Help: <mailto:amd-gfx-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/amd-gfx>,
 <mailto:amd-gfx-request@lists.freedesktop.org?subject=subscribe>
Sender: "amd-gfx" <amd-gfx-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-2.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi all,

Can the HDMI audio hardware in DCN 4.0.1 (Radeon RX 9070 XT) send One Bit
Audio Sample Packets (HDMI packet type 0x07), as used for DSD/SACD audio?
Or is that not implemented in the hardware?

I'm interested in sending DSD unconverted from an open source audio player
on Linux to an HDMI receiver that accepts it.

From reading the 6.17 sources, it looks unsupported:

- drivers/gpu/drm/amd/display/dc/dce/dce_audio.c skips
  AUDIO_FORMAT_CODE_1BITAUDIO and AUDIO_FORMAT_CODE_DST when programming
  the audio descriptors ("those are unsupported, skip programming").

- sound/hda/codecs/hdmi/atihdmi.c skips AUDIO_CODING_TYPE_SACD and
  AUDIO_CODING_TYPE_DST when building the ELD ("not handled by ATI/AMD").

- I found no field for one bit audio in dcn_4_1_0_sh_mask.h. The closest
  I could see were STREAM_TYPE in the converter format, HBR_ENABLE and
  CODING_TYPE in the pin controls, and the AFMT_AUDIO_PACKET_CONTROL2
  overrides.

What I can't tell from the code is whether this is a hardware limit or
just something the driver has never needed. So:

1. Can the hardware generate packet type 0x07 at all, on DCN 4.0.1 or any
   other DCN version?

2. If it can't, is that true of all DCN generations so far?

If the hardware can do it, I'd be glad to help with testing.

A plain "no, the hardware can't do this" would be a useful answer too.

Thanks,
Will
