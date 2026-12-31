Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C357606A31F
	for <amd-gfx@archiver.kernel.org>; Sat,  2 Jan 2027 10:51:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aWYIkRAP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8CECF10EC51;
	Sat,  2 Jan 2027 10:51:38 +0000 (UTC)
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com
 [209.85.218.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B8F4810E2FC
 for <amd-gfx@lists.freedesktop.org>; Thu, 31 Dec 2026 20:17:23 +0000 (UTC)
Received: by mail-ej1-f50.google.com with SMTP id
 a640c23a62f3a-c599d98db65so1014323366b.1
 for <amd-gfx@lists.freedesktop.org>; Thu, 31 Dec 2026 12:17:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798748242; cv=none;
 d=google.com; s=arc-20260327;
 b=Yea8jZNnNs9cyU6Ye0wuZHnqw/SEGJsjyvng7s+WY8ntx/nvUEzLhiWouERf1pVgkD
 Eab0LmOQNyjCkig3KLrUuXX81oamfw/zNMN68jWf2ZXQB2gjOtx9oeEvL+SS003/0XIp
 TBPteUuJsJs4F892gtAbJDBHiyVo+Bd6njCOpC6vRRv/KHHS4398I0VyNg74N/9ss682
 VQLEuRTfnfq9HgZXIAXwENnRgcve3EBqG9PK3saSaZDfsDw9Jwa3CxULwizBFikrtqLl
 EUxDUxX2JlwWd+5kVFiXPXKiaxyA6pujRlSq6ayFRUVC1Hiiwy2cN/1wTc1EYEV1WwtU
 7UuA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=to:subject:message-id:date:mime-version:from:dkim-signature;
 bh=Nz+dSyRSShNqkGyeXUFOiy7RXDbmgT/FVvPxGJ74L9o=;
 fh=hs9oynQb3YjZT40omR8IZyt+l0QN8nu4Bye5abBVWug=;
 b=NaP48akw57IkvcL2u2WwiMlH0pVdw3fRSOtgZF8L0t9msWKCyk7TSWRgCOWwqDgOH0
 oVUSQjLDPJz0SoKEhEDPEWAksLnDaDsZl9hT/dvYjBb+lNsD45D2zfHiG/KBv2KcpT9y
 y39qlHxRy1LOzIA4QqqtUJVf8aD8JR+UYoT1nCW7l/82w0djs/chaUIjgV38SEm9l+qC
 SMiOI+UO01Tp84NWzkgSb8InTvVMUyDL6dpqDTrGD4XHpGZnqqUk0r4JwfUDk6GsVIZT
 KvzWmDJYI5chvOO+YRsY1xgAC5erN5IIZWcDOwTLDJkR3Ll0By7A0dPamxJ5H1i4v8jS
 9bNg==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798748242; x=1799353042; darn=lists.freedesktop.org;
 h=content-type:to:subject:message-id:date:mime-version:from:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=Nz+dSyRSShNqkGyeXUFOiy7RXDbmgT/FVvPxGJ74L9o=;
 b=aWYIkRAPcUV89aYIExMjJ0MCuDQGmLhjjKkUQPi4QWNQTeHwiEjqK96TgYr97zaBnW
 FOUo6hG5dYbj9ubGqs4IK3ndATfsIE9cFJCaj3DyCp00gNErkJPjnRcYvgYG+3LCzNVO
 Zl/e1AnYVTUMGP3UbmNzzuexkscfPsB8a8/CoFVMcjAlgORPTXaVhT6kZUVPS5WJJb24
 8qbBSqEB6zkHOfIUbv1GCJpJhx4HjHP7VGHuw4XVaQAUPvamdw2auHb44Zd0NcgiwCpp
 Kl8pOv1tCFe5aHCAia/awPgpGYTNb2/SvEUrcZhR+QgmanXT0Z2HVFl1U5dXkz5ER98d
 JIuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798748242; x=1799353042;
 h=content-type:to:subject:message-id:date:mime-version:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Nz+dSyRSShNqkGyeXUFOiy7RXDbmgT/FVvPxGJ74L9o=;
 b=xx1kC9HKAMMO3j70+H/j3nCs0YXTv980/and6m2/lTysH9rDqSjuTQYmN5GxmMT6Np
 UyLF/Y7Cv2n/ikD2iXEfEY7B9VC/RrdCQ4+TtR1fZLCUL8ytrs1BSPnpTCWm95KXTu4R
 7FjUGicX0UwOvqQC2JgcupX/ITEYaUgjHW/7ozrBOzG05Xzf/qYJyRTrbKvqo4QvqbEZ
 c8D51PDoVULwDo0Bup8VB1RiwvzZSqWx8iFTXdnNc1uUXelUkuyPiFL78vtQ0DEwwtn4
 C6gDN4dbyCDtMSCbsuBl3tZxQ/Y//Rb/9Dj9+p1ipKfGpHyOPVZ0SqzPFaDRwD6V2hc5
 WgoQ==
X-Gm-Message-State: AB4q+uEDbeuqmt8rldfEQ1MxSFzHTU33alboupDTheKZIqXdQCF2V0G7
 qdwubBXBUCNji4xxk2w1WjRpqRmK9DlTYqxRBK2TvT3FlmcSTxXMeM09zXlaYpp2CTC+D/vkQK0
 yAVvkOP34H/1baqBOq7QwUIbwfawC4LppFw==
X-Gm-Gg: AZFdTZeBezndsrLlzmcBDa4wMsx7+p+zmzLRAsB1u7ZUuyBAv1tph38y8sC+ol6rfJT
 n0uplc/swzsVXLp62LB/r6CeJHsTv/A5ZwdKA6O5JF477fUunqqIqhxXcWg2w4MXXlPgAt0buaP
 NK0heOqpTzkv2nMajOhAhq01iiodAYg4+N1dupucNc74YnMbeKVrdk7BVfL02kraiftRDa6DZ87
 bgEEJ+BUq0zvHWYxnpc4fnUC/kUC/41fevfcts/vnOTeMfQfkL5uH1Q4ok3L7Kmb+HaV0DUYCQ1
 d9QZUpWeH1cx6RvhCjXW3ZFXT32QBpZT2FZGuMsbKlalLKotrjZxjGekPxaP9Yulal7SWPhGTO4
 7rivsA/YbWJ2VYRld5JaawQfoaKiDc1cz9KFSeoWshgjJfLjNXa3cEcSczzPWnRo6JAj4jFX8a9
 JzRA==
X-Received: by 2002:a17:906:eece:b0:c5a:af4f:1c8f with SMTP id
 a640c23a62f3a-c5aaf4f4d91mr62490966b.15.1798748242082; Thu, 31 Dec 2026
 12:17:22 -0800 (PST)
Received: from 138594053405 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 31 Dec 2026 14:17:21 -0600
From: christalcranium@gmail.com
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 31 Dec 2026 14:17:21 -0600
X-Gm-Features: Aa3M54rvD0-5TPxZWem64-6UADPGK_Fw8_ChdJrUOfdslhILuch6gHWSc3pJUEg
Message-ID: <CAKU-wHiGmiNvQjqjtcZXnf5jck=Y9921PA=HNFP7MQCPTstYtg@mail.gmail.com>
Subject: Thank you for keeping an RX 580 alive on Linux
To: amd-gfx@lists.freedesktop.org
Content-Type: multipart/alternative; boundary="000000000000027f2b0663f3b612"
X-Mailman-Approved-At: Sat, 02 Jan 2027 10:51:36 +0000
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
X-Spam-Status: No, score=1.6 required=3.0 tests=BAYES_05,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Level: *
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--000000000000027f2b0663f3b612
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Thank you for keeping an RX 580 alive and current on Linux in 2026. Today
we verified Mesa 26.1.6 and RADV Vulkan 1.4.354 on Pop!_OS, cleaned stale
paths system-wide, and confirmed drivers current. Cleaning and verification
happening this fast is what makes old hardware feel owned, not abandoned. =
=E2=80=94
Elaina

--000000000000027f2b0663f3b612
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Thank you for keeping an RX 580 alive and current on Linu=
x in 2026. Today we verified Mesa 26.1.6 and RADV Vulkan 1.4.354 on Pop!_OS=
, cleaned stale paths system-wide, and confirmed drivers current. Cleaning =
and verification happening this fast is what makes old hardware feel owned,=
 not abandoned. =E2=80=94 Elaina</div>

--000000000000027f2b0663f3b612--
