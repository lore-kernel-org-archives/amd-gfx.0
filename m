Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B0F4606A31D
	for <amd-gfx@archiver.kernel.org>; Tue,  8 Dec 2026 13:54:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RZ3LbygO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 02AC210FA9D;
	Tue,  8 Dec 2026 13:54:11 +0000 (UTC)
Received: from mail-qv1-f49.google.com (mail-qv1-f49.google.com
 [209.85.219.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8C06F10EDFD
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 04:12:55 +0000 (UTC)
Received: by mail-qv1-f49.google.com with SMTP id
 6a1803df08f44-921d18b2fdfso22454066d6.3
 for <amd-gfx@lists.freedesktop.org>; Sun, 06 Dec 2026 20:12:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796616774; cv=none;
 d=google.com; s=arc-20260327;
 b=nK+VbzSC01TS2B7SV2vHuaTyBC+0rCS1T2wMEz7UwQD0OHc8s5OvGr7weIntQlYO7C
 1eIRQdSw7GvQWI27tiXMyeOHRkodPoi7Uj57M/o4QkkMDFPYaCJT8e/Ha1okKlclqSaV
 BEMQn1WX2Uk8nK21FHcGMUwRR6SszEx5J0O0t8g/7qXjYNaqZZSB27t4d28yOdlWZtZ4
 E+3sOaWDfzs07Qg8FmO5Ns7Rhi2+srlzMgaHtiBcm3s+bFhEstmaIbuflWIywC+l3AAa
 h3s7o1is//1li0epsueOjn7ex96F8Hp4muolNy7yH7PiWZoaStMGe51BbHtpxHJsUarg
 3svg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=v8edlIVHjxgPoV/oEMGgicnmjaV55AD2f0wEja/kET0=;
 fh=h0SxQW01DJL9pxBXWMU5EUZcmVxYZcOAussK8dsEEOo=;
 b=f6V990Hz7eso/xyGL4j8Gv/sONA38n7MfmEf+RA07W3l/X6jv1bvgeFIqkitKitD/O
 otc+EQkvAQ46NvOgnD4e71RRJfEb4VEdYvpsMH4/BECyNEt+Yt/+ozViIAuSPKIrpU3R
 u8wFnFNrhBEYmdr+PQZqxe2kLJjXxbS2U7jM8M10MPcfpxkwdpkTpDWu6HsEeH6JI2/w
 0C3FL/leo4CslulBzh0J4u5+e4SekFUNi7BI5MI/crhJza2OevAN2WfsHXn8CqYIx/tv
 fsrNvs1cO1tWpucp9MEVVrIkAToZW5g5DyE4uUjekRcZF/kXXlrNj9NxDyqySDpTwRkb
 FG8g==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796616774; x=1797221574; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=v8edlIVHjxgPoV/oEMGgicnmjaV55AD2f0wEja/kET0=;
 b=RZ3LbygOPP/a5RJTV+OCiNs32l6Pgv27ISdZ3z7QfksF0/8iyAnGrNXAt/8PVa0jn9
 fVrimNoK9yiTdXEu99QxiUXXx7UthTgbTlIiMk8B37CHK1TzdzLSPP7D9FWcMtWupYtH
 +tIFE0qjMkB9Hq6nGEWTZz8IxvGG/B7rFC5LarS+4Xd00xZEu/uHZNtW6BZh9hnqOLFe
 baygQFKCkbKYlJ6p4XSESPoSWgBOmc8NSXRl5Ayh7QBCx8xLfDZL1uvJkE2A+oQA9K3z
 KWkIlkh/PY9tg/PPHmesAmbHUOLaEOKiOs4pVG21stE/XHPAAkcv5gwcRZwPvXiqJth0
 Mp5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796616774; x=1797221574;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=v8edlIVHjxgPoV/oEMGgicnmjaV55AD2f0wEja/kET0=;
 b=hJmpox7a/eg8PMPMzdcyoE9WZvNvnXTmFEqhCQLmobb4orGxYV1YKUO5j3TnTIETWD
 z02yOvBTND8u6hj5kNp0/7Cmcgq3yymFyeyz24jjjHsJW4SHyIxCkIqzeNKKzDP4LTuD
 ZuUbc4qsMndqGVg6uwtZb+u5rNVpgYTeXVT22wmNf6dopQ6c1ys7tKGM7vsheQr12RQj
 z0BJhf6ipfueAUQSxWEyG8Q55+Bypdo5baPw+DfNBhZ3vOwrCren+Il451tzMuLGQ+iA
 jjhMdk3LyS/+4PG7zaCXNledp+26p061KzGvnm0tQu48huA25G5ZGTDZRd3np8eDMcnz
 QrJw==
X-Gm-Message-State: AB4q+uEnHcBxU7ecD7ppKZNbjCgNcAAerK9ysc5yamVkywb7/bXv2fJU
 SsqGF12ZhlLd/+iNHGtyd+F9Kkl2sg6UUQqdtv25Ms7wQFF97HGkPOe7Q6olR4MyI012+8JuMGJ
 PtMNhb1C1KHSWTxUu+SuEwTH/g6MASBk=
X-Gm-Gg: AZFdTZctWcvcEWAYMVlm+34rQl5J/2gD8f52YbeZmn/RUrDg9FvlSWsIj8xnWleBAbp
 YUPw7hl1NLmfHji0Mj433kUhtEP3uuVQ4q9hrsjyddkitD5bmMqEbYRkSqieR9/NRvLDQ1BbRj9
 5MvE0W2p/F2lTEGC+hRZ4eyWgTUkzJf6IYB/kxrNb7rz2wPbR1mTYq1lpqVueEDu/dgbIJQy1rW
 M8LOtQVohodOEIXOfcMLPc1rReFoGfQYtLMSerJhdMjUJAT+dwmI5YuI+UCuztOCg2SCyJL7+ob
 7PBBMaxPBBG58hPKj36/MxRxXfFsDRv2c3kNv5YFTODYBOfYZ+OgiOPGHAx9EgIMA41/3iohgdO
 khCWZyfEbVFFk9Y8DELxJ1Iok77Z4kAwIrQAG71e6GwyCjrfik9NdwXPhE8jzIhP1OGquelFGce
 zGizvJS2O8yCjnPt8FFxDPxD9F
X-Received: by 2002:ad4:4eea:0:b0:91e:ef31:77c3 with SMTP id
 6a1803df08f44-921e2465327mr145241106d6.31.1796616774257; Sun, 06 Dec 2026
 20:12:54 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20260813112634.11455-1-weber.aulendorf@gmail.com>
 <20260813112634.11455-3-weber.aulendorf@gmail.com>
 <481e5381-d9de-4bab-9995-a43637782b06@amd.com>
In-Reply-To: <481e5381-d9de-4bab-9995-a43637782b06@amd.com>
From: David Weber <weber.aulendorf@gmail.com>
Date: Mon, 7 Dec 2026 05:12:41 +0100
X-Gm-Features: Aa3M54pMv1U0BVWF8Qium9vDIFucbm6EXjolWJAPmUHZvHoeJjnCfpUr6d1R5eI
Message-ID: <CAGhvhaN30xKvLyViXP-iaNVSGvoJ5myXkRdbmgQOkw-9JG2a8w@mail.gmail.com>
Subject: Re: [PATCH 2/2] drm/amd/display: Avoid modeset for ABM changes
To: "Chen, Chen-Yu" <Chen-Yu.Chen@amd.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 harry.wentland@amd.com, sunpeng.li@amd.com, siqueira@igalia.com, 
 alexander.deucher@amd.com, christian.koenig@amd.com, 
 Hugo Sales <hugo@hsal.es>, Alex Hung <alex.hung@amd.com>
Content-Type: text/plain; charset="UTF-8"
X-Mailman-Approved-At: Tue, 08 Dec 2026 13:54:02 +0000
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
X-Spam-Status: No, score=-2.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Chenyu,

sorry for the late reply. Sounds good to me. I don't see a  problem in
dropping stable. Tell me if there is anything I can help with.

Cheers,
David

Am Mo., 16. Nov. 2026 um 11:07 Uhr schrieb Chen, Chen-Yu <Chen-Yu.Chen@amd.com>:
>
> Hi David,
>
> Sorry this sat for so long. Hugo's series [1] carries the same change
> as its 2/5, together with a patch that commits panel_power_savings
> writes from the kernel, and it's going through our promotion testing
> this week, so it might be easiest to land it there. I've asked Hugo to
> credit you.
>
> Without the forced modeset, an ABM change goes through the fast update
> while the panel may still be in PSR, and on DCN 2.1 that hangs DMUB.
> Hugo's other series [2] takes the panel out of self-refresh first, so
> this change has to land after it. For the same reason I'd keep it out
> of stable: the PSR events that series uses only exist since
> 3c108046e1d6.
>
> [1] https://lore.kernel.org/r/20261113-abm-sysfs-commit-v2-0-5808d17a7e89@hsal.es
> [2] https://lore.kernel.org/r/20261113-amdgpu-psr-abm-update-next-v2-0-27ce790856ea@hsal.es
>
> Regards,
> Chenyu
